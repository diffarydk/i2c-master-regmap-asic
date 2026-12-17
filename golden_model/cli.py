"""CLI demo for the slim Cold-Chain I2C Master golden model.

Examples:
    python -m golden_model
    python -m golden_model --scenario alarm
    python -m golden_model --scenario filter
    python -m golden_model --scenario uart
"""

from __future__ import annotations

import argparse
from typing import List, Tuple

from . import regmap as rm
from .analytics import compute_metrics
from .device import ColdChainMonitor
from .fixed import q8_8_to_c
from .i2c import I2CBus, TMP102Sensor
from .uart import UartHost, encode_read, encode_write

# ---------------------------------------------------------------------------
# Scenarios: list of (sensor_temperature_c, hold_ms)
# ---------------------------------------------------------------------------
# Hysteresis = 1.0 degC, debounce = 2 samples.  Filter disabled so that the
# alarm engine sees the raw temperature and the boundary behaviour is crisp.
ALARM_SCENARIO: List[Tuple[float, int]] = (
    [(4.0, 1000)] * 2          # in range
    + [(8.0, 1000)] * 2        # high_warn entry (>= 8.0), asserts on 2nd sample
    + [(7.5, 1000)] * 2        # inside hysteresis band (release needs <= 7.0)
    + [(6.0, 1000)] * 2        # below release threshold -> de-asserts
    + [(2.0, 1000)] * 2        # low_warn entry (<= 2.0), asserts on 2nd sample
    + [(2.5, 1000)] * 2        # inside hysteresis band (release needs >= 3.0)
    + [(3.0, 1000)] * 2        # above release threshold -> de-asserts
    + [(4.0, 1000)] * 2        # back in range
)

# EMA demo: filter enabled, alpha = 1/8; a step from 4 to 12 degC.
FILTER_SCENARIO: List[Tuple[float, int]] = (
    [(4.0, 1000)] * 2 + [(12.0, 1000)] * 10
)

# Alarm demo with the EMA filter ACTIVE.  The old (biased) EMA stalled ~7 LSB
# below the target, so a step 4.0 -> 8.0 never reached high_warn.  With the
# guard-bit EMA the filtered value converges exactly onto the target and both
# alarms fire.  Holds are long enough for the EMA to settle (alpha = 1/8).
ALARM_EMA_SCENARIO: List[Tuple[float, int]] = (
    [(4.0, 1000)] * 2
    + [(8.0, 1000)] * 80      # EMA -> 8.0 exactly, high_warn asserts
    + [(2.0, 1000)] * 80      # EMA -> 2.0 exactly, low_warn asserts
    + [(4.0, 1000)] * 80      # back in range
)


def _s(value: int) -> int:
    """Interpret a 32-bit register value as signed."""
    return value - (1 << 32) if value & (1 << 31) else value


def _configure(dev: ColdChainMonitor, *, filter_en: bool) -> None:
    ctrl = rm.CTRL_ENABLE | rm.CTRL_ALARM_EN
    if filter_en:
        ctrl |= rm.CTRL_FILTER_EN | rm.CTRL_EMA_EN
    dev.write_reg(rm.Reg.CTRL, ctrl)
    dev.write_reg(rm.Reg.SAMPLE_PERIOD, 1000)
    # Hysteresis = 1.0 degC (16 x 1/16), debounce = 2 samples.
    dev.write_reg(rm.Reg.ALARM_CFG, (16 << rm.ALARM_HYST_LSB) | (2 << rm.ALARM_DEBOUNCE_LSB))


def run_alarm_demo() -> None:
    bus = I2CBus()
    sensor = TMP102Sensor(addr=0x48)
    dev = ColdChainMonitor(bus=bus, sensor=sensor)
    _configure(dev, filter_en=False)

    print("Scenario: alarm (filter disabled, hysteresis = 1.0 C, debounce = 2)")
    print(
        f"{'t(ms)':>7} {'sensor':>8} {'raw':>8} {'filt':>8} "
        f"{'hi':>4} {'lo':>4} {'lhi':>4} {'llo':>4}"
    )
    prev = None
    for temp_c, hold_ms in ALARM_SCENARIO:
        sensor.set_temperature_c(temp_c)
        dev.sample()
        st = dev.get_status_fields()
        row = (
            st["alarm_high_warn"],
            st["alarm_low_warn"],
            st["latch_high_warn"],
            st["latch_low_warn"],
        )
        if row != prev:
            print(
                f"{dev.time_ms:7d} {temp_c:8.2f} "
                f"{q8_8_to_c(_s(dev.read_reg(rm.Reg.TEMP_RAW))):8.3f} "
                f"{q8_8_to_c(_s(dev.read_reg(rm.Reg.TEMP_FILTERED))):8.3f} "
                f"{int(row[0]):4d} {int(row[1]):4d} {int(row[2]):4d} {int(row[3]):4d}"
            )
            prev = row
        dev.advance_ms(hold_ms)

    st = dev.get_status_fields()
    print("\nFinal status:", {k: v for k, v in st.items() if v})
    print("TEMP_MIN/MAX:", q8_8_to_c(_s(dev.read_reg(rm.Reg.TEMP_MIN))),
          q8_8_to_c(_s(dev.read_reg(rm.Reg.TEMP_MAX))))
    print("SAMPLE_CNT:", dev.read_reg(rm.Reg.SAMPLE_CNT),
          "ERROR_CNT:", dev.read_reg(rm.Reg.ERROR_CNT))

    # W1C: clear the sticky latches.
    dev.write_reg(rm.Reg.STATUS, rm.STATUS_LATCH_LOW_WARN | rm.STATUS_LATCH_HIGH_WARN)
    st = dev.get_status_fields()
    print("After W1C, latches:", st["latch_low_warn"], st["latch_high_warn"])


def run_alarm_ema_demo() -> None:
    bus = I2CBus()
    sensor = TMP102Sensor(addr=0x48)
    dev = ColdChainMonitor(bus=bus, sensor=sensor)
    _configure(dev, filter_en=True)

    print("Scenario: alarm_ema (EMA active alpha=1/8, hysteresis = 1.0 C, debounce = 2)")
    print(
        f"{'t(ms)':>7} {'sensor':>8} {'raw':>8} {'filt':>8} "
        f"{'hi':>4} {'lo':>4} {'lhi':>4} {'llo':>4}"
    )
    prev = None
    for i, (temp_c, hold_ms) in enumerate(ALARM_EMA_SCENARIO):
        sensor.set_temperature_c(temp_c)
        dev.sample()
        st = dev.get_status_fields()
        row = (
            st["alarm_high_warn"],
            st["alarm_low_warn"],
            st["latch_high_warn"],
            st["latch_low_warn"],
        )
        if row != prev or i % 20 == 0:
            print(
                f"{dev.time_ms:7d} {temp_c:8.2f} "
                f"{q8_8_to_c(_s(dev.read_reg(rm.Reg.TEMP_RAW))):8.3f} "
                f"{q8_8_to_c(_s(dev.read_reg(rm.Reg.TEMP_FILTERED))):8.3f} "
                f"{int(row[0]):4d} {int(row[1]):4d} {int(row[2]):4d} {int(row[3]):4d}"
            )
            prev = row
        dev.advance_ms(hold_ms)

    st = dev.get_status_fields()
    print("\nFinal status:", {k: v for k, v in st.items() if v})
    print("TEMP_MIN/MAX:", q8_8_to_c(_s(dev.read_reg(rm.Reg.TEMP_MIN))),
          q8_8_to_c(_s(dev.read_reg(rm.Reg.TEMP_MAX))))


def run_filter_demo() -> None:
    bus = I2CBus()
    sensor = TMP102Sensor(addr=0x48)
    dev = ColdChainMonitor(bus=bus, sensor=sensor)
    _configure(dev, filter_en=True)

    print("Scenario: filter (EMA alpha = 1/8, step 4.0 -> 12.0 C)")
    print(f"{'t(ms)':>7} {'sensor':>8} {'raw':>8} {'filt':>8}")
    for temp_c, hold_ms in FILTER_SCENARIO:
        sensor.set_temperature_c(temp_c)
        dev.sample()
        print(
            f"{dev.time_ms:7d} {temp_c:8.2f} "
            f"{q8_8_to_c(_s(dev.read_reg(rm.Reg.TEMP_RAW))):8.3f} "
            f"{q8_8_to_c(_s(dev.read_reg(rm.Reg.TEMP_FILTERED))):8.3f}"
        )
        dev.advance_ms(hold_ms)


def run_uart_demo() -> None:
    bus = I2CBus()
    sensor = TMP102Sensor(addr=0x48)
    dev = ColdChainMonitor(bus=bus, sensor=sensor)
    host = UartHost(dev)

    print("Scenario: uart (host register access over the UART frame protocol)")
    print("Write SCRATCH frame:", encode_write(rm.Reg.SCRATCH, 0x11223344).hex(" "))
    host.feed_bytes(encode_write(rm.Reg.SCRATCH, 0x11223344))
    print("SCRATCH readback   : 0x%08X" % host.read_reg(rm.Reg.SCRATCH))
    print("Read ID frame      :", encode_read(rm.Reg.ID).hex(" "))
    print("ID readback        : 0x%08X" % host.read_reg(rm.Reg.ID))

    # Configure and take a sample via UART frames.
    host.write_reg(rm.Reg.CTRL, rm.CTRL_ENABLE | rm.CTRL_ALARM_EN)
    sensor.set_temperature_c(9.0)
    host.write_reg(rm.Reg.CTRL, rm.CTRL_ENABLE | rm.CTRL_ALARM_EN | rm.CTRL_SAMPLE_START)
    print("TEMP_RAW via UART  :", q8_8_to_c(_s(host.read_reg(rm.Reg.TEMP_RAW))))
    print("STATUS via UART    : 0x%08X" % host.read_reg(rm.Reg.STATUS))

    metrics = compute_metrics([4.0, 4.0, 9.0, 10.5, 4.0], sample_period_ms=1000)
    print("\nCold-chain analytics (in-range = low_warn < t < high_warn):")
    for key, value in metrics.items():
        if isinstance(value, float):
            print(f"  {key}: {value:.3f}")
        else:
            print(f"  {key}: {value}")


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--scenario",
        choices=["alarm", "alarm_ema", "filter", "uart"],
        default="alarm",
        help="demo scenario to run",
    )
    args = parser.parse_args()
    if args.scenario == "alarm":
        run_alarm_demo()
    elif args.scenario == "alarm_ema":
        run_alarm_ema_demo()
    elif args.scenario == "filter":
        run_filter_demo()
    else:
        run_uart_demo()


if __name__ == "__main__":
    main()
