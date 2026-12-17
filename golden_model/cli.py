"""CLI demo for the Cold-Chain I2C Master golden model.

Example:
    python -m golden_model
    python -m golden_model --scenario excursion
"""

from __future__ import annotations

import argparse
from typing import List, Tuple

from . import regmap as rm
from .analytics import compute_metrics
from .device import ColdChainMonitor, decode_fifo_entry
from .fixed import q8_8_to_c
from .i2c import I2CBus, TMP102Sensor


def build_scenario(name: str) -> List[Tuple[float, int]]:
    """Return a list of (sensor_temperature_c, hold_ms) steps."""
    if name == "normal":
        temps = [4.0, 4.0, 4.1, 4.0, 3.9, 4.0, 4.2, 4.0]
        return [(t, 1000) for t in temps]
    if name == "excursion":
        profile = [
            (4.0, 1000),
            (4.0, 1000),
            (4.2, 1000),
            (4.1, 1000),
            (12.5, 1000),   # single-sample spike rejected by median filter
            (4.0, 1000),
            (9.5, 1000),    # sustained warning excursion
        ]
        profile += [(10.5, 1000)] * 12  # sustained critical-high excursion
        profile += [(8.5, 1000), (4.0, 1000), (4.0, 1000), (4.0, 1000), (4.0, 1000)]
        return profile
    raise ValueError(f"unknown scenario: {name}")


def run_demo(scenario: str = "excursion") -> None:
    bus = I2CBus()
    sensor = TMP102Sensor(addr=0x48)
    dev = ColdChainMonitor(bus=bus, sensor=sensor)

    # Enable device, 1 s period, FIFO enabled (manual sample trigger in demo).
    ctrl = (
        rm.CTRL_ENABLE
        | rm.CTRL_FILTER_EN
        | rm.CTRL_ALARM_EN
        | rm.CTRL_FIFO_EN
        | rm.CTRL_EMA_EN
        | rm.CTRL_WMA_EN
        | rm.CTRL_MEDIAN_EN
        | rm.CTRL_SLEW_EN
        | rm.CTRL_CAL_EN
    )
    dev.write_reg(rm.Reg.CTRL, ctrl)
    dev.write_reg(rm.Reg.SAMPLE_PERIOD, 1000)
    # Tune debounce to 2 samples for a compact demo.
    dev.write_reg(rm.Reg.ALARM_CFG, (8 << rm.ALARM_HYST_LSB) | (2 << rm.ALARM_DEBOUNCE_LSB))

    print(f"Scenario: {scenario}")
    print(
        f"{'t(ms)':>7} {'sensor':>8} {'raw':>8} {'cal':>8} "
        f"{'ema':>8} {'wma':>8} {'filt':>8} {'alarm':>6}"
    )

    processed_samples_c: List[float] = []
    for temp_c, hold_ms in build_scenario(scenario):
        sensor.set_temperature_c(temp_c)
        # Trigger one sample at each step; advance time for trace timestamps.
        dev.sample()
        status = dev.get_status_fields()
        active = [ch for ch in rm.ALARM_CHANNELS if status[f"alarm_{ch}"]]
        filtered_q = dev.read_reg(rm.Reg.TEMP_FILTERED)
        processed_samples_c.append(q8_8_to_c(
            (filtered_q - (1 << 32)) if filtered_q & (1 << 31) else filtered_q
        ))
        print(
            f"{dev.time_ms:7d} {temp_c:8.2f} "
            f"{q8_8_to_c(_s(dev.read_reg(rm.Reg.TEMP_RAW))):8.3f} "
            f"{q8_8_to_c(_s(dev.read_reg(rm.Reg.TEMP_CAL))):8.3f} "
            f"{q8_8_to_c(_s(dev.read_reg(rm.Reg.TEMP_EMA))):8.3f} "
            f"{q8_8_to_c(_s(dev.read_reg(rm.Reg.TEMP_WMA))):8.3f} "
            f"{q8_8_to_c(_s(filtered_q)):8.3f} "
            f"{','.join(active) if active else '-':>6}"
        )
        dev.advance_ms(hold_ms)

    status = dev.get_status_fields()
    print("\nFinal status:", {k: v for k, v in status.items() if v})

    fifo_entries = []
    while not (dev.read_reg(rm.Reg.FIFO_STATUS) & rm.FIFO_STATUS_EMPTY):
        temp_q, flags, seq = decode_fifo_entry(dev.read_reg(rm.Reg.FIFO_DATA))
        fifo_entries.append((seq, q8_8_to_c(temp_q), flags))
    print(f"FIFO entries ({len(fifo_entries)}):")
    for seq, temp_c, flags in fifo_entries:
        print(f"  seq={seq:4d} temp={temp_c:7.3f} C flags=0b{flags:04b}")

    metrics = compute_metrics(
        processed_samples_c,
        sample_period_ms=dev.read_reg(rm.Reg.SAMPLE_PERIOD),
        low_warn_c=2.0,
        high_warn_c=8.0,
    )
    print("\nCold-chain analytics:")
    for key, value in metrics.items():
        if isinstance(value, float):
            print(f"  {key}: {value:.3f}")
        else:
            print(f"  {key}: {value}")

    print("\nI2C transactions:", len(bus.transactions))
    for tx in bus.transactions[:6]:
        print(
            f"  t={tx.time_ms}ms {tx.op} addr=0x{tx.addr:02X} "
            f"data={tx.data.hex()} ack={tx.ack} err={tx.error}"
        )
    if len(bus.transactions) > 6:
        print(f"  ... ({len(bus.transactions) - 6} more)")

    print("\nRegister snapshot:")
    for name, value in dev.register_snapshot().items():
        print(f"  {name:20s} = 0x{value:08X} ({value})")


def _s(value: int) -> int:
    """Interpret a 32-bit register value as signed."""
    return value - (1 << 32) if value & (1 << 31) else value


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--scenario",
        choices=["normal", "excursion"],
        default="excursion",
        help="temperature scenario to simulate",
    )
    args = parser.parse_args()
    run_demo(args.scenario)


if __name__ == "__main__":
    main()
