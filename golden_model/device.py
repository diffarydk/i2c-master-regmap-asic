"""Bit-exact golden model of the slim Cold-Chain I2C Master device.

Pipeline implemented for each valid sensor sample:

    sensor (TMP102, 12-bit, 0.0625 degC)
        -> raw Q8.8
        -> EMA / IIR low-pass (shift-only, alpha = 1/2^EMA_SHIFT, with
           EMA_SHIFT guard bits in the accumulator to avoid the floor bias)
        -> alarm engine (low_warn / high_warn, hysteresis, debounce, latches,
           host-configurable thresholds)
        -> min/max tracking and sample/error counters

Removed relative to the full model (reads return 0, writes ignored):
calibration offset/gain, median-3/5, slew limiter, WMA, FIFO, low_crit /
high_crit channels, EXCURSION_TIME_MS, stuck detection and the unused
CTRL/STATUS bits.

All arithmetic is integer fixed-point (signed Q8.8) and matches fixed.py.
"""

from __future__ import annotations

from typing import Dict, Optional

from . import regmap as rm
from .fixed import (
    Q4_4_SCALE,
    asr,
    decode_temp,
    encode_temp,
    s32,
    sat_s,
    sat_s16,
    sat_u32,
    u32,
)
from .i2c import (
    I2CBus,
    I2CMaster,
    I2CNackError,
    I2CTimeoutError,
    TMP102Sensor,
)

# Alarm threshold registers (signed Q8.8) per channel.
_ALARM_THRESHOLD_REG = {
    "low_warn": rm.Reg.ALARM_LOW_WARN,
    "high_warn": rm.Reg.ALARM_HIGH_WARN,
}

# Signed Q8.8 configuration registers: writes saturate to 16 bits and are
# stored sign-extended (same convention as the full model).
_SIGNED_TEMP_CONFIG_REGS = {
    int(rm.Reg.ALARM_LOW_WARN),
    int(rm.Reg.ALARM_HIGH_WARN),
}

# EMA accumulator width: 16 magnitude bits plus EMA_SHIFT guard bits.
EMA_ACC_BITS = 16 + rm.EMA_SHIFT

# Read-only registers (writes are ignored).
_READ_ONLY = {
    int(rm.Reg.ID),
    int(rm.Reg.TEMP_RAW),
    int(rm.Reg.TEMP_FILTERED),
    int(rm.Reg.TEMP_MIN),
    int(rm.Reg.TEMP_MAX),
    int(rm.Reg.SAMPLE_CNT),
    int(rm.Reg.ERROR_CNT),
}


class ColdChainMonitor:
    """Register-mapped cold-chain monitor with I2C master and EMA filter."""

    def __init__(
        self,
        bus: Optional[I2CBus] = None,
        sensor: Optional[TMP102Sensor] = None,
    ) -> None:
        self.bus = bus if bus is not None else I2CBus()
        self.sensor = sensor
        if sensor is not None:
            self.bus.attach(sensor)
        self.master = I2CMaster(self.bus)
        self.regs = rm.RegisterFile()
        self.reset()

    # ------------------------------------------------------------------ reset
    def reset(self) -> None:
        """Reset register file and all internal state (CTRL.SOFT_RESET)."""
        self.regs.reset()
        self.time_ms = 0
        self._time_accum_ms = 0

        # Filter state
        self._filter_primed = False
        self._ema_acc = 0

        # Statistics
        self._min_q = 0
        self._max_q = 0
        self._have_stats = False

        # Error flags
        self.err_nack = False
        self.err_timeout = False
        self.err_range = False
        self.sample_valid = False

        # Alarm engine
        self.alarm_active: Dict[str, bool] = {ch: False for ch in rm.ALARM_CHANNELS}
        self.alarm_latch: Dict[str, bool] = {ch: False for ch in rm.ALARM_CHANNELS}
        self.alarm_counter: Dict[str, int] = {ch: 0 for ch in rm.ALARM_CHANNELS}

        self._refresh_status()

    # ------------------------------------------------------------ register I/O
    def read_reg(self, addr: int) -> int:
        addr = rm.require_aligned(addr)
        return self.regs.read(addr)

    def write_reg(self, addr: int, value: int) -> None:
        addr = rm.require_aligned(addr)
        value = u32(value)

        if addr == int(rm.Reg.STATUS):
            self._handle_status_w1c(value)
            return

        if addr in _READ_ONLY:
            return  # read-only

        if addr == int(rm.Reg.CTRL):
            if value & rm.CTRL_SOFT_RESET:
                self.reset()
                return
            old_ctrl = self.regs.read(addr)
            new_ctrl = value & rm.CTRL_RW_MASK
            self.regs.write(addr, new_ctrl)
            if not (old_ctrl & rm.CTRL_CONT_MODE) and (new_ctrl & rm.CTRL_CONT_MODE):
                self._time_accum_ms = 0
            if value & rm.CTRL_CLEAR_STATS:
                self._clear_stats()
            if value & rm.CTRL_SAMPLE_START:
                self.sample()
            return

        if addr in _SIGNED_TEMP_CONFIG_REGS:
            # Signed Q8.8 threshold: saturate to 16 bits, store sign-extended.
            q = sat_s16(s32(value))
            self.regs.write_raw(addr, encode_temp(q))
            return

        self.regs.write(addr, value)

    # ----------------------------------------------------------- host byte I2C
    def host_write_reg_bytes(self, addr: int, value: int) -> None:
        """Write a 32-bit register as 4 little-endian bytes (host helper)."""
        addr = rm.require_aligned(addr)
        self.write_reg(addr, value)

    def host_read_reg_bytes(self, addr: int) -> bytes:
        """Read a 32-bit register as 4 little-endian bytes (host helper)."""
        value = self.read_reg(rm.require_aligned(addr))
        return value.to_bytes(4, "little")

    # --------------------------------------------------------------- status
    def _refresh_status(self) -> None:
        st = 0
        if self.sample_valid:
            st |= rm.STATUS_SAMPLE_VALID
        if self._filter_primed:
            st |= rm.STATUS_FILTER_INIT
        if self.err_nack:
            st |= rm.STATUS_NACK_ERR
        if self.err_timeout:
            st |= rm.STATUS_TIMEOUT_ERR
        if self.err_range:
            st |= rm.STATUS_RANGE_ERR
        for ch in rm.ALARM_CHANNELS:
            if self.alarm_active[ch]:
                st |= rm.ALARM_ACTIVE_BIT[ch]
            if self.alarm_latch[ch]:
                st |= rm.ALARM_LATCH_BIT[ch]
        if any(self.alarm_active.values()):
            st |= rm.STATUS_ANY_ALARM
        self.regs.write_raw(int(rm.Reg.STATUS), u32(st))

    def _handle_status_w1c(self, value: int) -> None:
        w1c = value & rm.STATUS_W1C_MASK
        if w1c & rm.STATUS_NACK_ERR:
            self.err_nack = False
        if w1c & rm.STATUS_TIMEOUT_ERR:
            self.err_timeout = False
        if w1c & rm.STATUS_RANGE_ERR:
            self.err_range = False
        for ch in rm.ALARM_CHANNELS:
            if w1c & rm.ALARM_LATCH_BIT[ch]:
                self.alarm_latch[ch] = False
        self._refresh_status()

    def _clear_stats(self) -> None:
        self.regs.write_raw(int(rm.Reg.TEMP_MIN), 0)
        self.regs.write_raw(int(rm.Reg.TEMP_MAX), 0)
        self._min_q = 0
        self._max_q = 0
        self._have_stats = False
        for reg in (rm.Reg.SAMPLE_CNT, rm.Reg.ERROR_CNT):
            self.regs.write_raw(int(reg), 0)
        self._refresh_status()

    def _inc_counter(self, reg: rm.Reg, increment: int = 1) -> int:
        current = self.regs.read(int(reg))
        new_value = sat_u32(current + increment)
        self.regs.write_raw(int(reg), new_value)
        return new_value

    # -------------------------------------------------------------- sampling
    def sample(self) -> bool:
        """Perform one sensor read and run the processing pipeline."""
        ctrl = self.regs.read(int(rm.Reg.CTRL))
        if not (ctrl & rm.CTRL_ENABLE):
            return False

        i2c_cfg = self.regs.read(int(rm.Reg.I2C_CFG))
        sensor_addr = (i2c_cfg >> rm.I2C_ADDR_LSB) & rm.I2C_ADDR_MASK
        retry_count = (i2c_cfg >> rm.I2C_RETRY_LSB) & rm.I2C_RETRY_MASK

        try:
            raw_q = self.master.read_temperature_q8_8(
                sensor_addr, retry_count=retry_count, time_ms=self.time_ms
            )
        except I2CNackError:
            self.err_nack = True
            self._fail_sample()
            return False
        except I2CTimeoutError:
            self.err_timeout = True
            self._fail_sample()
            return False

        self.regs.write_raw(int(rm.Reg.TEMP_RAW), encode_temp(raw_q))

        # Sanity range check
        if raw_q < rm.SENSOR_VALID_MIN_Q or raw_q > rm.SENSOR_VALID_MAX_Q:
            self.err_range = True
            self._fail_sample()
            return False

        # Valid sample: increment sample counter
        self.sample_valid = True
        self._inc_counter(rm.Reg.SAMPLE_CNT)

        filtered_q = self._run_filter(raw_q, ctrl)
        self.regs.write_raw(int(rm.Reg.TEMP_FILTERED), encode_temp(filtered_q))

        # Min / max tracking
        if not self._have_stats:
            self._min_q = filtered_q
            self._max_q = filtered_q
            self._have_stats = True
        else:
            if filtered_q < self._min_q:
                self._min_q = filtered_q
            if filtered_q > self._max_q:
                self._max_q = filtered_q
        self.regs.write_raw(int(rm.Reg.TEMP_MIN), encode_temp(self._min_q))
        self.regs.write_raw(int(rm.Reg.TEMP_MAX), encode_temp(self._max_q))

        # Alarm engine
        if ctrl & rm.CTRL_ALARM_EN:
            self._update_alarms(filtered_q)
        else:
            self._clear_alarm_activity()

        self._refresh_status()
        return True

    def _fail_sample(self) -> None:
        self.sample_valid = False
        self._inc_counter(rm.Reg.ERROR_CNT)
        self._refresh_status()

    def _prime_filter(self, value_q: int) -> None:
        self._ema_acc = sat_s(value_q << rm.EMA_SHIFT, EMA_ACC_BITS)
        self._filter_primed = True

    def _run_filter(self, raw_q: int, ctrl: int) -> int:
        x = raw_q
        if not (ctrl & rm.CTRL_FILTER_EN):
            self._prime_filter(x)
            return x
        if not self._filter_primed:
            self._prime_filter(x)
            return x
        if ctrl & rm.CTRL_EMA_EN:
            # Guard-bit accumulator: ``acc`` tracks ``state * 2^EMA_SHIFT`` so
            # the fractional part is not lost by the arithmetic shift (which
            # floors toward -infinity).  acc = sat(acc + x - (acc >> SHIFT)).
            self._ema_acc = sat_s(
                self._ema_acc + x - asr(self._ema_acc, rm.EMA_SHIFT),
                EMA_ACC_BITS,
            )
        else:
            self._ema_acc = sat_s(x << rm.EMA_SHIFT, EMA_ACC_BITS)
        return asr(self._ema_acc, rm.EMA_SHIFT)

    def _clear_alarm_activity(self) -> None:
        for ch in rm.ALARM_CHANNELS:
            self.alarm_active[ch] = False
            self.alarm_counter[ch] = 0

    def _update_alarms(self, temp_q: int) -> bool:
        cfg = self.regs.read(int(rm.Reg.ALARM_CFG))
        hyst_16 = (cfg >> rm.ALARM_HYST_LSB) & rm.ALARM_HYST_MASK
        hyst_q = hyst_16 * Q4_4_SCALE
        debounce = (cfg >> rm.ALARM_DEBOUNCE_LSB) & rm.ALARM_DEBOUNCE_MASK
        if debounce == 0:
            debounce = 1

        for ch in rm.ALARM_CHANNELS:
            thr_q = decode_temp(self.regs.read(int(_ALARM_THRESHOLD_REG[ch])))
            is_high = ch.startswith("high")
            active = self.alarm_active[ch]

            if not active:
                entry = (temp_q >= thr_q) if is_high else (temp_q <= thr_q)
                if entry:
                    self.alarm_counter[ch] += 1
                    if self.alarm_counter[ch] >= debounce:
                        self.alarm_active[ch] = True
                        self.alarm_latch[ch] = True
                        self.alarm_counter[ch] = 0
                else:
                    self.alarm_counter[ch] = 0
            else:
                release = (temp_q <= thr_q - hyst_q) if is_high else (
                    temp_q >= thr_q + hyst_q
                )
                if release:
                    self.alarm_counter[ch] += 1
                    if self.alarm_counter[ch] >= debounce:
                        self.alarm_active[ch] = False
                        self.alarm_counter[ch] = 0
                else:
                    self.alarm_counter[ch] = 0

        return any(self.alarm_active.values())

    # ------------------------------------------------------------- time / run
    def advance_ms(self, dt_ms: int) -> int:
        """Advance simulated time; in continuous mode trigger scheduled samples.

        Returns the number of samples executed.
        """
        if dt_ms < 0:
            raise ValueError("dt_ms must be non-negative")
        ctrl = self.regs.read(int(rm.Reg.CTRL))
        if not (ctrl & rm.CTRL_ENABLE) or not (ctrl & rm.CTRL_CONT_MODE):
            self.time_ms += dt_ms
            return 0
        executed = 0
        remaining = dt_ms
        while True:
            period = self.regs.read(int(rm.Reg.SAMPLE_PERIOD))
            if period == 0:
                period = 1
            time_to_next = period - self._time_accum_ms
            if remaining < time_to_next:
                self.time_ms += remaining
                self._time_accum_ms += remaining
                break
            self.time_ms += time_to_next
            remaining -= time_to_next
            self._time_accum_ms = 0
            self.sample()
            executed += 1
        return executed

    # ----------------------------------------------------------- convenience
    def get_temperature_c(self, reg: rm.Reg) -> float:
        return decode_temp(self.regs.read(int(reg))) / 256.0

    def get_status_fields(self) -> Dict[str, bool]:
        st = self.regs.read(int(rm.Reg.STATUS))
        fields = {
            "sample_valid": bool(st & rm.STATUS_SAMPLE_VALID),
            "filter_init": bool(st & rm.STATUS_FILTER_INIT),
            "nack_err": bool(st & rm.STATUS_NACK_ERR),
            "timeout_err": bool(st & rm.STATUS_TIMEOUT_ERR),
            "range_err": bool(st & rm.STATUS_RANGE_ERR),
            "any_alarm": bool(st & rm.STATUS_ANY_ALARM),
        }
        for ch in rm.ALARM_CHANNELS:
            fields[f"alarm_{ch}"] = bool(st & rm.ALARM_ACTIVE_BIT[ch])
            fields[f"latch_{ch}"] = bool(st & rm.ALARM_LATCH_BIT[ch])
        return fields

    def register_snapshot(self) -> Dict[str, int]:
        """Return named register values for logging/testing."""
        names = {
            int(rm.Reg.ID): "ID",
            int(rm.Reg.CTRL): "CTRL",
            int(rm.Reg.STATUS): "STATUS",
            int(rm.Reg.SAMPLE_PERIOD): "SAMPLE_PERIOD",
            int(rm.Reg.I2C_CFG): "I2C_CFG",
            int(rm.Reg.TEMP_RAW): "TEMP_RAW",
            int(rm.Reg.TEMP_FILTERED): "TEMP_FILTERED",
            int(rm.Reg.TEMP_MIN): "TEMP_MIN",
            int(rm.Reg.TEMP_MAX): "TEMP_MAX",
            int(rm.Reg.ALARM_LOW_WARN): "ALARM_LOW_WARN",
            int(rm.Reg.ALARM_HIGH_WARN): "ALARM_HIGH_WARN",
            int(rm.Reg.ALARM_CFG): "ALARM_CFG",
            int(rm.Reg.SAMPLE_CNT): "SAMPLE_CNT",
            int(rm.Reg.ERROR_CNT): "ERROR_CNT",
            int(rm.Reg.SCRATCH): "SCRATCH",
        }
        return {name: self.regs.read(addr) for addr, name in names.items()}
