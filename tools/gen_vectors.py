#!/usr/bin/env python3
"""Generate $readmemh test vectors for the cold-chain monitor Verilog TB.

Outputs (default directory ``tb/vectors/``):

  temp_vectors.hex   Temperature words around the alarm boundaries.
  alarm_temp.hex     Temperature words for the hysteresis/debounce scenario.
  alarm_expect.hex   Expected STATUS alarm bits, aligned with alarm_temp.hex.
  i2c_faults.hex     I2C NACK/timeout/retry fault-injection commands.
  uart_frames.hex    UART register-access byte stream (write + read frames).

Each file starts with a ``//`` header comment documenting its exact format.
Verilog ``$readmemh`` skips ``//`` comments and blank lines.

Run:  python3 tools/gen_vectors.py [--outdir tb/vectors]
"""

from __future__ import annotations

import argparse
import sys
from pathlib import Path
from typing import List, Tuple

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

from golden_model import ColdChainMonitor, I2CBus, TMP102Sensor, decode_temp  # noqa: E402
from golden_model import regmap as rm  # noqa: E402
from golden_model.uart import encode_read, encode_write  # noqa: E402

TMP102_LSB_C = 0.0625


def tmp102_word(temp_c: float) -> int:
    """Encode degC as a 16-bit TMP102 temperature register word (big-endian)."""
    raw = int(round(temp_c / TMP102_LSB_C))
    raw = max(-2048, min(2047, raw))
    return ((raw & 0x0FFF) << 4) & 0xFFFF


def write_hex(path: Path, header: str, words: List[int], width: int) -> None:
    lines = [f"// {ln}" if ln else "//" for ln in header.splitlines()]
    lines.append("")
    for w in words:
        lines.append(f"{w & ((1 << (4 * width)) - 1):0{width}X}")
    path.write_text("\n".join(lines) + "\n")


# ---------------------------------------------------------------------------
# 1) Temperature vectors around the alarm boundaries
# ---------------------------------------------------------------------------
def gen_temp_vectors(outdir: Path) -> None:
    temps = [
        1.9375, 2.0, 2.0625,     # low_warn boundary (entry when temp <= 2.0)
        7.9375, 8.0, 8.0625,     # high_warn boundary (entry when temp >= 8.0)
        4.0, 4.0,                # nominal cold-chain
    ]
    words = [tmp102_word(t) for t in temps]
    header = (
        "temp_vectors.hex -- temperature boundary vectors\n"
        "Format : one 16-bit TMP102 temperature register word per line,\n"
        "         4 hex digits, big-endian, 12-bit left-aligned\n"
        "         (1 LSB = 0.0625 degC). Apply to the sensor model in order.\n"
        "Contents: values exactly at the low_warn (2.0 C) and high_warn (8.0 C)\n"
        "         boundaries and +/-1 LSB around them.\n"
        "Note   : TMP102 address/pointer/format assumed 0x48 / 0x00 / 12-bit\n"
        "         big-endian -- NEEDS DATASHEET VERIFICATION."
    )
    write_hex(outdir / "temp_vectors.hex", header, words, 4)


# ---------------------------------------------------------------------------
# 2) Alarm scenario with hysteresis + debounce (and expected STATUS)
# ---------------------------------------------------------------------------
ALARM_SCENARIO: List[float] = (
    [4.0, 4.0]        # in range
    + [8.0, 8.0]      # high_warn entry (asserts on 2nd sample)
    + [7.5, 7.5]      # inside hysteresis band -> stays active
    + [6.0, 6.0]      # below release threshold -> de-asserts
    + [2.0, 2.0]      # low_warn entry (asserts on 2nd sample)
    + [2.5, 2.5]      # inside hysteresis band -> stays active
    + [3.0, 3.0]      # above release threshold -> de-asserts
    + [4.0, 4.0]      # back in range
)

ALARM_BITS = (
    rm.STATUS_ALARM_LOW_WARN
    | rm.STATUS_ALARM_HIGH_WARN
    | rm.STATUS_ANY_ALARM
    | rm.STATUS_LATCH_LOW_WARN
    | rm.STATUS_LATCH_HIGH_WARN
)


def gen_alarm_vectors(outdir: Path) -> None:
    bus = I2CBus()
    sensor = TMP102Sensor(0x48)
    dev = ColdChainMonitor(bus=bus, sensor=sensor)
    # Filter disabled so the alarm engine sees the raw temperature.
    dev.write_reg(rm.Reg.CTRL, rm.CTRL_ENABLE | rm.CTRL_ALARM_EN)
    # Hysteresis = 1.0 degC (16 x 1/16), debounce = 2 samples.
    dev.write_reg(rm.Reg.ALARM_CFG, (16 << rm.ALARM_HYST_LSB) | (2 << rm.ALARM_DEBOUNCE_LSB))

    temps: List[int] = []
    expect: List[int] = []
    for t in ALARM_SCENARIO:
        sensor.set_temperature_c(t)
        dev.sample()
        temps.append(tmp102_word(t))
        expect.append(dev.read_reg(rm.Reg.STATUS) & ALARM_BITS)

    header_t = (
        "alarm_temp.hex -- hysteresis/debounce alarm scenario (temperatures)\n"
        "Format : one 16-bit TMP102 temperature word per line (see\n"
        "         temp_vectors.hex). Apply one word per sample, in order.\n"
        "Setup  : CTRL = ENABLE|ALARM_EN (filter off),\n"
        "         ALARM_CFG = hysteresis 1.0 C (16), debounce 2 samples.\n"
        "Pair   : line i corresponds to line i of alarm_expect.hex."
    )
    header_e = (
        "alarm_expect.hex -- expected STATUS alarm bits for alarm_temp.hex\n"
        "Format : one 32-bit expected STATUS word per line, 8 hex digits,\n"
        "         little-endian value (as read from the STATUS register).\n"
        "Mask   : only alarm/latch bits are meaningful:\n"
        "         bit9  ALARM_LOW_WARN, bit10 ALARM_HIGH_WARN,\n"
        "         bit13 ANY_ALARM, bit16 LATCH_LOW_WARN, bit17 LATCH_HIGH_WARN.\n"
        "Pair   : line i corresponds to line i of alarm_temp.hex."
    )
    write_hex(outdir / "alarm_temp.hex", header_t, temps, 4)
    write_hex(outdir / "alarm_expect.hex", header_e, expect, 8)


# ---------------------------------------------------------------------------
# 3) I2C NACK / timeout / retry fault injection
# ---------------------------------------------------------------------------
FAULT_OPS = {"nack": 0x01, "timeout": 0x02}

FAULT_SCENARIO: List[Tuple[str, int]] = [
    ("nack", 1),     # 1 NACK then success (retry=2 -> 3 attempts)
    ("nack", 3),     # retries exhausted -> NACK_ERR
    ("timeout", 1),  # 1 timeout then success
    ("timeout", 3),  # retries exhausted -> TIMEOUT_ERR
    ("nack", 2),     # 2 NACKs then success on 3rd attempt
    ("nack", 0),     # no fault (clean sample)
]


def gen_i2c_faults(outdir: Path) -> None:
    words = [(FAULT_OPS[op] << 8) | (count & 0xFF) for op, count in FAULT_SCENARIO]
    header = (
        "i2c_faults.hex -- I2C fault-injection commands\n"
        "Format : one command per line, 4 hex digits = [op:8][count:8].\n"
        "         op = 0x01 -> inject NACK for `count` transactions\n"
        "         op = 0x02 -> inject timeout for `count` transactions\n"
        "         op = 0x00 -> no fault (clean)\n"
        "Usage  : apply one command to the bus before the next sample.\n"
        "         With RETRY_COUNT = 2 (3 attempts), count >= 3 exhausts the\n"
        "         retries and sets the sticky NACK/timeout error bit."
    )
    write_hex(outdir / "i2c_faults.hex", header, words, 4)


# ---------------------------------------------------------------------------
# 4) UART register-access frames
# ---------------------------------------------------------------------------
def gen_uart_frames(outdir: Path) -> None:
    stream = bytearray()
    # Write SCRATCH = 0x11223344, then read it back.
    stream += encode_write(rm.Reg.SCRATCH, 0x11223344)
    stream += encode_read(rm.Reg.SCRATCH)
    # Configure: ENABLE | ALARM_EN, sample period 1000 ms.
    stream += encode_write(rm.Reg.CTRL, rm.CTRL_ENABLE | rm.CTRL_ALARM_EN)
    stream += encode_write(rm.Reg.SAMPLE_PERIOD, 1000)
    # Read identification and status.
    stream += encode_read(rm.Reg.ID)
    stream += encode_read(rm.Reg.STATUS)
    # Trigger one sample and read the raw temperature.
    stream += encode_write(rm.Reg.CTRL, rm.CTRL_ENABLE | rm.CTRL_ALARM_EN | rm.CTRL_SAMPLE_START)
    stream += encode_read(rm.Reg.TEMP_RAW)

    header = (
        "uart_frames.hex -- UART register-access byte stream\n"
        "Format : one UART byte per line, 2 hex digits, in transmission order\n"
        "         (LSB first on the wire, 115200 8N1).\n"
        "Frames :\n"
        "  Write: [0x80 | (addr>>2)] [d0] [d1] [d2] [d3]  (LE data, no reply)\n"
        "  Read : [addr>>2]                                 (reply: 4 bytes LE)\n"
        "Contents: write SCRATCH=0x11223344, read SCRATCH, write CTRL,\n"
        "         write SAMPLE_PERIOD=1000, read ID, read STATUS,\n"
        "         write CTRL|SAMPLE_START, read TEMP_RAW."
    )
    write_hex(outdir / "uart_frames.hex", header, list(stream), 2)


# ---------------------------------------------------------------------------
# 5) EMA convergence vectors (input + expected TEMP_FILTERED)
# ---------------------------------------------------------------------------
EMA_SCENARIO: List[float] = [4.0] + [8.0] * 60 + [2.0] * 60


def gen_ema_vectors(outdir: Path) -> None:
    bus = I2CBus()
    sensor = TMP102Sensor(0x48)
    dev = ColdChainMonitor(bus=bus, sensor=sensor)
    dev.write_reg(
        rm.Reg.CTRL,
        rm.CTRL_ENABLE | rm.CTRL_FILTER_EN | rm.CTRL_ALARM_EN | rm.CTRL_EMA_EN,
    )

    temps: List[int] = []
    expect: List[int] = []
    for t in EMA_SCENARIO:
        sensor.set_temperature_c(t)
        dev.sample()
        temps.append(tmp102_word(t))
        expect.append(decode_temp(dev.read_reg(rm.Reg.TEMP_FILTERED)) & 0xFFFF)

    header_t = (
        "ema_temp.hex -- EMA convergence scenario (input temperatures)\n"
        "Format : one 16-bit TMP102 temperature word per line (see\n"
        "         temp_vectors.hex). Apply one word per sample, in order.\n"
        "Setup  : CTRL = ENABLE|FILTER_EN|ALARM_EN|EMA_EN (filter + EMA active,\n"
        "         alpha = 1/8). Sequence: 4.0 C, then 8.0 C x60, then 2.0 C x60.\n"
        "Pair   : line i corresponds to line i of ema_expect.hex."
    )
    header_e = (
        "ema_expect.hex -- expected TEMP_FILTERED for ema_temp.hex\n"
        "Format : one 16-bit signed Q8.8 value per line, 4 hex digits (two's\n"
        "         complement). This is the value the core must write to\n"
        "         TEMP_FILTERED after processing the matching ema_temp.hex line.\n"
        "Note   : the guard-bit EMA converges exactly onto the target (e.g.\n"
        "         8.0 C = 0x0800); the old shift-only EMA stalled at 0x07F9."
    )
    write_hex(outdir / "ema_temp.hex", header_t, temps, 4)
    write_hex(outdir / "ema_expect.hex", header_e, expect, 4)


# ---------------------------------------------------------------------------
# 6) UART out-of-range header vectors
# ---------------------------------------------------------------------------
def gen_uart_oob(outdir: Path) -> None:
    stream = bytearray()
    stream += encode_read(0x100)   # header 0x40 -> out of range, reply 00000000
    stream += encode_read(0x1FC)   # header 0x7F -> out of range, reply 00000000
    stream += encode_write(0x100, 0x11223344)  # header 0xC0 -> consumed, ignored
    stream += encode_read(rm.Reg.ID)           # valid read -> 0x43434831

    header = (
        "uart_oob.hex -- UART out-of-range header vectors\n"
        "Format : one UART byte per line, 2 hex digits, in transmission order\n"
        "         (same framing as uart_frames.hex).\n"
        "Contents:\n"
        "  read  header 0x40 (addr 0x100)  -> reply 00 00 00 00\n"
        "  read  header 0x7F (addr 0x1FC)  -> reply 00 00 00 00\n"
        "  write header 0xC0 (addr 0x100) + 4 data bytes -> consumed, ignored\n"
        "  read  header 0x00 (addr 0x000)  -> reply 31 48 43 43 (ID)\n"
        "Expect : no error; frame synchronisation is preserved after the\n"
        "         out-of-range write."
    )
    write_hex(outdir / "uart_oob.hex", header, list(stream), 2)


# ---------------------------------------------------------------------------
# 7) Alarm threshold write/read vectors
# ---------------------------------------------------------------------------
def gen_alarm_thresh(outdir: Path) -> None:
    stream = bytearray()
    stream += encode_write(rm.Reg.ALARM_LOW_WARN, 3 * 256)    # 3.0 C
    stream += encode_write(rm.Reg.ALARM_HIGH_WARN, 5 * 256)   # 5.0 C
    stream += encode_read(rm.Reg.ALARM_LOW_WARN)
    stream += encode_read(rm.Reg.ALARM_HIGH_WARN)

    header = (
        "alarm_thresh.hex -- alarm threshold write/read vectors (UART bytes)\n"
        "Format : one UART byte per line, 2 hex digits, in transmission order\n"
        "         (same framing as uart_frames.hex).\n"
        "Contents:\n"
        "  write ALARM_LOW_WARN  = 3.0 C  (0x00000300)\n"
        "  write ALARM_HIGH_WARN = 5.0 C  (0x00000500)\n"
        "  read  ALARM_LOW_WARN  -> 00 03 00 00\n"
        "  read  ALARM_HIGH_WARN -> 00 05 00 00\n"
        "Note   : thresholds are signed Q8.8, sign-extended in 32 bits; writes\n"
        "         saturate to 16 bits."
    )
    write_hex(outdir / "alarm_thresh.hex", header, list(stream), 2)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--outdir", default="tb/vectors", help="output directory")
    args = parser.parse_args()
    outdir = Path(args.outdir)
    outdir.mkdir(parents=True, exist_ok=True)

    gen_temp_vectors(outdir)
    gen_alarm_vectors(outdir)
    gen_i2c_faults(outdir)
    gen_uart_frames(outdir)
    gen_ema_vectors(outdir)
    gen_uart_oob(outdir)
    gen_alarm_thresh(outdir)

    for name in ("temp_vectors.hex", "alarm_temp.hex", "alarm_expect.hex",
                 "i2c_faults.hex", "uart_frames.hex", "ema_temp.hex",
                 "ema_expect.hex", "uart_oob.hex", "alarm_thresh.hex"):
        path = outdir / name
        print(f"wrote {path} ({len(path.read_text().splitlines())} lines)")


if __name__ == "__main__":
    main()
