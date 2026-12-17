"""Register map for the slim Cold-Chain I2C Master ASIC golden model.

Address space: 8-bit word-aligned addresses (4-byte registers, little-endian
on the byte-level host interface).  All temperature values are signed Q8.8
stored sign-extended in a 32-bit register (see fixed.py).

Design goal: small and complete, not feature-complete.  Registers belonging to
removed features are *not* implemented: reading them returns 0 and writing them
is ignored (the address space is still validated for 4-byte alignment).
"""

from __future__ import annotations

from enum import IntEnum
from typing import Dict

from .fixed import U32_MAX, u32

DEVICE_ID = 0x43434831  # ASCII "CCH1"

TEMP_Q_SCALE = 256
SENSOR_VALID_MIN_Q = -100 * TEMP_Q_SCALE   # -100.0 degC
SENSOR_VALID_MAX_Q = 150 * TEMP_Q_SCALE    # +150.0 degC

# Default cold-chain alarm thresholds (WHO/CDC vaccine range 2..8 degC), Q8.8.
# These are the reset values of the ALARM_LOW_WARN / ALARM_HIGH_WARN registers;
# the thresholds themselves are host-configurable.
ALARM_LOW_WARN_Q = 2 * TEMP_Q_SCALE        # 2.0 degC, alarm entry temp <= thr
ALARM_HIGH_WARN_Q = 8 * TEMP_Q_SCALE       # 8.0 degC, alarm entry temp >= thr

# Fixed EMA shift (alpha = 1/2^3 = 1/8).  Shift-only: no multiplier/divider.
EMA_SHIFT = 3


class Reg(IntEnum):
    # Identification
    ID = 0x00

    # Control / status
    CTRL = 0x04
    STATUS = 0x08
    SAMPLE_PERIOD = 0x0C

    # I2C master configuration
    I2C_CFG = 0x10

    # Measurement results
    TEMP_RAW = 0x20
    TEMP_FILTERED = 0x28
    TEMP_MIN = 0x34
    TEMP_MAX = 0x38

    # Cold-chain alarm engine
    ALARM_LOW_WARN = 0x3C
    ALARM_HIGH_WARN = 0x40
    ALARM_CFG = 0x4C

    # Statistics
    SAMPLE_CNT = 0x58
    ERROR_CNT = 0x5C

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
CTRL_CLEAR_STATS = 1 << 8       # W1P
CTRL_EMA_EN = 1 << 9

CTRL_W1P_BITS = CTRL_SOFT_RESET | CTRL_SAMPLE_START | CTRL_CLEAR_STATS
CTRL_RW_MASK = (
    CTRL_ENABLE
    | CTRL_CONT_MODE
    | CTRL_FILTER_EN
    | CTRL_ALARM_EN
    | CTRL_EMA_EN
)

# Default control word after reset (filter + alarm + EMA enabled).
DEFAULT_CTRL = CTRL_FILTER_EN | CTRL_ALARM_EN | CTRL_EMA_EN

# ---------------------------------------------------------------------------
# STATUS register bits (0x08) -- bit positions preserved from the full model
# ---------------------------------------------------------------------------
STATUS_SAMPLE_VALID = 1 << 1
STATUS_FILTER_INIT = 1 << 2
STATUS_NACK_ERR = 1 << 3             # sticky, W1C
STATUS_TIMEOUT_ERR = 1 << 4          # sticky, W1C
STATUS_RANGE_ERR = 1 << 5            # sticky, W1C
STATUS_ALARM_LOW_WARN = 1 << 9
STATUS_ALARM_HIGH_WARN = 1 << 10
STATUS_ANY_ALARM = 1 << 13
STATUS_LATCH_LOW_WARN = 1 << 16      # sticky, W1C
STATUS_LATCH_HIGH_WARN = 1 << 17     # sticky, W1C

STATUS_W1C_MASK = (
    STATUS_NACK_ERR
    | STATUS_TIMEOUT_ERR
    | STATUS_RANGE_ERR
    | STATUS_LATCH_LOW_WARN
    | STATUS_LATCH_HIGH_WARN
)
STATUS_RO_MASK = U32_MAX & ~STATUS_W1C_MASK

# Alarm channels (only two) and their active/latch bit mapping.
ALARM_CHANNELS = ("low_warn", "high_warn")
ALARM_ACTIVE_BIT: Dict[str, int] = {
    "low_warn": STATUS_ALARM_LOW_WARN,
    "high_warn": STATUS_ALARM_HIGH_WARN,
}
ALARM_LATCH_BIT: Dict[str, int] = {
    "low_warn": STATUS_LATCH_LOW_WARN,
    "high_warn": STATUS_LATCH_HIGH_WARN,
}

# ---------------------------------------------------------------------------
# Field masks / positions
# ---------------------------------------------------------------------------
# I2C_CFG
I2C_ADDR_LSB = 0
I2C_ADDR_MASK = 0x7F
I2C_RETRY_LSB = 16
I2C_RETRY_MASK = 0xFF
I2C_TIMEOUT_LSB = 24
I2C_TIMEOUT_MASK = 0xFF

# I2C_CFG writable bits: sensor address [6:0], retry [23:16], timeout [31:24].
# The former SCL_PRESCALE field [10:8] is removed (a fixed divider is derived
# from CLK_HZ and SCL_HZ instead).
I2C_CFG_WRITE_MASK = 0xFFFF007F

# ALARM_CFG
ALARM_HYST_LSB = 0
ALARM_HYST_MASK = 0xFF       # 1/16 degC units
ALARM_DEBOUNCE_LSB = 8
ALARM_DEBOUNCE_MASK = 0xFF   # 0 behaves like 1

# Default register values after reset
DEFAULT_I2C_CFG = (
    0x48 << I2C_ADDR_LSB
    | 2 << I2C_RETRY_LSB
    | 100 << I2C_TIMEOUT_LSB
)
DEFAULT_ALARM_CFG = (8 << ALARM_HYST_LSB) | (3 << ALARM_DEBOUNCE_LSB)

DEFAULT_REGISTERS: Dict[int, int] = {
    int(Reg.ID): DEVICE_ID,
    int(Reg.CTRL): DEFAULT_CTRL,
    int(Reg.STATUS): 0,
    int(Reg.SAMPLE_PERIOD): 1000,
    int(Reg.I2C_CFG): DEFAULT_I2C_CFG,
    int(Reg.TEMP_RAW): 0,
    int(Reg.TEMP_FILTERED): 0,
    int(Reg.TEMP_MIN): 0,
    int(Reg.TEMP_MAX): 0,
    int(Reg.ALARM_LOW_WARN): u32(ALARM_LOW_WARN_Q),
    int(Reg.ALARM_HIGH_WARN): u32(ALARM_HIGH_WARN_Q),
    int(Reg.ALARM_CFG): DEFAULT_ALARM_CFG,
    int(Reg.SAMPLE_CNT): 0,
    int(Reg.ERROR_CNT): 0,
    int(Reg.SCRATCH): 0,
}

# Registers writable by the host (W1C status handled separately).
WRITE_MASKS: Dict[int, int] = {
    int(Reg.CTRL): CTRL_RW_MASK | CTRL_W1P_BITS,
    int(Reg.SAMPLE_PERIOD): U32_MAX,
    int(Reg.I2C_CFG): I2C_CFG_WRITE_MASK,
    int(Reg.ALARM_LOW_WARN): U32_MAX,
    int(Reg.ALARM_HIGH_WARN): U32_MAX,
    int(Reg.ALARM_CFG): 0xFFFF,
    int(Reg.SCRATCH): U32_MAX,
}


def require_aligned(addr: int) -> int:
    """Validate a 4-byte aligned register address and return it as int."""
    if addr < 0 or addr > 0xFC or (addr & 0x3) != 0:
        raise ValueError(f"invalid register address 0x{addr:02X}")
    return addr


class RegisterFile:
    """Simple 32-bit register file with reset/read/write helpers.

    Only the registers in ``DEFAULT_REGISTERS`` exist.  Reads of any other
    (removed) aligned address return 0; writes to them are ignored.
    """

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
            return  # writes to read-only, removed or unknown registers ignored
        self._regs[addr] = u32(value) & WRITE_MASKS[addr]

    def write_raw(self, addr: int, value: int) -> None:
        """Internal helper used by the device model to update RO registers."""
        addr = require_aligned(addr)
        self._regs[addr] = u32(value)

    def snapshot(self) -> Dict[int, int]:
        return dict(self._regs)
