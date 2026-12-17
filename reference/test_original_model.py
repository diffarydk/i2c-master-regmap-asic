"""Regression test suite for the ORIGINAL (full-feature) golden model.

Moved here when ``golden_model`` was slimmed down for the ASIC.  It now tests
the preserved reference copy in ``reference.golden_model_original``.
"""

from __future__ import annotations

import math

import pytest

from reference.golden_model_original import (
    ColdChainMonitor,
    I2CBus,
    I2CMaster,
    I2CNackError,
    I2CTimeoutError,
    Reg,
    TMP102Sensor,
    c_to_q8_8,
    compute_metrics,
    decode_fifo_entry,
    decode_temp,
    encode_temp,
    mean_kinetic_temperature,
    q8_8_to_c,
)
from reference.golden_model_original.fixed import asr, s16, s32, sat_s16, trunc_div, u32
from reference.golden_model_original import regmap as rm


# ---------------------------------------------------------------------------
# Helpers
# ---------------------------------------------------------------------------
def make_dev() -> ColdChainMonitor:
    bus = I2CBus()
    sensor = TMP102Sensor(0x48)
    dev = ColdChainMonitor(bus=bus, sensor=sensor)
    return dev


def set_temp(dev: ColdChainMonitor, temp_c: float) -> None:
    assert dev.sensor is not None
    dev.sensor.set_temperature_c(temp_c)


def configure(
    dev: ColdChainMonitor,
    *,
    extra_ctrl: int = 0,
    filter_cfg: int | None = None,
    cal_offset: float | None = None,
    cal_gain: float | None = None,
    alarm_cfg: int | None = None,
    sensor_cfg: int | None = None,
    i2c_cfg: int | None = None,
    sample_period: int | None = None,
) -> None:
    """Enable device with a clean, explicit control word."""
    base = rm.CTRL_ENABLE | extra_ctrl
    dev.write_reg(Reg.CTRL, base)
    if filter_cfg is not None:
        dev.write_reg(Reg.FILTER_CFG, filter_cfg)
    if cal_offset is not None:
        dev.write_reg(Reg.CAL_OFFSET, encode_temp(c_to_q8_8(cal_offset)))
    if cal_gain is not None:
        dev.write_reg(Reg.CAL_GAIN, int(round(cal_gain * 256)))
    if alarm_cfg is not None:
        dev.write_reg(Reg.ALARM_CFG, alarm_cfg)
    if sensor_cfg is not None:
        dev.write_reg(Reg.SENSOR_CFG, sensor_cfg)
    if i2c_cfg is not None:
        dev.write_reg(Reg.I2C_CFG, i2c_cfg)
    if sample_period is not None:
        dev.write_reg(Reg.SAMPLE_PERIOD, sample_period)


# ---------------------------------------------------------------------------
# Fixed-point helpers
# ---------------------------------------------------------------------------
def test_fixed_point_conversions():
    assert c_to_q8_8(0.0) == 0
    assert c_to_q8_8(1.5) == 384
    assert c_to_q8_8(-10.0) == -2560
    assert q8_8_to_c(384) == 1.5
    for q in (-32768, -2560, -1, 0, 1, 1024, 32767):
        assert decode_temp(encode_temp(q)) == q
    assert trunc_div(-7, 2) == -3
    assert trunc_div(7, -2) == -3
    assert trunc_div(-7, -2) == 3
    assert asr(-1, 1) == -1
    assert asr(-3, 1) == -2
    assert sat_s16(40000) == 32767
    assert sat_s16(-40000) == -32768


# ---------------------------------------------------------------------------
# Register map
# ---------------------------------------------------------------------------
def test_register_map_defaults_and_access():
    dev = make_dev()
    assert dev.read_reg(Reg.ID) == 0x43434831

    # Scratchpad RW and little-endian byte access
    dev.write_reg(Reg.SCRATCH, 0x11223344)
    assert dev.read_reg(Reg.SCRATCH) == 0x11223344
    assert dev.host_read_reg_bytes(Reg.SCRATCH) == b"\x44\x33\x22\x11"
    dev.host_write_reg_bytes(Reg.SCRATCH, 0xAABBCCDD)
    assert dev.read_reg(Reg.SCRATCH) == 0xAABBCCDD

    # Writes to read-only registers are ignored
    before = dev.read_reg(Reg.TEMP_FILTERED)
    dev.write_reg(Reg.TEMP_FILTERED, 123456)
    assert dev.read_reg(Reg.TEMP_FILTERED) == before
    dev.write_reg(Reg.ID, 0)
    assert dev.read_reg(Reg.ID) == 0x43434831

    # Misaligned access is rejected
    with pytest.raises(ValueError):
        dev.read_reg(0x01)
    with pytest.raises(ValueError):
        dev.write_reg(0x02, 0)

    # Reserved bits in configuration are masked off
    dev.write_reg(Reg.FILTER_CFG, 0xFFFFFFFF)
    assert dev.read_reg(Reg.FILTER_CFG) == 0xFF0FFFFF
    dev.write_reg(Reg.I2C_CFG, 0xFFFFFFFF)
    assert dev.read_reg(Reg.I2C_CFG) == 0xFFFF07FF


def test_soft_reset_and_clear_stats():
    dev = make_dev()
    configure(dev, extra_ctrl=rm.CTRL_FILTER_EN | rm.CTRL_ALARM_EN | rm.CTRL_FIFO_EN)
    dev.write_reg(Reg.SCRATCH, 0xDEADBEEF)
    set_temp(dev, 4.0)
    assert dev.sample()
    assert dev.read_reg(Reg.SAMPLE_CNT) == 1
    assert dev.read_reg(Reg.TEMP_FILTERED) == encode_temp(1024)

    # Clear statistics but keep configuration
    ctrl_now = dev.read_reg(Reg.CTRL)
    dev.write_reg(Reg.CTRL, ctrl_now | rm.CTRL_CLEAR_STATS)
    assert dev.read_reg(Reg.SAMPLE_CNT) == 0
    assert dev.read_reg(Reg.TEMP_MIN) == 0
    assert dev.read_reg(Reg.TEMP_MAX) == 0
    assert dev.read_reg(Reg.TEMP_FILTERED) == encode_temp(1024)

    # Soft reset restores register defaults and internal state
    dev.write_reg(Reg.CTRL, rm.CTRL_SOFT_RESET)
    assert dev.read_reg(Reg.SCRATCH) == 0
    assert dev.read_reg(Reg.CTRL) == rm.DEFAULT_CTRL
    assert dev.read_reg(Reg.STATUS) == 0
    assert dev.read_reg(Reg.SAMPLE_CNT) == 0
    assert dev.read_reg(Reg.TEMP_FILTERED) == 0
    # Sample is ignored while disabled
    assert not dev.sample()


# ---------------------------------------------------------------------------
# I2C bus, sensor and master
# ---------------------------------------------------------------------------
def test_tmp102_encoding_and_bus_read():
    bus = I2CBus()
    sensor = TMP102Sensor(0x48)
    bus.attach(sensor)

    sensor.set_temperature_c(25.0)
    assert sensor.temperature_q8_8() == 25 * 256
    sensor.set_temperature_c(-10.5)
    assert sensor.temperature_q8_8() == c_to_q8_8(-10.5)
    sensor.set_temperature_c(0.0625)
    assert sensor.temperature_q8_8() == 16

    master = I2CMaster(bus)
    sensor.set_temperature_c(4.1875)
    q = master.read_temperature_q8_8(0x48, retry_count=0, time_ms=10)
    assert q == c_to_q8_8(4.1875)
    assert len(bus.transactions) == 2
    w_tx, r_tx = bus.transactions
    assert w_tx.op == "W" and w_tx.addr == 0x48 and w_tx.data == b"\x00"
    assert r_tx.op == "R" and r_tx.addr == 0x48 and len(r_tx.data) == 2
    assert w_tx.time_ms == 10 and r_tx.time_ms == 10
    assert all(tx.ack for tx in bus.transactions)


def test_i2c_retry_and_fault_errors():
    bus = I2CBus()
    sensor = TMP102Sensor(0x48)
    bus.attach(sensor)
    master = I2CMaster(bus)

    bus.inject_nack(0x48, count=2)
    q = master.read_temperature_q8_8(0x48, retry_count=2)
    assert q == sensor.temperature_q8_8()
    # attempts 1,2 NACK (2 transactions each: only pointer write fails) plus success
    errors = [tx for tx in bus.transactions if not tx.ack]
    assert len(errors) == 2
    assert all(tx.error == "nack" for tx in errors)

    bus.clear_log()
    bus.inject_timeout(0x48, count=1)
    with pytest.raises(I2CTimeoutError):
        master.read_temperature_q8_8(0x48, retry_count=0)
    assert bus.transactions[-1].error == "timeout"

    bus.clear_log()
    with pytest.raises(I2CNackError):
        master.read_temperature_q8_8(0x49, retry_count=0)


# ---------------------------------------------------------------------------
# Calibration and filter pipeline
# ---------------------------------------------------------------------------
def test_calibration_offset_and_gain():
    dev = make_dev()
    configure(
        dev,
        extra_ctrl=rm.CTRL_CAL_EN,
        cal_offset=2.0,
        cal_gain=1.5,
    )
    set_temp(dev, 10.0)
    assert dev.sample()
    # raw = 2560; ((2560 - 512) * 384) >> 8 = 3072 = 12.0 degC
    assert decode_temp(dev.read_reg(Reg.TEMP_RAW)) == 2560
    assert decode_temp(dev.read_reg(Reg.TEMP_CAL)) == 3072
    assert decode_temp(dev.read_reg(Reg.TEMP_FILTERED)) == 3072
    assert decode_temp(dev.read_reg(Reg.TEMP_EMA)) == 3072
    assert decode_temp(dev.read_reg(Reg.TEMP_WMA)) == 3072
    assert dev.get_status_fields()["filter_init"]


def test_filter_bypass_pipeline():
    dev = make_dev()
    configure(dev)  # only ENABLE: calibration and filters bypassed
    set_temp(dev, -5.0)
    assert dev.sample()
    q = c_to_q8_8(-5.0)
    assert decode_temp(dev.read_reg(Reg.TEMP_FILTERED)) == q
    assert decode_temp(dev.read_reg(Reg.TEMP_EMA)) == q
    assert decode_temp(dev.read_reg(Reg.TEMP_WMA)) == q


def test_median3_rejects_single_spike():
    dev = make_dev()
    configure(dev, extra_ctrl=rm.CTRL_FILTER_EN | rm.CTRL_MEDIAN_EN)
    for temp in (4.0, 4.0, 20.0, 4.0):
        set_temp(dev, temp)
        assert dev.sample()
        assert decode_temp(dev.read_reg(Reg.TEMP_FILTERED)) == c_to_q8_8(4.0)


def test_median5_rejects_two_sample_spike():
    dev = make_dev()
    filter_cfg = rm.DEFAULT_FILTER_CFG | rm.FILTER_MEDIAN5_BIT
    configure(
        dev,
        extra_ctrl=rm.CTRL_FILTER_EN | rm.CTRL_MEDIAN_EN,
        filter_cfg=filter_cfg,
    )
    outputs = []
    for temp in (4.0, 4.0, 20.0, 20.0, 4.0):
        set_temp(dev, temp)
        assert dev.sample()
        outputs.append(decode_temp(dev.read_reg(Reg.TEMP_FILTERED)))
    # Sequence after priming: 4,4,4,4,4: two consecutive 20C spikes removed.
    assert outputs == [c_to_q8_8(4.0)] * 5


def test_slew_limiter_clamps_delta():
    dev = make_dev()
    # median/ema/wma off, slew limit = 16 -> 1.0 degC per sample
    filter_cfg = rm.DEFAULT_FILTER_CFG & ~(0xFF << rm.FILTER_SLEW_LIMIT_LSB)
    filter_cfg |= 16 << rm.FILTER_SLEW_LIMIT_LSB
    configure(
        dev,
        extra_ctrl=rm.CTRL_FILTER_EN | rm.CTRL_SLEW_EN,
        filter_cfg=filter_cfg,
    )
    set_temp(dev, 4.0)
    assert dev.sample()
    assert decode_temp(dev.read_reg(Reg.TEMP_FILTERED)) == c_to_q8_8(4.0)

    set_temp(dev, 8.0)
    assert dev.sample()
    assert decode_temp(dev.read_reg(Reg.TEMP_FILTERED)) == c_to_q8_8(5.0)

    set_temp(dev, 8.0)
    assert dev.sample()
    assert decode_temp(dev.read_reg(Reg.TEMP_FILTERED)) == c_to_q8_8(6.0)


def test_ema_iir_exact_behaviour():
    dev = make_dev()
    # EMA shift = 1 (alpha = 1/2), other filters off
    filter_cfg = rm.DEFAULT_FILTER_CFG & ~rm.FILTER_EMA_SHIFT_MASK
    filter_cfg |= 1 << rm.FILTER_EMA_SHIFT_LSB
    configure(
        dev,
        extra_ctrl=rm.CTRL_FILTER_EN | rm.CTRL_EMA_EN,
        filter_cfg=filter_cfg,
    )
    set_temp(dev, 4.0)
    assert dev.sample()
    assert decode_temp(dev.read_reg(Reg.TEMP_EMA)) == 1024

    set_temp(dev, 8.0)
    assert dev.sample()
    # 1024 + ((2048 - 1024) >> 1) = 1536
    assert decode_temp(dev.read_reg(Reg.TEMP_EMA)) == 1536
    assert decode_temp(dev.read_reg(Reg.TEMP_FILTERED)) == 1536

    assert dev.sample()
    # 1536 + ((2048 - 1536) >> 1) = 1792
    assert decode_temp(dev.read_reg(Reg.TEMP_EMA)) == 1792


def test_wma_programmable_weights_exact():
    dev = make_dev()
    configure(dev, extra_ctrl=rm.CTRL_FILTER_EN | rm.CTRL_WMA_EN)
    # Default weights W0=4 (newest), W1=3, W2=2, W3=1, sum=10
    set_temp(dev, 4.0)
    assert dev.sample()
    assert decode_temp(dev.read_reg(Reg.TEMP_WMA)) == 1024

    set_temp(dev, 8.0)
    assert dev.sample()
    # (4*2048 + 3*1024 + 2*1024 + 1*1024) / 10 = 14336 / 10 = 1433
    assert decode_temp(dev.read_reg(Reg.TEMP_WMA)) == 1433
    assert decode_temp(dev.read_reg(Reg.TEMP_FILTERED)) == 1433

    set_temp(dev, 2.0)
    assert dev.sample()
    # (4*512 + 3*2048 + 2*1024 + 1*1024) / 10 = 11264 / 10 = 1126
    assert decode_temp(dev.read_reg(Reg.TEMP_WMA)) == 1126

    # Programmable weights: 1,1,1,1 -> simple moving average, sum=4
    filter_cfg = rm.DEFAULT_FILTER_CFG
    filter_cfg &= ~(
        rm.FILTER_WEIGHT_MASK << rm.FILTER_W0_LSB
        | rm.FILTER_WEIGHT_MASK << rm.FILTER_W1_LSB
        | rm.FILTER_WEIGHT_MASK << rm.FILTER_W2_LSB
        | rm.FILTER_WEIGHT_MASK << rm.FILTER_W3_LSB
    )
    for shift in (
        rm.FILTER_W0_LSB,
        rm.FILTER_W1_LSB,
        rm.FILTER_W2_LSB,
        rm.FILTER_W3_LSB,
    ):
        filter_cfg |= 1 << shift
    dev.write_reg(Reg.CTRL, rm.CTRL_SOFT_RESET)
    configure(
        dev,
        extra_ctrl=rm.CTRL_FILTER_EN | rm.CTRL_WMA_EN,
        filter_cfg=filter_cfg,
    )
    set_temp(dev, 4.0)
    assert dev.sample()
    set_temp(dev, 8.0)
    assert dev.sample()
    # (2048 + 3*1024) / 4 = 5120 / 4 = 1280
    assert decode_temp(dev.read_reg(Reg.TEMP_WMA)) == 1280


def test_full_filter_pipeline_ordering():
    dev = make_dev()
    configure(
        dev,
        extra_ctrl=(
            rm.CTRL_CAL_EN
            | rm.CTRL_FILTER_EN
            | rm.CTRL_MEDIAN_EN
            | rm.CTRL_SLEW_EN
            | rm.CTRL_EMA_EN
            | rm.CTRL_WMA_EN
        ),
        cal_offset=1.0,
        cal_gain=1.0,
        filter_cfg=(
            (2 << rm.FILTER_EMA_SHIFT_LSB)
            | (4 << rm.FILTER_W0_LSB)
            | (3 << rm.FILTER_W1_LSB)
            | (2 << rm.FILTER_W2_LSB)
            | (1 << rm.FILTER_W3_LSB)
            | (16 << rm.FILTER_SLEW_LIMIT_LSB)
        ),
    )
    set_temp(dev, 4.0)  # cal -> 3.0 (768)
    assert dev.sample()
    assert decode_temp(dev.read_reg(Reg.TEMP_RAW)) == 1024
    assert decode_temp(dev.read_reg(Reg.TEMP_CAL)) == 768
    assert decode_temp(dev.read_reg(Reg.TEMP_FILTERED)) == 768
    assert decode_temp(dev.read_reg(Reg.TEMP_EMA)) == 768
    assert decode_temp(dev.read_reg(Reg.TEMP_WMA)) == 768

    # Single 12C spike: cal = 11C, median3 removes it before slew/EMA/WMA.
    set_temp(dev, 12.0)
    assert dev.sample()
    assert decode_temp(dev.read_reg(Reg.TEMP_CAL)) == 11 * 256
    assert decode_temp(dev.read_reg(Reg.TEMP_FILTERED)) == 768


# ---------------------------------------------------------------------------
# Alarms, hysteresis, debounce, latches, excursion counters
# ---------------------------------------------------------------------------
def test_alarm_hysteresis_debounce_and_latch():
    dev = make_dev()
    # Filter bypassed (so filtered == raw). Alarm enabled.
    # debounce = 2 samples, hysteresis = 16/16 = 1.0 degC
    configure(
        dev,
        extra_ctrl=rm.CTRL_ALARM_EN,
        alarm_cfg=(16 << rm.ALARM_HYST_LSB) | (2 << rm.ALARM_DEBOUNCE_LSB),
        sample_period=500,
    )
    assert decode_temp(dev.read_reg(Reg.ALARM_HIGH_WARN)) == c_to_q8_8(8.0)
    assert decode_temp(dev.read_reg(Reg.ALARM_HIGH_CRIT)) == c_to_q8_8(10.0)

    # Below threshold: no alarm
    set_temp(dev, 7.9375)
    assert dev.sample()
    assert not dev.get_status_fields()["alarm_high_warn"]

    # First sample at threshold: debounce counter = 1 of 2
    set_temp(dev, 8.0)
    assert dev.sample()
    assert not dev.get_status_fields()["alarm_high_warn"]

    # Second sample: alarm asserts and latch sets
    assert dev.sample()
    st = dev.get_status_fields()
    assert st["alarm_high_warn"] and st["latch_high_warn"] and st["any_alarm"]
    assert dev.read_reg(Reg.EXCURSION_CNT) == 1
    assert dev.read_reg(Reg.EXCURSION_TIME_MS) == 500

    # 7.5C is within hysteresis band (release only <= 7.0C) -> stays active
    set_temp(dev, 7.5)
    assert dev.sample()
    assert dev.get_status_fields()["alarm_high_warn"]
    assert dev.read_reg(Reg.EXCURSION_CNT) == 2

    # 6.875C is below release threshold, but needs 2 consecutive samples
    set_temp(dev, 6.875)
    assert dev.sample()
    assert dev.get_status_fields()["alarm_high_warn"]
    assert dev.read_reg(Reg.EXCURSION_CNT) == 3

    assert dev.sample()
    st = dev.get_status_fields()
    assert not st["alarm_high_warn"]
    assert not st["any_alarm"]
    assert st["latch_high_warn"]  # latch remains until W1C
    assert dev.read_reg(Reg.EXCURSION_CNT) == 3
    assert dev.read_reg(Reg.EXCURSION_TIME_MS) == 1500

    # W1C clears only the requested latch bit
    dev.write_reg(Reg.STATUS, rm.STATUS_LATCH_HIGH_WARN)
    assert not dev.get_status_fields()["latch_high_warn"]

    # Critical high alarm at 10C after debounce
    set_temp(dev, 10.0)
    assert dev.sample()
    assert not dev.get_status_fields()["alarm_high_crit"]
    assert dev.sample()
    st = dev.get_status_fields()
    assert st["alarm_high_crit"] and st["latch_high_crit"]


def test_low_alarm_channels_and_debounce_zero():
    dev = make_dev()
    configure(
        dev,
        extra_ctrl=rm.CTRL_ALARM_EN,
        alarm_cfg=(8 << rm.ALARM_HYST_LSB) | (0 << rm.ALARM_DEBOUNCE_LSB),
    )
    # debounce 0 behaves as 1: low warning at 2.0C triggers immediately
    set_temp(dev, 2.0)
    assert dev.sample()
    st = dev.get_status_fields()
    assert st["alarm_low_warn"] and not st["alarm_low_crit"]
    # release at 2.0 + 0.5 = 2.5C
    set_temp(dev, 2.4375)
    assert dev.sample()
    assert dev.get_status_fields()["alarm_low_warn"]
    set_temp(dev, 2.5)
    assert dev.sample()
    assert not dev.get_status_fields()["alarm_low_warn"]

    set_temp(dev, 0.0)
    assert dev.sample()
    assert dev.get_status_fields()["alarm_low_crit"]


def test_alarm_disable_clears_active_but_keeps_latch():
    dev = make_dev()
    configure(
        dev,
        extra_ctrl=rm.CTRL_ALARM_EN,
        alarm_cfg=1 << rm.ALARM_DEBOUNCE_LSB,
    )
    set_temp(dev, 9.0)
    assert dev.sample()
    assert dev.get_status_fields()["alarm_high_warn"]

    # Disable alarm engine; active clears, latch remains
    dev.write_reg(Reg.CTRL, rm.CTRL_ENABLE)
    assert dev.sample()
    st = dev.get_status_fields()
    assert not st["alarm_high_warn"]
    assert st["latch_high_warn"]
    assert dev.read_reg(Reg.EXCURSION_CNT) == 1


# ---------------------------------------------------------------------------
# Min/max, counters and FIFO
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
    assert dev.read_reg(Reg.ERROR_CNT) == 0


def test_fifo_push_pop_full_and_overflow():
    dev = make_dev()
    configure(dev, extra_ctrl=rm.CTRL_FIFO_EN, sample_period=1000)
    for i in range(20):
        set_temp(dev, 4.0 + 0.5 * (i % 4))
        assert dev.sample()

    st = dev.get_status_fields()
    assert st["fifo_full"] and st["fifo_overflow"]
    fifo_status = dev.read_reg(Reg.FIFO_STATUS)
    assert (fifo_status & rm.FIFO_STATUS_LEVEL_MASK) == 16
    assert fifo_status & rm.FIFO_STATUS_FULL
    assert not fifo_status & rm.FIFO_STATUS_EMPTY

    entries = []
    for _ in range(16):
        temp_q, flags, seq = decode_fifo_entry(dev.read_reg(Reg.FIFO_DATA))
        entries.append((seq, temp_q, flags))
    assert [e[0] for e in entries] == list(range(1, 17))
    for seq, temp_q, flags in entries:
        assert temp_q == c_to_q8_8(4.0 + 0.5 * ((seq - 1) % 4))
        assert flags == 0
    assert dev.read_reg(Reg.FIFO_DATA) == 0  # empty pop returns 0
    assert dev.read_reg(Reg.FIFO_STATUS) & rm.FIFO_STATUS_EMPTY

    # Clear FIFO and overflow flag
    dev.write_reg(Reg.FIFO_CTRL, rm.FIFO_CTRL_CLEAR)
    assert not dev.get_status_fields()["fifo_overflow"]
    assert dev.read_reg(Reg.FIFO_STATUS) & rm.FIFO_STATUS_EMPTY


def test_fifo_alarm_only_and_flags():
    dev = make_dev()
    configure(
        dev,
        extra_ctrl=rm.CTRL_FIFO_EN | rm.CTRL_ALARM_EN,
        alarm_cfg=1 << rm.ALARM_DEBOUNCE_LSB,
    )
    dev.write_reg(Reg.FIFO_CTRL, rm.FIFO_CTRL_ALARM_ONLY)
    set_temp(dev, 4.0)
    assert dev.sample()  # no alarm -> not logged
    assert dev.read_reg(Reg.FIFO_STATUS) & rm.FIFO_STATUS_EMPTY

    set_temp(dev, 9.0)
    assert dev.sample()
    level = dev.read_reg(Reg.FIFO_STATUS) & rm.FIFO_STATUS_LEVEL_MASK
    assert level == 1
    temp_q, flags, seq = decode_fifo_entry(dev.read_reg(Reg.FIFO_DATA))
    assert temp_q == c_to_q8_8(9.0)
    assert flags == 0b0010  # bit1 = high_warn
    assert seq == 2  # SAMPLE_CNT sequence includes non-logged samples


# ---------------------------------------------------------------------------
# Sensor sanity, fault injection, continuous timing
# ---------------------------------------------------------------------------
def test_sensor_faults_range_stuck_and_status_w1c():
    dev = make_dev()
    configure(
        dev,
        extra_ctrl=rm.CTRL_STUCK_DET_EN,
        sensor_cfg=3,                # 3 identical samples -> stuck fault
        i2c_cfg=0x48 | (1 << rm.I2C_RETRY_LSB),
        sample_period=1000,
    )
    set_temp(dev, 4.0)
    assert dev.sample()
    assert dev.sample()  # 2nd identical sample still OK
    st = dev.get_status_fields()
    assert st["sample_valid"] and not st["stuck_err"]

    assert not dev.sample()  # 3rd identical -> stuck
    st = dev.get_status_fields()
    assert st["stuck_err"] and not st["sample_valid"]
    assert dev.read_reg(Reg.ERROR_CNT) == 1
    assert dev.read_reg(Reg.SAMPLE_CNT) == 2

    # Change temperature clears stuck counter, next sample valid
    set_temp(dev, 5.0)
    assert dev.sample()
    assert dev.get_status_fields()["sample_valid"]
    assert dev.read_reg(Reg.SAMPLE_CNT) == 3

    # W1C clears sticky stuck error
    dev.write_reg(Reg.STATUS, rm.STATUS_STUCK_ERR)
    assert not dev.get_status_fields()["stuck_err"]

    # Range error: -110C is below -100C valid window
    set_temp(dev, -110.0)
    assert not dev.sample()
    st = dev.get_status_fields()
    assert st["range_err"] and not st["sample_valid"]
    assert dev.read_reg(Reg.ERROR_CNT) == 2
    dev.write_reg(Reg.STATUS, rm.STATUS_RANGE_ERR)
    assert not dev.get_status_fields()["range_err"]

    # NACK error after retries exhausted
    dev.bus.inject_nack(0x48, count=5)
    assert not dev.sample()
    st = dev.get_status_fields()
    assert st["nack_err"] and not st["sample_valid"]
    assert dev.read_reg(Reg.ERROR_CNT) == 3
    dev.write_reg(Reg.STATUS, rm.STATUS_NACK_ERR)

    # Timeout error
    dev.bus.inject_timeout(0x48, count=5)
    assert not dev.sample()
    assert dev.get_status_fields()["timeout_err"]
    assert dev.read_reg(Reg.ERROR_CNT) == 4
    dev.write_reg(Reg.STATUS, rm.STATUS_TIMEOUT_ERR)

    # Ensure filtered output was held (last valid 5.0C)
    assert decode_temp(dev.read_reg(Reg.TEMP_FILTERED)) == c_to_q8_8(5.0)


def test_continuous_mode_scheduling():
    dev = make_dev()
    configure(
        dev,
        extra_ctrl=rm.CTRL_CONT_MODE,
        sample_period=1000,
    )
    set_temp(dev, 4.0)
    assert dev.advance_ms(3500) == 3
    assert dev.time_ms == 3500
    assert dev.read_reg(Reg.SAMPLE_CNT) == 3
    assert len(dev.bus.transactions) == 6
    # First sample occurs at t=1000ms
    assert dev.bus.transactions[0].time_ms == 1000
    assert dev.bus.transactions[4].time_ms == 3000

    assert dev.advance_ms(500) == 1
    assert dev.time_ms == 4000
    assert dev.read_reg(Reg.SAMPLE_CNT) == 4
    assert dev.bus.transactions[6].time_ms == 4000

    # No sampling when disabled
    dev.write_reg(Reg.CTRL, 0)
    assert dev.advance_ms(5000) == 0
    assert dev.read_reg(Reg.SAMPLE_CNT) == 4


def test_sample_start_w1p_bit():
    dev = make_dev()
    configure(dev)
    set_temp(dev, 4.0)
    ctrl_now = dev.read_reg(Reg.CTRL)
    dev.write_reg(Reg.CTRL, ctrl_now | rm.CTRL_SAMPLE_START)
    # W1P bit is not stored, sample happened
    assert (dev.read_reg(Reg.CTRL) & rm.CTRL_SAMPLE_START) == 0
    assert dev.read_reg(Reg.SAMPLE_CNT) == 1


# ---------------------------------------------------------------------------
# Host cold-chain analytics
# ---------------------------------------------------------------------------
def test_mkt_and_metrics():
    mkt_const = mean_kinetic_temperature([4.0] * 100)
    assert mkt_const == pytest.approx(4.0, abs=1e-9)
    assert mean_kinetic_temperature([]) is None

    samples = [4.0, 4.0, 9.0, 10.5, 4.0]
    mkt = mean_kinetic_temperature(samples)
    # Arrhenius weighting puts MKT between the arithmetic mean and max
    average = sum(samples) / len(samples)
    assert average < mkt < max(samples)

    manual = -83144.0 / (
        8.3144
        * math.log(
            sum(math.exp(-83144.0 / (8.3144 * (t + 273.15))) for t in samples)
            / len(samples)
        )
    ) - 273.15
    assert mkt == pytest.approx(manual, abs=1e-12)

    metrics = compute_metrics(samples, sample_period_ms=1000)
    assert metrics["samples"] == 5
    assert metrics["min_c"] == 4.0
    assert metrics["max_c"] == 10.5
    assert metrics["time_in_range_ms"] == 3000
    assert metrics["time_above_warn_ms"] == 2000
    assert metrics["time_critical_ms"] == 1000
    assert metrics["excursion_pct"] == pytest.approx(40.0)
    assert metrics["mkt_c"] == pytest.approx(mkt)


if __name__ == "__main__":
    raise SystemExit(pytest.main([__file__, "-v"]))
