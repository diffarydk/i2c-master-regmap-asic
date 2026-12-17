"""Behaviour tests for the slim cold-chain monitor golden model.

Covers the retained feature set: register map, I2C master (retry/NACK/timeout),
EMA filter, two-channel alarm engine (hysteresis/debounce/latch/W1C), min/max,
counters, continuous mode and the UART host protocol.
"""

from __future__ import annotations

import sys
from pathlib import Path

import pytest

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

from golden_model import (  # noqa: E402
    ColdChainMonitor,
    I2CBus,
    I2CMaster,
    I2CNackError,
    I2CTimeoutError,
    Reg,
    TMP102Sensor,
    UartHost,
    c_to_q8_8,
    compute_metrics,
    decode_temp,
    encode_read,
    encode_temp,
    encode_write,
    parse_frames,
)
from golden_model import regmap as rm  # noqa: E402
from golden_model.fixed import asr, s16, s32, sat_s16, u32  # noqa: E402


def make_dev() -> ColdChainMonitor:
    bus = I2CBus()
    sensor = TMP102Sensor(0x48)
    return ColdChainMonitor(bus=bus, sensor=sensor)


def set_temp(dev: ColdChainMonitor, temp_c: float) -> None:
    assert dev.sensor is not None
    dev.sensor.set_temperature_c(temp_c)


def configure(dev, *, ctrl_extra=0, alarm_cfg=None, sample_period=None, i2c_cfg=None):
    dev.write_reg(Reg.CTRL, rm.CTRL_ENABLE | ctrl_extra)
    if alarm_cfg is not None:
        dev.write_reg(Reg.ALARM_CFG, alarm_cfg)
    if sample_period is not None:
        dev.write_reg(Reg.SAMPLE_PERIOD, sample_period)
    if i2c_cfg is not None:
        dev.write_reg(Reg.I2C_CFG, i2c_cfg)


# ---------------------------------------------------------------------------
# Register map
# ---------------------------------------------------------------------------
def test_defaults_and_readonly():
    dev = make_dev()
    assert dev.read_reg(Reg.ID) == 0x43434831
    assert dev.read_reg(Reg.CTRL) == rm.DEFAULT_CTRL
    assert dev.read_reg(Reg.ALARM_CFG) == rm.DEFAULT_ALARM_CFG

    dev.write_reg(Reg.SCRATCH, 0x11223344)
    assert dev.read_reg(Reg.SCRATCH) == 0x11223344
    assert dev.host_read_reg_bytes(Reg.SCRATCH) == b"\x44\x33\x22\x11"

    before = dev.read_reg(Reg.TEMP_RAW)
    dev.write_reg(Reg.TEMP_RAW, 123)
    assert dev.read_reg(Reg.TEMP_RAW) == before
    dev.write_reg(Reg.ID, 0)
    assert dev.read_reg(Reg.ID) == 0x43434831

    with pytest.raises(ValueError):
        dev.read_reg(0x01)
    with pytest.raises(ValueError):
        dev.write_reg(0x02, 0)


def test_removed_registers_read_zero():
    dev = make_dev()
    for addr in (0x14, 0x18, 0x1C, 0x24, 0x2C, 0x30, 0x44, 0x48,
                 0x50, 0x54, 0x60, 0x64, 0x68, 0x6C):
        assert dev.read_reg(addr) == 0
        dev.write_reg(addr, 0xDEADBEEF)
        assert dev.read_reg(addr) == 0


def test_reserved_bits_masked():
    dev = make_dev()
    dev.write_reg(Reg.I2C_CFG, 0xFFFFFFFF)
    assert dev.read_reg(Reg.I2C_CFG) == 0xFFFF007F  # prescale field removed
    dev.write_reg(Reg.ALARM_CFG, 0xFFFFFFFF)
    assert dev.read_reg(Reg.ALARM_CFG) == 0x0000FFFF


def test_soft_reset_and_clear_stats():
    dev = make_dev()
    configure(dev, ctrl_extra=rm.CTRL_ALARM_EN)
    dev.write_reg(Reg.SCRATCH, 0xDEADBEEF)
    set_temp(dev, 4.0)
    assert dev.sample()
    assert dev.read_reg(Reg.SAMPLE_CNT) == 1

    dev.write_reg(Reg.CTRL, rm.CTRL_ENABLE | rm.CTRL_ALARM_EN | rm.CTRL_CLEAR_STATS)
    assert dev.read_reg(Reg.SAMPLE_CNT) == 0
    assert dev.read_reg(Reg.TEMP_MIN) == 0

    dev.write_reg(Reg.CTRL, rm.CTRL_SOFT_RESET)
    assert dev.read_reg(Reg.SCRATCH) == 0
    assert dev.read_reg(Reg.CTRL) == rm.DEFAULT_CTRL
    assert dev.read_reg(Reg.STATUS) == 0
    assert not dev.sample()  # disabled


# ---------------------------------------------------------------------------
# I2C master / TMP102
# ---------------------------------------------------------------------------
def test_i2c_read_pointer_and_two_bytes():
    bus = I2CBus()
    sensor = TMP102Sensor(0x48)
    bus.attach(sensor)
    master = I2CMaster(bus)
    sensor.set_temperature_c(4.1875)
    q = master.read_temperature_q8_8(0x48, retry_count=0, time_ms=10)
    assert q == c_to_q8_8(4.1875)
    w_tx, r_tx = bus.transactions
    assert w_tx.op == "W" and w_tx.data == b"\x00"
    assert r_tx.op == "R" and len(r_tx.data) == 2
    assert all(tx.ack for tx in bus.transactions)


def test_i2c_retry_nack_timeout():
    bus = I2CBus()
    sensor = TMP102Sensor(0x48)
    bus.attach(sensor)
    master = I2CMaster(bus)

    bus.inject_nack(0x48, count=2)
    assert master.read_temperature_q8_8(0x48, retry_count=2) == sensor.temperature_q8_8()

    bus.clear_log()
    bus.inject_timeout(0x48, count=1)
    with pytest.raises(I2CTimeoutError):
        master.read_temperature_q8_8(0x48, retry_count=0)

    bus.clear_log()
    with pytest.raises(I2CNackError):
        master.read_temperature_q8_8(0x49, retry_count=0)


def test_sample_error_counters_and_w1c():
    dev = make_dev()
    configure(dev, ctrl_extra=rm.CTRL_ALARM_EN, i2c_cfg=0x48 | (1 << rm.I2C_RETRY_LSB))
    set_temp(dev, 4.0)
    assert dev.sample()

    dev.bus.inject_nack(0x48, count=2)  # retry=1 -> 2 attempts, no leftovers
    assert not dev.sample()
    st = dev.get_status_fields()
    assert st["nack_err"] and not st["sample_valid"]
    assert dev.read_reg(Reg.ERROR_CNT) == 1
    dev.write_reg(Reg.STATUS, rm.STATUS_NACK_ERR)
    assert not dev.get_status_fields()["nack_err"]

    dev.bus.inject_timeout(0x48, count=2)
    assert not dev.sample()
    assert dev.get_status_fields()["timeout_err"]
    assert dev.read_reg(Reg.ERROR_CNT) == 2

    set_temp(dev, -110.0)  # below -100 C valid window
    assert not dev.sample()
    assert dev.get_status_fields()["range_err"]
    assert dev.read_reg(Reg.ERROR_CNT) == 3


# ---------------------------------------------------------------------------
# EMA filter
# ---------------------------------------------------------------------------
def test_ema_shift_only_exact():
    dev = make_dev()
    configure(dev, ctrl_extra=rm.CTRL_FILTER_EN | rm.CTRL_EMA_EN)
    set_temp(dev, 4.0)
    assert dev.sample()
    assert decode_temp(dev.read_reg(Reg.TEMP_FILTERED)) == 1024

    set_temp(dev, 8.0)
    assert dev.sample()
    # 1024 + ((2048 - 1024) >> 3) = 1152
    assert decode_temp(dev.read_reg(Reg.TEMP_FILTERED)) == 1152

    assert dev.sample()
    # 1152 + ((2048 - 1152) >> 3) = 1264
    assert decode_temp(dev.read_reg(Reg.TEMP_FILTERED)) == 1264


def test_filter_bypass():
    dev = make_dev()
    configure(dev)  # ENABLE only
    set_temp(dev, -5.0)
    assert dev.sample()
    assert decode_temp(dev.read_reg(Reg.TEMP_FILTERED)) == c_to_q8_8(-5.0)


# ---------------------------------------------------------------------------
# Alarm engine (two channels)
# ---------------------------------------------------------------------------
def test_high_alarm_hysteresis_debounce_latch():
    dev = make_dev()
    configure(dev, ctrl_extra=rm.CTRL_ALARM_EN,
              alarm_cfg=(16 << rm.ALARM_HYST_LSB) | (2 << rm.ALARM_DEBOUNCE_LSB))
    # 7.9375 below threshold
    set_temp(dev, 7.9375)
    assert dev.sample()
    assert not dev.get_status_fields()["alarm_high_warn"]

    # 8.0 exactly -> entry (>=), first of two debounce samples
    set_temp(dev, 8.0)
    assert dev.sample()
    assert not dev.get_status_fields()["alarm_high_warn"]
    assert dev.sample()
    st = dev.get_status_fields()
    assert st["alarm_high_warn"] and st["latch_high_warn"] and st["any_alarm"]

    # 7.5 inside hysteresis band (release needs <= 7.0) -> stays
    set_temp(dev, 7.5)
    assert dev.sample()
    assert dev.get_status_fields()["alarm_high_warn"]

    # 6.0 below release -> needs 2 samples
    set_temp(dev, 6.0)
    assert dev.sample()
    assert dev.get_status_fields()["alarm_high_warn"]
    assert dev.sample()
    st = dev.get_status_fields()
    assert not st["alarm_high_warn"] and not st["any_alarm"]
    assert st["latch_high_warn"]

    dev.write_reg(Reg.STATUS, rm.STATUS_LATCH_HIGH_WARN)
    assert not dev.get_status_fields()["latch_high_warn"]


def test_low_alarm_and_debounce_zero():
    dev = make_dev()
    configure(dev, ctrl_extra=rm.CTRL_ALARM_EN,
              alarm_cfg=(8 << rm.ALARM_HYST_LSB) | (0 << rm.ALARM_DEBOUNCE_LSB))
    set_temp(dev, 2.0)  # <= 2.0, debounce 0 behaves as 1 -> immediate
    assert dev.sample()
    assert dev.get_status_fields()["alarm_low_warn"]

    set_temp(dev, 2.4375)  # inside hysteresis (release >= 2.5)
    assert dev.sample()
    assert dev.get_status_fields()["alarm_low_warn"]

    set_temp(dev, 2.5)
    assert dev.sample()
    assert not dev.get_status_fields()["alarm_low_warn"]


def test_alarm_disable_clears_active_keeps_latch():
    dev = make_dev()
    configure(dev, ctrl_extra=rm.CTRL_ALARM_EN, alarm_cfg=1 << rm.ALARM_DEBOUNCE_LSB)
    set_temp(dev, 9.0)
    assert dev.sample()
    assert dev.get_status_fields()["alarm_high_warn"]

    dev.write_reg(Reg.CTRL, rm.CTRL_ENABLE)
    assert dev.sample()
    st = dev.get_status_fields()
    assert not st["alarm_high_warn"] and st["latch_high_warn"]


# ---------------------------------------------------------------------------
# Min/max, counters, continuous mode
# ---------------------------------------------------------------------------
def test_min_max_and_counters():
    dev = make_dev()
    configure(dev, sample_period=1000)
    for temp in (5.0, 3.0, 7.0, 4.0):
        set_temp(dev, temp)
        assert dev.sample()
    assert decode_temp(dev.read_reg(Reg.TEMP_MIN)) == c_to_q8_8(3.0)
    assert decode_temp(dev.read_reg(Reg.TEMP_MAX)) == c_to_q8_8(7.0)
    assert dev.read_reg(Reg.SAMPLE_CNT) == 4


def test_continuous_mode_scheduling():
    dev = make_dev()
    configure(dev, ctrl_extra=rm.CTRL_CONT_MODE, sample_period=1000)
    set_temp(dev, 4.0)
    assert dev.advance_ms(3500) == 3
    assert dev.time_ms == 3500
    assert dev.read_reg(Reg.SAMPLE_CNT) == 3
    assert len(dev.bus.transactions) == 6


# ---------------------------------------------------------------------------
# UART host protocol
# ---------------------------------------------------------------------------
def test_uart_write_read_frames():
    dev = make_dev()
    host = UartHost(dev)

    assert encode_write(Reg.SCRATCH, 0x11223344) == bytes([0xBF, 0x44, 0x33, 0x22, 0x11])
    assert encode_read(Reg.ID) == bytes([0x00])

    host.feed_bytes(encode_write(Reg.SCRATCH, 0x11223344))
    assert dev.read_reg(Reg.SCRATCH) == 0x11223344
    assert host.read_reg(Reg.SCRATCH) == 0x11223344
    assert host.read_reg(Reg.ID) == 0x43434831


def test_uart_parse_frames():
    stream = encode_write(Reg.SCRATCH, 1) + encode_read(Reg.STATUS) + encode_write(Reg.CTRL, 5)
    assert parse_frames(stream) == [
        ("W", int(Reg.SCRATCH), 1),
        ("R", int(Reg.STATUS), None),
        ("W", int(Reg.CTRL), 5),
    ]


# ---------------------------------------------------------------------------
# Analytics boundary alignment
# ---------------------------------------------------------------------------
def test_analytics_in_range_is_strict():
    metrics = compute_metrics([1.0, 2.0, 5.0, 8.0, 9.0], sample_period_ms=1000)
    # in range = 2.0 < t < 8.0 -> only 5.0
    assert metrics["time_in_range_ms"] == 1000
    assert metrics["time_below_warn_ms"] == 2000   # 1.0 and 2.0
    assert metrics["time_above_warn_ms"] == 2000   # 8.0 and 9.0
    assert metrics["excursion_pct"] == pytest.approx(80.0)


# ---------------------------------------------------------------------------
# Configurable alarm thresholds (decision A)
# ---------------------------------------------------------------------------
def test_alarm_threshold_registers():
    dev = make_dev()
    assert decode_temp(dev.read_reg(Reg.ALARM_LOW_WARN)) == 512    # 2.0 C
    assert decode_temp(dev.read_reg(Reg.ALARM_HIGH_WARN)) == 2048  # 8.0 C

    # Reconfigure: high_warn at 5.0 C, low_warn at 3.0 C.
    dev.write_reg(Reg.ALARM_HIGH_WARN, encode_temp(c_to_q8_8(5.0)))
    dev.write_reg(Reg.ALARM_LOW_WARN, encode_temp(c_to_q8_8(3.0)))
    configure(dev, ctrl_extra=rm.CTRL_ALARM_EN, alarm_cfg=1 << rm.ALARM_DEBOUNCE_LSB)

    set_temp(dev, 4.5)
    assert dev.sample()
    assert not dev.get_status_fields()["alarm_high_warn"]

    set_temp(dev, 5.0)  # >= 5.0 -> high_warn
    assert dev.sample()
    assert dev.get_status_fields()["alarm_high_warn"]

    set_temp(dev, 3.0)  # <= 3.0 -> low_warn
    assert dev.sample()
    assert dev.get_status_fields()["alarm_low_warn"]


def test_alarm_threshold_write_saturates_signed16():
    dev = make_dev()
    dev.write_reg(Reg.ALARM_HIGH_WARN, 0x7FFFFFFF)
    assert decode_temp(dev.read_reg(Reg.ALARM_HIGH_WARN)) == 32767
    dev.write_reg(Reg.ALARM_HIGH_WARN, 0x80000000)
    assert decode_temp(dev.read_reg(Reg.ALARM_HIGH_WARN)) == -32768


# ---------------------------------------------------------------------------
# UART out-of-range headers (problem 2)
# ---------------------------------------------------------------------------
def test_uart_out_of_range_read_replies_zero():
    dev = make_dev()
    host = UartHost(dev)
    for header in (0x40, 0x41, 0x7F):  # addr 0x100 .. 0x1FC (> 0xFC)
        host.tx.clear()
        host.feed(header)
        assert bytes(host.tx) == b"\x00\x00\x00\x00"


def test_uart_out_of_range_write_consumed_and_ignored():
    dev = make_dev()
    host = UartHost(dev)
    before = dev.read_reg(Reg.SCRATCH)
    # Out-of-range write (header 0xC0 -> addr 0x100) followed by a valid read.
    host.feed_bytes(bytes([0xC0, 0x44, 0x33, 0x22, 0x11]) + encode_read(Reg.ID))
    assert dev.read_reg(Reg.SCRATCH) == before  # write ignored
    # Frame synchronisation kept: the following read reply is correct.
    assert bytes(host.tx) == (0x43434831).to_bytes(4, "little")


def test_uart_parse_frames_never_raises():
    stream = bytes([0x40, 0x7F, 0xC0, 1, 2, 3, 4, 0x00])
    frames = parse_frames(stream)
    assert ("R", 0x100, None) in frames
    assert ("R", 0x1FC, None) in frames
    assert ("W", 0x100, 0x04030201) in frames
    assert ("R", 0x00, None) in frames


# ---------------------------------------------------------------------------
# Scenario D: alarm with the EMA filter ACTIVE
# ---------------------------------------------------------------------------
def test_alarm_ema_active_fires_both_channels():
    dev = make_dev()
    configure(
        dev,
        ctrl_extra=rm.CTRL_FILTER_EN | rm.CTRL_EMA_EN | rm.CTRL_ALARM_EN,
        alarm_cfg=(16 << rm.ALARM_HYST_LSB) | (2 << rm.ALARM_DEBOUNCE_LSB),
    )
    set_temp(dev, 4.0)
    assert dev.sample()

    set_temp(dev, 8.0)
    high_at = None
    for i in range(1, 301):
        dev.sample()
        if dev.get_status_fields()["alarm_high_warn"]:
            high_at = i
            break
    assert high_at is not None, "high_warn never fired with EMA active"
    assert decode_temp(dev.read_reg(Reg.TEMP_FILTERED)) == 2048  # exactly 8.0 C

    set_temp(dev, 2.0)
    low_at = None
    for i in range(1, 301):
        dev.sample()
        if dev.get_status_fields()["alarm_low_warn"]:
            low_at = i
            break
    assert low_at is not None, "low_warn never fired with EMA active"
    assert decode_temp(dev.read_reg(Reg.TEMP_FILTERED)) == 512   # exactly 2.0 C


if __name__ == "__main__":
    raise SystemExit(pytest.main([__file__, "-v"]))
