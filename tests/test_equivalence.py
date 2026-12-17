"""Equivalence test: slim model vs. original model with removed features off.

The slim ``golden_model`` package must reproduce the *functional* register
values of the original full-feature model when the removed features are
disabled.  This test drives both models with an identical, seeded random
stimulus and compares the registers that exist in both.

The EMA path is intentionally **not** compared here: the slim model uses a
guard-bit accumulator to remove the floor bias of the original shift-only EMA,
so the two EMA outputs differ by design.  The equivalence run therefore keeps
``EMA_EN`` off (filtered == raw in both models); the new EMA is covered by the
standalone tests at the bottom of this file.

Configuration applied to the ORIGINAL model to emulate the slim feature set:

* ``CTRL`` = ENABLE | FILTER_EN | ALARM_EN  (EMA/median/slew/WMA/cal/FIFO/stuck
  disabled)
* critical alarm thresholds pushed out of range so the two removed channels
  never fire
* stuck detection disabled

Registers compared (same address in both models):
ID, CTRL, STATUS (masked to the slim bits), SAMPLE_PERIOD, I2C_CFG, TEMP_RAW,
TEMP_FILTERED, TEMP_MIN, TEMP_MAX, ALARM_LOW_WARN, ALARM_HIGH_WARN, ALARM_CFG,
SAMPLE_CNT, ERROR_CNT, SCRATCH.

Run directly:  python3 tests/test_equivalence.py
"""

from __future__ import annotations

import random
import sys
from pathlib import Path
from typing import Dict, List, Tuple

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

from golden_model import ColdChainMonitor, I2CBus, TMP102Sensor, decode_temp  # noqa: E402
from golden_model import regmap as slim_rm  # noqa: E402
from reference.golden_model_original import (  # noqa: E402
    ColdChainMonitor as RefMonitor,
    I2CBus as RefBus,
    TMP102Sensor as RefSensor,
)
from reference.golden_model_original import regmap as ref_rm  # noqa: E402

# ---------------------------------------------------------------------------
# Registers compared (name, address) -- identical addresses in both models.
# ---------------------------------------------------------------------------
COMMON_REGS: List[Tuple[str, int]] = [
    ("ID", int(slim_rm.Reg.ID)),
    ("CTRL", int(slim_rm.Reg.CTRL)),
    ("STATUS", int(slim_rm.Reg.STATUS)),
    ("SAMPLE_PERIOD", int(slim_rm.Reg.SAMPLE_PERIOD)),
    ("I2C_CFG", int(slim_rm.Reg.I2C_CFG)),
    ("TEMP_RAW", int(slim_rm.Reg.TEMP_RAW)),
    ("TEMP_FILTERED", int(slim_rm.Reg.TEMP_FILTERED)),
    ("TEMP_MIN", int(slim_rm.Reg.TEMP_MIN)),
    ("TEMP_MAX", int(slim_rm.Reg.TEMP_MAX)),
    ("ALARM_LOW_WARN", int(slim_rm.Reg.ALARM_LOW_WARN)),
    ("ALARM_HIGH_WARN", int(slim_rm.Reg.ALARM_HIGH_WARN)),
    ("ALARM_CFG", int(slim_rm.Reg.ALARM_CFG)),
    ("SAMPLE_CNT", int(slim_rm.Reg.SAMPLE_CNT)),
    ("ERROR_CNT", int(slim_rm.Reg.ERROR_CNT)),
    ("SCRATCH", int(slim_rm.Reg.SCRATCH)),
]

SLIM_STATUS_MASK = (
    slim_rm.STATUS_SAMPLE_VALID
    | slim_rm.STATUS_FILTER_INIT
    | slim_rm.STATUS_NACK_ERR
    | slim_rm.STATUS_TIMEOUT_ERR
    | slim_rm.STATUS_RANGE_ERR
    | slim_rm.STATUS_ALARM_LOW_WARN
    | slim_rm.STATUS_ALARM_HIGH_WARN
    | slim_rm.STATUS_ANY_ALARM
    | slim_rm.STATUS_LATCH_LOW_WARN
    | slim_rm.STATUS_LATCH_HIGH_WARN
)

SENSOR_ADDR = 0x48
# EMA disabled on purpose: the slim EMA (guard bits) intentionally differs from
# the original shift-only EMA.  See the standalone EMA tests below.
COMMON_CTRL = (
    slim_rm.CTRL_ENABLE
    | slim_rm.CTRL_FILTER_EN
    | slim_rm.CTRL_ALARM_EN
)

BOUNDARY_TEMPS = [
    1.9375, 2.0, 2.0625,      # low_warn boundary (<= 2.0)
    7.9375, 8.0, 8.0625,      # high_warn boundary (>= 8.0)
    4.0, -5.0, 12.0, -110.0,  # in-range / excursion / out-of-range
]


def make_pair() -> Tuple[ColdChainMonitor, RefMonitor]:
    slim_bus = I2CBus()
    slim_sensor = TMP102Sensor(SENSOR_ADDR)
    slim = ColdChainMonitor(bus=slim_bus, sensor=slim_sensor)

    ref_bus = RefBus()
    ref_sensor = RefSensor(SENSOR_ADDR)
    ref = RefMonitor(bus=ref_bus, sensor=ref_sensor)

    # Common configuration.
    slim.write_reg(slim_rm.Reg.CTRL, COMMON_CTRL)
    ref.write_reg(ref_rm.Reg.CTRL, COMMON_CTRL)
    # Keep the original's FILTER_CFG at default (EMA shift = 3).
    ref.write_reg(ref_rm.Reg.FILTER_CFG, ref_rm.DEFAULT_FILTER_CFG)
    # Push critical thresholds far away so the removed channels never fire.
    ref.write_reg(ref_rm.Reg.ALARM_LOW_CRIT, -100 * 256)
    ref.write_reg(ref_rm.Reg.ALARM_HIGH_CRIT, 100 * 256)
    return slim, ref


def compare(slim: ColdChainMonitor, ref: RefMonitor) -> Dict[str, Tuple[int, int]]:
    diffs: Dict[str, Tuple[int, int]] = {}
    for name, addr in COMMON_REGS:
        sv = slim.read_reg(addr)
        rv = ref.read_reg(addr)
        if name == "STATUS":
            sv &= SLIM_STATUS_MASK
            rv &= SLIM_STATUS_MASK
        if sv != rv:
            diffs[name] = (sv, rv)
    return diffs


def random_action(rng: random.Random) -> Tuple:
    r = rng.random()
    if r < 0.40:
        temp = rng.choice(BOUNDARY_TEMPS) if rng.random() < 0.6 else rng.uniform(-40.0, 60.0)
        return ("temp", round(temp, 4))
    if r < 0.68:
        return ("sample",)
    if r < 0.76:
        ctrl = COMMON_CTRL
        if rng.random() < 0.3:
            ctrl ^= slim_rm.CTRL_ENABLE
        if rng.random() < 0.3:
            ctrl ^= slim_rm.CTRL_CONT_MODE
        if rng.random() < 0.2:
            ctrl ^= slim_rm.CTRL_FILTER_EN
        if rng.random() < 0.15:
            ctrl |= slim_rm.CTRL_SAMPLE_START
        if rng.random() < 0.10:
            ctrl |= slim_rm.CTRL_CLEAR_STATS
        return ("ctrl", ctrl)
    if r < 0.82:
        reg = rng.choice([slim_rm.Reg.ALARM_LOW_WARN, slim_rm.Reg.ALARM_HIGH_WARN])
        val = rng.choice([-25600, -512, 0, 512, 2048, 2560, 25600,
                          rng.randint(-40000, 40000)])
        return ("threshold", int(reg), val)
    if r < 0.86:
        return ("status_w1c", rng.choice([
            slim_rm.STATUS_NACK_ERR,
            slim_rm.STATUS_TIMEOUT_ERR,
            slim_rm.STATUS_RANGE_ERR,
            slim_rm.STATUS_LATCH_LOW_WARN,
            slim_rm.STATUS_LATCH_HIGH_WARN,
            0xFFFFFFFF,
        ]))
    if r < 0.89:
        hyst = rng.choice([0, 8, 16, 32])
        debounce = rng.choice([0, 1, 2, 3])
        return ("alarm_cfg", (hyst << slim_rm.ALARM_HYST_LSB) | (debounce << slim_rm.ALARM_DEBOUNCE_LSB))
    if r < 0.92:
        return ("sample_period", rng.choice([0, 100, 500, 1000, 2000]))
    if r < 0.94:
        return ("scratch", rng.getrandbits(32))
    if r < 0.96:
        return ("advance", rng.choice([100, 500, 1000, 2500]))
    if r < 0.98:
        return ("nack", rng.randint(1, 3))
    if r < 0.99:
        return ("timeout", rng.randint(1, 3))
    return ("reset",)


def apply_action(dev, sensor, action: Tuple) -> None:
    kind = action[0]
    if kind == "temp":
        sensor.set_temperature_c(action[1])
    elif kind == "sample":
        dev.sample()
    elif kind == "ctrl":
        dev.write_reg(slim_rm.Reg.CTRL, action[1])
    elif kind == "threshold":
        dev.write_reg(action[1], action[2])
    elif kind == "status_w1c":
        dev.write_reg(slim_rm.Reg.STATUS, action[1])
    elif kind == "alarm_cfg":
        dev.write_reg(slim_rm.Reg.ALARM_CFG, action[1])
    elif kind == "sample_period":
        dev.write_reg(slim_rm.Reg.SAMPLE_PERIOD, action[1])
    elif kind == "scratch":
        dev.write_reg(slim_rm.Reg.SCRATCH, action[1])
    elif kind == "advance":
        dev.advance_ms(action[1])
    elif kind == "nack":
        dev.bus.inject_nack(SENSOR_ADDR, action[1])
    elif kind == "timeout":
        dev.bus.inject_timeout(SENSOR_ADDR, action[1])
    elif kind == "reset":
        dev.write_reg(slim_rm.Reg.CTRL, slim_rm.CTRL_SOFT_RESET)
        dev.write_reg(slim_rm.Reg.CTRL, COMMON_CTRL)
    else:  # pragma: no cover
        raise AssertionError(f"unknown action {action}")


def run_equivalence(seed: int = 20240517, steps: int = 600) -> List[Tuple[int, Tuple, Dict]]:
    rng = random.Random(seed)
    slim, ref = make_pair()
    mismatches: List[Tuple[int, Tuple, Dict]] = []
    for step in range(steps):
        action = random_action(rng)
        apply_action(slim, slim.sensor, action)
        apply_action(ref, ref.sensor, action)
        diffs = compare(slim, ref)
        if diffs:
            mismatches.append((step, action, diffs))
            if len(mismatches) >= 5:
                break
    return mismatches


def test_equivalence_random_stimulus():
    mismatches = run_equivalence()
    if mismatches:
        lines = []
        for step, action, diffs in mismatches:
            lines.append(f"  step {step} action={action}: {diffs}")
        raise AssertionError("equivalence FAILED:\n" + "\n".join(lines))


def test_removed_registers_read_zero_and_ignore_writes():
    """Removed registers must read 0 and ignore writes."""
    slim, _ = make_pair()
    removed = [
        0x14,  # FILTER_CFG
        0x18,  # CAL_OFFSET
        0x1C,  # CAL_GAIN
        0x24,  # TEMP_CAL
        0x2C,  # TEMP_EMA
        0x30,  # TEMP_WMA
        0x44,  # ALARM_LOW_CRIT
        0x48,  # ALARM_HIGH_CRIT
        0x50,  # EXCURSION_CNT
        0x54,  # EXCURSION_TIME_MS
        0x60,  # FIFO_CTRL
        0x64,  # FIFO_STATUS
        0x68,  # FIFO_DATA
        0x6C,  # SENSOR_CFG (removed in this revision)
    ]
    for addr in removed:
        assert slim.read_reg(addr) == 0, f"0x{addr:02X} should read 0"
        slim.write_reg(addr, 0xDEADBEEF)
        assert slim.read_reg(addr) == 0, f"0x{addr:02X} write must be ignored"


# ---------------------------------------------------------------------------
# Standalone tests for the new guard-bit EMA (intentionally different from the
# original shift-only EMA, so not part of the equivalence run above)
# ---------------------------------------------------------------------------
EMA_STEPS = [(4.0, 8.0), (12.0, 8.0), (4.0, 2.0), (0.0, 2.0)]


def _ema_run(start_c: float, target_c: float, samples: int = 300):
    bus = I2CBus()
    sensor = TMP102Sensor(SENSOR_ADDR)
    dev = ColdChainMonitor(bus=bus, sensor=sensor)
    dev.write_reg(
        slim_rm.Reg.CTRL,
        slim_rm.CTRL_ENABLE | slim_rm.CTRL_FILTER_EN
        | slim_rm.CTRL_ALARM_EN | slim_rm.CTRL_EMA_EN,
    )
    dev.write_reg(
        slim_rm.Reg.ALARM_CFG,
        (16 << slim_rm.ALARM_HYST_LSB) | (2 << slim_rm.ALARM_DEBOUNCE_LSB),
    )
    sensor.set_temperature_c(start_c)
    dev.sample()
    sensor.set_temperature_c(target_c)
    target_q = int(round(target_c * 256))
    reached = None
    alarm = None
    trace = []
    for i in range(1, samples + 1):
        dev.sample()
        f = decode_temp(dev.read_reg(slim_rm.Reg.TEMP_FILTERED))
        trace.append(f)
        if reached is None and f == target_q:
            reached = i
        st = dev.get_status_fields()
        if alarm is None and (st["alarm_high_warn"] or st["alarm_low_warn"]):
            alarm = i
    return reached, alarm, trace


def test_ema_guard_bit_convergence():
    """A held step must reach the exact target (Q8.8) within 300 samples."""
    for start_c, target_c in EMA_STEPS:
        reached, alarm, trace = _ema_run(start_c, target_c)
        assert reached is not None, f"{start_c}->{target_c}: never reached target"
        assert reached <= 300, f"{start_c}->{target_c}: reached only at {reached}"
        assert alarm is not None, f"{start_c}->{target_c}: alarm never fired"
        assert trace[-1] == int(round(target_c * 256))


def test_ema_step_response_vs_float():
    """Max |integer EMA - ideal float EMA| in LSB for a 4.0 -> 8.0 step."""
    _, _, trace = _ema_run(4.0, 8.0, samples=200)
    y = 4.0
    x = 8.0
    max_diff = 0
    for f in trace:
        y = y + (x - y) / 8.0
        max_diff = max(max_diff, abs(f - round(y * 256)))
    assert max_diff <= 2, f"max LSB difference vs float EMA = {max_diff}"


def test_ema_off_matches_original():
    """With EMA off the slim filtered value equals the original's."""
    slim, ref = make_pair()
    for temp_c in (4.0, 8.0, 2.0, -5.0, 12.0):
        slim.sensor.set_temperature_c(temp_c)
        ref.sensor.set_temperature_c(temp_c)
        slim.sample()
        ref.sample()
        assert slim.read_reg(slim_rm.Reg.TEMP_FILTERED) == ref.read_reg(ref_rm.Reg.TEMP_FILTERED)


def _main() -> int:
    print("Equivalence test: slim model vs original (removed features disabled)")
    print("Seed = 20240517, steps = 600")
    mismatches = run_equivalence()
    if mismatches:
        print("\nRESULT: FAIL")
        for step, action, diffs in mismatches:
            print(f"  step {step} action={action}: {diffs}")
        return 1
    print("\nRESULT: PASS (all compared registers identical for 600 steps)")
    return 0


if __name__ == "__main__":
    raise SystemExit(_main())
