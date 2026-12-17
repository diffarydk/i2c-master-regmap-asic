"""Bit-exact golden model of the Cold-Chain I2C Master register-mapped device.

Pipeline implemented for each valid sensor sample:

    sensor (TMP102, 12-bit, 0.0625 degC)
        -> raw Q8.8
        -> calibration: ((raw - offset) * gain) >> 8
        -> median-of-3 / median-of-5 spike rejection
        -> slew-rate limiter (clamp delta per sample)
        -> EMA / IIR low-pass: state += (x - state) >> shift
        -> 4-tap weighted moving average with programmable weights
        -> alarm engine (warning/critical, hysteresis, debounce, latches)
        -> min/max, excursion counters, 16-entry sample FIFO

All arithmetic is integer fixed-point (signed Q8.8) and matches fixed.py.
"""

from __future__ import annotations

from collections import deque
from typing import Deque, Dict, List, Optional, Tuple

from . import regmap as rm
from .fixed import (
    Q4_4_SCALE,
    asr,
    clamp,
    decode_temp,
    encode_temp,
    s16,
    s32,
    sat_s16,
    sat_u32,
    trunc_div,
    u32,
)
from .i2c import (
    I2CBus,
    I2CMaster,
    I2CNackError,
    I2CTimeoutError,
    TMP102Sensor,
)

_ALARM_THRESHOLD_REG = {
    "low_warn": rm.Reg.ALARM_LOW_WARN,
    "high_warn": rm.Reg.ALARM_HIGH_WARN,
    "low_crit": rm.Reg.ALARM_LOW_CRIT,
    "high_crit": rm.Reg.ALARM_HIGH_CRIT,
}

_SIGNED_TEMP_CONFIG_REGS = {
    int(rm.Reg.CAL_OFFSET),
    int(rm.Reg.ALARM_LOW_WARN),
    int(rm.Reg.ALARM_HIGH_WARN),
    int(rm.Reg.ALARM_LOW_CRIT),
    int(rm.Reg.ALARM_HIGH_CRIT),
}


def decode_fifo_entry(entry: int) -> Tuple[int, int, int]:
    """Decode a FIFO_DATA word into (temp_q8_8_signed, flags, seq12)."""
    entry = u32(entry)
    temp_q = s16(entry & rm.FIFO_ENTRY_TEMP_MASK)
    flags = (entry >> rm.FIFO_ENTRY_FLAGS_SHIFT) & rm.FIFO_ENTRY_FLAGS_MASK
    seq = (entry >> rm.FIFO_ENTRY_SEQ_SHIFT) & rm.FIFO_ENTRY_SEQ_MASK
    return temp_q, flags, seq


class ColdChainMonitor:
    """Register-mapped cold-chain monitor with I2C master and filter pipeline."""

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

        # Filter / calibration state
        self._filter_primed = False
        self._median_hist: Deque[int] = deque(maxlen=5)
        self._slew_prev = 0
        self._ema_state = 0
        self._wma_hist: Deque[int] = deque(maxlen=4)

        # Statistics
        self._min_q = 0
        self._max_q = 0
        self._have_stats = False

        # Sensor sanity / error flags
        self._last_sensor_raw: Optional[int] = None
        self._stuck_count = 0
        self.err_nack = False
        self.err_timeout = False
        self.err_range = False
        self.err_stuck = False
        self.sample_valid = False

        # Alarm engine
        self.alarm_active: Dict[str, bool] = {ch: False for ch in rm.ALARM_CHANNELS}
        self.alarm_latch: Dict[str, bool] = {ch: False for ch in rm.ALARM_CHANNELS}
        self.alarm_counter: Dict[str, int] = {ch: 0 for ch in rm.ALARM_CHANNELS}

        # FIFO
        self.fifo: Deque[int] = deque()
        self.fifo_overflow = False

        self._refresh_status()
        self._refresh_fifo_status()

    # ------------------------------------------------------------ register I/O
    def read_reg(self, addr: int) -> int:
        addr = rm.require_aligned(addr)
        if addr == int(rm.Reg.FIFO_DATA):
            if not self.fifo:
                return 0
            entry = self.fifo.popleft()
            self._refresh_fifo_status()
            self._refresh_status()
            return entry
        return self.regs.read(addr)

    def write_reg(self, addr: int, value: int) -> None:
        addr = rm.require_aligned(addr)
        value = u32(value)

        if addr == int(rm.Reg.STATUS):
            self._handle_status_w1c(value)
            return

        if addr in (
            int(rm.Reg.ID),
            int(rm.Reg.FIFO_DATA),
            int(rm.Reg.TEMP_RAW),
            int(rm.Reg.TEMP_CAL),
            int(rm.Reg.TEMP_FILTERED),
            int(rm.Reg.TEMP_EMA),
            int(rm.Reg.TEMP_WMA),
            int(rm.Reg.TEMP_MIN),
            int(rm.Reg.TEMP_MAX),
            int(rm.Reg.EXCURSION_CNT),
            int(rm.Reg.EXCURSION_TIME_MS),
            int(rm.Reg.SAMPLE_CNT),
            int(rm.Reg.ERROR_CNT),
            int(rm.Reg.FIFO_STATUS),
        ):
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

        if addr == int(rm.Reg.FIFO_CTRL):
            if value & rm.FIFO_CTRL_CLEAR:
                self.fifo.clear()
                self.fifo_overflow = False
            self.regs.write(addr, value & rm.FIFO_CTRL_RW_MASK)
            self._refresh_fifo_status()
            self._refresh_status()
            return

        if addr in _SIGNED_TEMP_CONFIG_REGS:
            q = sat_s16(s32(value))
            self.regs.write_raw(addr, encode_temp(q))
            return

        if addr == int(rm.Reg.CAL_GAIN):
            self.regs.write(addr, value & rm.CAL_GAIN_MASK)
            return

        self.regs.write(addr, value)

    # ----------------------------------------------------------- host byte I2C
    def host_write_reg_bytes(self, addr: int, value: int) -> None:
        """Write a 32-bit register as 4 little-endian bytes (host I2C helper)."""
        addr = rm.require_aligned(addr)
        self.write_reg(addr, value)
        # Keep the byte-level convention explicit; actual storage is 32-bit.

    def host_read_reg_bytes(self, addr: int) -> bytes:
        """Read a 32-bit register as 4 little-endian bytes (host I2C helper)."""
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
        if self.err_stuck:
            st |= rm.STATUS_STUCK_ERR
        if len(self.fifo) >= rm.FIFO_DEPTH:
            st |= rm.STATUS_FIFO_FULL
        if self.fifo_overflow:
            st |= rm.STATUS_FIFO_OVERFLOW
        for ch in rm.ALARM_CHANNELS:
            if self.alarm_active[ch]:
                st |= rm.ALARM_ACTIVE_BIT[ch]
            if self.alarm_latch[ch]:
                st |= rm.ALARM_LATCH_BIT[ch]
        if any(self.alarm_active.values()):
            st |= rm.STATUS_ANY_ALARM
        self.regs.write_raw(int(rm.Reg.STATUS), u32(st))

    def _refresh_fifo_status(self) -> None:
        level = len(self.fifo)
        st = level & rm.FIFO_STATUS_LEVEL_MASK
        if level >= rm.FIFO_DEPTH:
            st |= rm.FIFO_STATUS_FULL
        if level == 0:
            st |= rm.FIFO_STATUS_EMPTY
        self.regs.write_raw(int(rm.Reg.FIFO_STATUS), u32(st))

    def _handle_status_w1c(self, value: int) -> None:
        w1c = value & rm.STATUS_W1C_MASK
        if w1c & rm.STATUS_NACK_ERR:
            self.err_nack = False
        if w1c & rm.STATUS_TIMEOUT_ERR:
            self.err_timeout = False
        if w1c & rm.STATUS_RANGE_ERR:
            self.err_range = False
        if w1c & rm.STATUS_STUCK_ERR:
            self.err_stuck = False
        if w1c & rm.STATUS_FIFO_OVERFLOW:
            self.fifo_overflow = False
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
        for reg in (
            rm.Reg.EXCURSION_CNT,
            rm.Reg.EXCURSION_TIME_MS,
            rm.Reg.SAMPLE_CNT,
            rm.Reg.ERROR_CNT,
        ):
            self.regs.write_raw(int(reg), 0)
        self._refresh_status()

    def _inc_counter(self, reg: rm.Reg, increment: int = 1) -> int:
        current = self.regs.read(int(reg))
        new_value = sat_u32(current + increment)
        self.regs.write_raw(int(reg), new_value)
        return new_value

    # -------------------------------------------------------------- sampling
    def sample(self) -> bool:
        """Perform one sensor read and run the complete processing pipeline."""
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

        # Stuck-at detection on raw sensor code
        if self._last_sensor_raw == raw_q:
            self._stuck_count += 1
        else:
            self._last_sensor_raw = raw_q
            self._stuck_count = 1
        stuck_limit = self.regs.read(int(rm.Reg.SENSOR_CFG)) & rm.SENSOR_STUCK_SAMPLES_MASK
        if (
            (ctrl & rm.CTRL_STUCK_DET_EN)
            and stuck_limit > 0
            and self._stuck_count >= stuck_limit
        ):
            self.err_stuck = True
            self._fail_sample()
            return False

        # Valid sample: increment sample counter
        self.sample_valid = True
        sample_cnt = self._inc_counter(rm.Reg.SAMPLE_CNT)

        cal_q = self._calibrate(raw_q, ctrl)
        self.regs.write_raw(int(rm.Reg.TEMP_CAL), encode_temp(cal_q))

        filtered_q = self._run_filter(cal_q, ctrl)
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
            any_alarm = self._update_alarms(filtered_q)
        else:
            self._clear_alarm_activity()
            any_alarm = False

        if any_alarm:
            self._inc_counter(rm.Reg.EXCURSION_CNT)
            period_ms = self.regs.read(int(rm.Reg.SAMPLE_PERIOD))
            self._inc_counter(rm.Reg.EXCURSION_TIME_MS, period_ms)

        # FIFO logging
        if ctrl & rm.CTRL_FIFO_EN:
            flags = self._alarm_flags()
            self._push_fifo(filtered_q, sample_cnt, flags)

        self._refresh_status()
        self._refresh_fifo_status()
        return True

    def _fail_sample(self) -> None:
        self.sample_valid = False
        self._inc_counter(rm.Reg.ERROR_CNT)
        self._refresh_status()

    def _calibrate(self, raw_q: int, ctrl: int) -> int:
        if not (ctrl & rm.CTRL_CAL_EN):
            return raw_q
        offset = decode_temp(self.regs.read(int(rm.Reg.CAL_OFFSET)))
        gain = self.regs.read(int(rm.Reg.CAL_GAIN)) & rm.CAL_GAIN_MASK
        cal = ((raw_q - offset) * gain) >> 8
        return sat_s16(cal)

    def _prime_filter(self, value_q: int) -> None:
        self._median_hist = deque([value_q] * 5, maxlen=5)
        self._slew_prev = value_q
        self._ema_state = value_q
        self._wma_hist = deque([value_q] * 4, maxlen=4)
        self._filter_primed = True

    def _run_filter(self, cal_q: int, ctrl: int) -> int:
        x = cal_q
        if not (ctrl & rm.CTRL_FILTER_EN):
            self._prime_filter(x)
            self.regs.write_raw(int(rm.Reg.TEMP_EMA), encode_temp(x))
            self.regs.write_raw(int(rm.Reg.TEMP_WMA), encode_temp(x))
            return x

        if not self._filter_primed:
            self._prime_filter(x)
            self.regs.write_raw(int(rm.Reg.TEMP_EMA), encode_temp(x))
            self.regs.write_raw(int(rm.Reg.TEMP_WMA), encode_temp(x))
            return x

        cfg = self.regs.read(int(rm.Reg.FILTER_CFG))

        # 1) Median-of-3 / median-of-5 spike rejection
        if ctrl & rm.CTRL_MEDIAN_EN:
            self._median_hist.appendleft(x)
            n = 5 if (cfg & rm.FILTER_MEDIAN5_BIT) else 3
            window = sorted(list(self._median_hist)[:n])
            y_med = window[n // 2]
        else:
            self._median_hist = deque([x] * 5, maxlen=5)
            y_med = x

        # 2) Slew-rate limiter
        if ctrl & rm.CTRL_SLEW_EN:
            limit_16 = (cfg >> rm.FILTER_SLEW_LIMIT_LSB) & rm.FILTER_SLEW_LIMIT_MASK
            limit_q = limit_16 * Q4_4_SCALE  # 1/16 degC -> Q8.8
            delta = clamp(y_med - self._slew_prev, -limit_q, limit_q)
            y_slew = self._slew_prev + delta
            self._slew_prev = y_slew
        else:
            y_slew = y_med
            self._slew_prev = y_slew

        # 3) EMA / IIR low-pass filter
        if ctrl & rm.CTRL_EMA_EN:
            shift = (cfg >> rm.FILTER_EMA_SHIFT_LSB) & rm.FILTER_EMA_SHIFT_MASK
            self._ema_state = sat_s16(self._ema_state + asr(y_slew - self._ema_state, shift))
            y_ema = self._ema_state
        else:
            self._ema_state = y_slew
            y_ema = y_slew
        self.regs.write_raw(int(rm.Reg.TEMP_EMA), encode_temp(y_ema))

        # 4) 4-tap weighted moving average (W0 = newest ... W3 = oldest)
        if ctrl & rm.CTRL_WMA_EN:
            w0 = (cfg >> rm.FILTER_W0_LSB) & rm.FILTER_WEIGHT_MASK
            w1 = (cfg >> rm.FILTER_W1_LSB) & rm.FILTER_WEIGHT_MASK
            w2 = (cfg >> rm.FILTER_W2_LSB) & rm.FILTER_WEIGHT_MASK
            w3 = (cfg >> rm.FILTER_W3_LSB) & rm.FILTER_WEIGHT_MASK
            total = w0 + w1 + w2 + w3
            self._wma_hist.appendleft(y_ema)
            if total == 0:
                y_wma = y_ema
            else:
                h = list(self._wma_hist)
                num = w0 * h[0] + w1 * h[1] + w2 * h[2] + w3 * h[3]
                y_wma = sat_s16(trunc_div(num, total))
        else:
            self._wma_hist = deque([y_ema] * 4, maxlen=4)
            y_wma = y_ema
        self.regs.write_raw(int(rm.Reg.TEMP_WMA), encode_temp(y_wma))
        return y_wma

    def _alarm_flags(self) -> int:
        flags = 0
        for bit, ch in enumerate(rm.ALARM_CHANNELS):
            if self.alarm_active[ch]:
                flags |= 1 << bit
        return flags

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

    # ------------------------------------------------------------------ FIFO
    def _push_fifo(self, temp_q: int, seq: int, flags: int) -> None:
        fifo_ctrl = self.regs.read(int(rm.Reg.FIFO_CTRL))
        if (fifo_ctrl & rm.FIFO_CTRL_ALARM_ONLY) and flags == 0:
            return
        if len(self.fifo) >= rm.FIFO_DEPTH:
            self.fifo_overflow = True
            return
        entry = (
            ((seq & rm.FIFO_ENTRY_SEQ_MASK) << rm.FIFO_ENTRY_SEQ_SHIFT)
            | ((flags & rm.FIFO_ENTRY_FLAGS_MASK) << rm.FIFO_ENTRY_FLAGS_SHIFT)
            | (temp_q & rm.FIFO_ENTRY_TEMP_MASK)
        )
        self.fifo.append(u32(entry))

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
            "stuck_err": bool(st & rm.STATUS_STUCK_ERR),
            "fifo_full": bool(st & rm.STATUS_FIFO_FULL),
            "fifo_overflow": bool(st & rm.STATUS_FIFO_OVERFLOW),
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
            int(rm.Reg.FILTER_CFG): "FILTER_CFG",
            int(rm.Reg.CAL_OFFSET): "CAL_OFFSET",
            int(rm.Reg.CAL_GAIN): "CAL_GAIN",
            int(rm.Reg.TEMP_RAW): "TEMP_RAW",
            int(rm.Reg.TEMP_CAL): "TEMP_CAL",
            int(rm.Reg.TEMP_FILTERED): "TEMP_FILTERED",
            int(rm.Reg.TEMP_EMA): "TEMP_EMA",
            int(rm.Reg.TEMP_WMA): "TEMP_WMA",
            int(rm.Reg.TEMP_MIN): "TEMP_MIN",
            int(rm.Reg.TEMP_MAX): "TEMP_MAX",
            int(rm.Reg.ALARM_LOW_WARN): "ALARM_LOW_WARN",
            int(rm.Reg.ALARM_HIGH_WARN): "ALARM_HIGH_WARN",
            int(rm.Reg.ALARM_LOW_CRIT): "ALARM_LOW_CRIT",
            int(rm.Reg.ALARM_HIGH_CRIT): "ALARM_HIGH_CRIT",
            int(rm.Reg.ALARM_CFG): "ALARM_CFG",
            int(rm.Reg.EXCURSION_CNT): "EXCURSION_CNT",
            int(rm.Reg.EXCURSION_TIME_MS): "EXCURSION_TIME_MS",
            int(rm.Reg.SAMPLE_CNT): "SAMPLE_CNT",
            int(rm.Reg.ERROR_CNT): "ERROR_CNT",
            int(rm.Reg.FIFO_CTRL): "FIFO_CTRL",
            int(rm.Reg.FIFO_STATUS): "FIFO_STATUS",
            int(rm.Reg.SENSOR_CFG): "SENSOR_CFG",
            int(rm.Reg.SCRATCH): "SCRATCH",
        }
        return {name: self.regs.read(addr) for addr, name in names.items()}
