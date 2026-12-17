"""Register map definition for the Cold-Chain I2C Master ASIC golden model.

Address space: 8-bit word-aligned addresses (4-byte registers, little-endian
on the byte-level host interface).  All temperature values are signed Q8.8
stored sign-extended in a 32-bit register (see fixed.py).
"""

from __future__ import annotations

from enum import IntEnum
from typing import Dict

from .fixed import U32_MAX, u32

DEVICE_ID = 0x43434831  # ASCII "CCH1"
FIFO_DEPTH = 16
TEMP_Q_SCALE = 256
SENSOR_VALID_MIN_Q = -100 * TEMP_Q_SCALE   # -100.0 degC
SENSOR_VALID_MAX_Q = 150 * TEMP_Q_SCALE    # +150.0 degC


class Reg(IntEnum):
    # Identification
    ID = 0x00

    # Control / status
    CTRL = 0x04
    STATUS = 0x08
    SAMPLE_PERIOD = 0x0C

    # I2C master configuration
    I2C_CFG = 0x10
    SENSOR_CFG = 0x6C

    # Filter configuration and calibration
    FILTER_CFG = 0x14
    CAL_OFFSET = 0x18
    CAL_GAIN = 0x1C

    # Measurement results
    TEMP_RAW = 0x20
    TEMP_CAL = 0x24
    TEMP_FILTERED = 0x28
    TEMP_EMA = 0x2C
    TEMP_WMA = 0x30
    TEMP_MIN = 0x34
    TEMP_MAX = 0x38

    # Cold-chain alarm engine
    ALARM_LOW_WARN = 0x3C
    ALARM_HIGH_WARN = 0x40
    ALARM_LOW_CRIT = 0x44
    ALARM_HIGH_CRIT = 0x48
    ALARM_CFG = 0x4C

    # Statistics
    EXCURSION_CNT = 0x50
    EXCURSION_TIME_MS = 0x54
    SAMPLE_CNT = 0x58
    ERROR_CNT = 0x5C

    # Sample FIFO
    FIFO_CTRL = 0x60
    FIFO_STATUS = 0x64
    FIFO_DATA = 0x68

    # Host test register
    SCRATCH = 0xFC


# ---------------------------------------------------------------------------
# CTRL register bits (0x04)
# ---------------------------------------------------------------------------
CTRL_ENABLE = 1 << 0
CTRL_SOFT_RESET = 1 << 1        # W1P
CTRL_SAMPLE_START = 1 << 2      # W1P
CTRL_CONT_MODE = 1 << 3
CTRL_FILTER_EN = 1 << 4
CTRL_ALARM_EN = 1 << 5
CTRL_FIFO_EN = 1 << 6
CTRL_STUCK_DET_EN = 1 << 7
CTRL_CLEAR_STATS = 1 << 8       # W1P
CTRL_EMA_EN = 1 << 9
CTRL_WMA_EN = 1 << 10
CTRL_MEDIAN_EN = 1 << 11
CTRL_SLEW_EN = 1 << 12
CTRL_CAL_EN = 1 << 13

CTRL_W1P_BITS = CTRL_SOFT_RESET | CTRL_SAMPLE_START | CTRL_CLEAR_STATS
CTRL_RW_MASK = (
    CTRL_ENABLE
    | CTRL_CONT_MODE
    | CTRL_FILTER_EN
    | CTRL_ALARM_EN
    | CTRL_FIFO_EN
    | CTRL_STUCK_DET_EN
    | CTRL_EMA_EN
    | CTRL_WMA_EN
    | CTRL_MEDIAN_EN
    | CTRL_SLEW_EN
    | CTRL_CAL_EN
)

# Convenient default filter/control bundle
DEFAULT_CTRL = (
    CTRL_FILTER_EN
    | CTRL_ALARM_EN
    | CTRL_EMA_EN
    | CTRL_WMA_EN
    | CTRL_MEDIAN_EN
    | CTRL_CAL_EN
)

# ---------------------------------------------------------------------------
# STATUS register bits (0x08)
# ---------------------------------------------------------------------------
STATUS_BUSY = 1 << 0
STATUS_SAMPLE_VALID = 1 << 1
STATUS_FILTER_INIT = 1 << 2
STATUS_NACK_ERR = 1 << 3             # sticky, W1C
STATUS_TIMEOUT_ERR = 1 << 4          # sticky, W1C
STATUS_RANGE_ERR = 1 << 5            # sticky, W1C
STATUS_STUCK_ERR = 1 << 6            # sticky, W1C
STATUS_FIFO_FULL = 1 << 7
STATUS_FIFO_OVERFLOW = 1 << 8        # sticky, W1C
STATUS_ALARM_LOW_WARN = 1 << 9
STATUS_ALARM_HIGH_WARN = 1 << 10
STATUS_ALARM_LOW_CRIT = 1 << 11
STATUS_ALARM_HIGH_CRIT = 1 << 12
STATUS_ANY_ALARM = 1 << 13
STATUS_LATCH_LOW_WARN = 1 << 16      # sticky, W1C
STATUS_LATCH_HIGH_WARN = 1 << 17     # sticky, W1C
STATUS_LATCH_LOW_CRIT = 1 << 18      # sticky, W1C
STATUS_LATCH_HIGH_CRIT = 1 << 19     # sticky, W1C

STATUS_W1C_MASK = (
    STATUS_NACK_ERR
    | STATUS_TIMEOUT_ERR
    | STATUS_RANGE_ERR
    | STATUS_STUCK_ERR
    | STATUS_FIFO_OVERFLOW
    | STATUS_LATCH_LOW_WARN
    | STATUS_LATCH_HIGH_WARN
    | STATUS_LATCH_LOW_CRIT
    | STATUS_LATCH_HIGH_CRIT
)
STATUS_RO_MASK = 0xFFFFFFFF & ~STATUS_W1C_MASK

# Alarm active/latch bit mapping
ALARM_CHANNELS = ("low_warn", "high_warn", "low_crit", "high_crit")
ALARM_ACTIVE_BIT: Dict[str, int] = {
    "low_warn": STATUS_ALARM_LOW_WARN,
    "high_warn": STATUS_ALARM_HIGH_WARN,
    "low_crit": STATUS_ALARM_LOW_CRIT,
    "high_crit": STATUS_ALARM_HIGH_CRIT,
}
ALARM_LATCH_BIT: Dict[str, int] = {
    "low_warn": STATUS_LATCH_LOW_WARN,
    "high_warn": STATUS_LATCH_HIGH_WARN,
    "low_crit": STATUS_LATCH_LOW_CRIT,
    "high_crit": STATUS_LATCH_HIGH_CRIT,
}

# ---------------------------------------------------------------------------
# Field masks / positions
# ---------------------------------------------------------------------------
# I2C_CFG
I2C_ADDR_LSB = 0
I2C_ADDR_MASK = 0x7F
I2C_SCL_PRESCALE_LSB = 8
I2C_SCL_PRESCALE_MASK = 0x7
I2C_RETRY_LSB = 16
I2C_RETRY_MASK = 0xFF
I2C_TIMEOUT_LSB = 24
I2C_TIMEOUT_MASK = 0xFF

# FILTER_CFG
FILTER_EMA_SHIFT_LSB = 0
FILTER_EMA_SHIFT_MASK = 0x7
FILTER_MEDIAN5_BIT = 1 << 3
FILTER_W0_LSB = 4
FILTER_W1_LSB = 8
FILTER_W2_LSB = 12
FILTER_W3_LSB = 16
FILTER_WEIGHT_MASK = 0xF
FILTER_SLEW_LIMIT_LSB = 24
FILTER_SLEW_LIMIT_MASK = 0xFF

# CAL_GAIN (unsigned Q8.8 in low 16 bits)
CAL_GAIN_MASK = 0xFFFF

# ALARM_CFG
ALARM_HYST_LSB = 0
ALARM_HYST_MASK = 0xFF       # 1/16 degC units
ALARM_DEBOUNCE_LSB = 8
ALARM_DEBOUNCE_MASK = 0xFF   # 0 behaves like 1

# FIFO_CTRL
FIFO_CTRL_CLEAR = 1 << 0      # W1P
FIFO_CTRL_ALARM_ONLY = 1 << 1
FIFO_CTRL_RW_MASK = FIFO_CTRL_ALARM_ONLY

# FIFO_STATUS
FIFO_STATUS_LEVEL_MASK = 0xFF
FIFO_STATUS_FULL = 1 << 8
FIFO_STATUS_EMPTY = 1 << 9

# FIFO_DATA entry packing
FIFO_ENTRY_TEMP_MASK = 0xFFFF
FIFO_ENTRY_FLAGS_SHIFT = 16
FIFO_ENTRY_FLAGS_MASK = 0xF
FIFO_ENTRY_SEQ_SHIFT = 20
FIFO_ENTRY_SEQ_MASK = 0xFFF

# SENSOR_CFG
SENSOR_STUCK_SAMPLES_LSB = 0
SENSOR_STUCK_SAMPLES_MASK = 0xFF

# Default register values after reset
DEFAULT_FILTER_CFG = (
    (3 << FILTER_EMA_SHIFT_LSB)          # EMA alpha = 1/8
    | (4 << FILTER_W0_LSB)               # newest sample
    | (3 << FILTER_W1_LSB)
    | (2 << FILTER_W2_LSB)
    | (1 << FILTER_W3_LSB)               # oldest sample, sum = 10
    | (32 << FILTER_SLEW_LIMIT_LSB)      # 2.0 degC / sample
)

DEFAULT_I2C_CFG = (
    0x48 << I2C_ADDR_LSB
    | 0 << I2C_SCL_PRESCALE_LSB
    | 2 << I2C_RETRY_LSB
    | 100 << I2C_TIMEOUT_LSB
)

DEFAULT_SENSOR_CFG = 10 << SENSOR_STUCK_SAMPLES_LSB
DEFAULT_ALARM_CFG = (8 << ALARM_HYST_LSB) | (3 << ALARM_DEBOUNCE_LSB)

DEFAULT_REGISTERS: Dict[int, int] = {
    int(Reg.ID): DEVICE_ID,
    int(Reg.CTRL): DEFAULT_CTRL,
    int(Reg.STATUS): 0,
    int(Reg.SAMPLE_PERIOD): 1000,
    int(Reg.I2C_CFG): DEFAULT_I2C_CFG,
    int(Reg.FILTER_CFG): DEFAULT_FILTER_CFG,
    int(Reg.CAL_OFFSET): 0,
    int(Reg.CAL_GAIN): 0x0100,
    int(Reg.TEMP_RAW): 0,
    int(Reg.TEMP_CAL): 0,
    int(Reg.TEMP_FILTERED): 0,
    int(Reg.TEMP_EMA): 0,
    int(Reg.TEMP_WMA): 0,
    int(Reg.TEMP_MIN): 0,
    int(Reg.TEMP_MAX): 0,
    int(Reg.ALARM_LOW_WARN): u32(2 * 256),
    int(Reg.ALARM_HIGH_WARN): u32(8 * 256),
    int(Reg.ALARM_LOW_CRIT): u32(0 * 256),
    int(Reg.ALARM_HIGH_CRIT): u32(10 * 256),
    int(Reg.ALARM_CFG): DEFAULT_ALARM_CFG,
    int(Reg.EXCURSION_CNT): 0,
    int(Reg.EXCURSION_TIME_MS): 0,
    int(Reg.SAMPLE_CNT): 0,
    int(Reg.ERROR_CNT): 0,
    int(Reg.FIFO_CTRL): 0,
    int(Reg.FIFO_STATUS): FIFO_STATUS_EMPTY,
    int(Reg.FIFO_DATA): 0,
    int(Reg.SENSOR_CFG): DEFAULT_SENSOR_CFG,
    int(Reg.SCRATCH): 0,
}

# Registers writable by the host (W1C status handled separately)
WRITE_MASKS: Dict[int, int] = {
    int(Reg.CTRL): CTRL_RW_MASK | CTRL_W1P_BITS,
    int(Reg.SAMPLE_PERIOD): U32_MAX,
    int(Reg.I2C_CFG): 0xFFFF07FF,
    int(Reg.FILTER_CFG): 0xFF0FFFFF,
    int(Reg.CAL_OFFSET): 0xFFFFFFFF,
    int(Reg.CAL_GAIN): CAL_GAIN_MASK,
    int(Reg.ALARM_LOW_WARN): 0xFFFFFFFF,
    int(Reg.ALARM_HIGH_WARN): 0xFFFFFFFF,
    int(Reg.ALARM_LOW_CRIT): 0xFFFFFFFF,
    int(Reg.ALARM_HIGH_CRIT): 0xFFFFFFFF,
    int(Reg.ALARM_CFG): 0xFFFF,
    int(Reg.FIFO_CTRL): FIFO_CTRL_RW_MASK,
    int(Reg.SENSOR_CFG): SENSOR_STUCK_SAMPLES_MASK,
    int(Reg.SCRATCH): U32_MAX,
}


def require_aligned(addr: int) -> int:
    """Validate a 4-byte aligned register address and return it as int."""
    if addr < 0 or addr > 0xFC or (addr & 0x3) != 0:
        raise ValueError(f"invalid register address 0x{addr:02X}")
    return addr


class RegisterFile:
    """Simple 32-bit register file with reset/read/write helpers."""

    def __init__(self) -> None:
        self._regs: Dict[int, int] = dict(DEFAULT_REGISTERS)

    def reset(self) -> None:
        self._regs = dict(DEFAULT_REGISTERS)

    def read(self, addr: int) -> int:
        addr = require_aligned(addr)
        return self._regs.get(addr, 0)

    def write(self, addr: int, value: int) -> None:
        addr = require_aligned(addr)
        if addr not in WRITE_MASKS:
            return  # writes to read-only or unknown registers are ignored
        self._regs[addr] = u32(value) & WRITE_MASKS[addr]

    def write_raw(self, addr: int, value: int) -> None:
        """Internal helper used by the device model to update RO registers."""
        addr = require_aligned(addr)
        self._regs[addr] = u32(value)

    def snapshot(self) -> Dict[int, int]:
        return dict(self._regs)
