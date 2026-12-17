"""Fixed-point helpers for the Cold-Chain I2C Master golden model.

Temperature values inside the hardware-mapped pipeline use signed Q8.8
(1 LSB = 1/256 degC, range -128.0 .. +127.996 degC).

The helpers in this module intentionally use arithmetic right shift
(floor toward -infinity) and truncating division (toward zero), matching
the bit-exact behaviour expected from synthesizable RTL.
"""

from __future__ import annotations

Q8_8_FRAC_BITS = 8
Q8_8_SCALE = 1 << Q8_8_FRAC_BITS  # 256
Q4_4_SCALE = 16  # 1/16 degC, used by hysteresis and slew-limit fields

S16_MIN = -(1 << 15)
S16_MAX = (1 << 15) - 1
U16_MAX = (1 << 16) - 1
U32_MAX = (1 << 32) - 1


def u32(value: int) -> int:
    """Mask a Python integer to an unsigned 32-bit register value."""
    return value & U32_MAX


def s32(value: int) -> int:
    """Interpret a 32-bit unsigned value as a signed two's-complement integer."""
    value &= U32_MAX
    return value - (1 << 32) if value & (1 << 31) else value


def s16(value: int) -> int:
    """Interpret the low 16 bits as a signed two's-complement integer."""
    value &= 0xFFFF
    return value - (1 << 16) if value & (1 << 15) else value


def sat_s16(value: int) -> int:
    """Saturate an integer to the signed 16-bit range."""
    if value > S16_MAX:
        return S16_MAX
    if value < S16_MIN:
        return S16_MIN
    return value


def sat_u32(value: int) -> int:
    """Saturate an integer to the unsigned 32-bit range."""
    if value < 0:
        return 0
    if value > U32_MAX:
        return U32_MAX
    return value


def c_to_q8_8(temp_c: float) -> int:
    """Convert degrees Celsius to signed Q8.8 using round-to-nearest."""
    return sat_s16(int(round(temp_c * Q8_8_SCALE)))


def q8_8_to_c(value_q: int) -> float:
    """Convert a signed Q8.8 value to float degrees Celsius."""
    return value_q / Q8_8_SCALE


def encode_temp(value_q: int) -> int:
    """Encode signed Q8.8 as a sign-extended 32-bit register value."""
    return u32(sat_s16(value_q))


def decode_temp(reg_value: int) -> int:
    """Decode a temperature register (signed Q8.8 in bits [15:0])."""
    return s32(reg_value)


def asr(value: int, shift: int) -> int:
    """Arithmetic right shift (floor toward -infinity), as in Verilog >>>."""
    if shift < 0:
        raise ValueError("shift must be non-negative")
    if shift == 0:
        return value
    return value >> shift


def trunc_div(numerator: int, denominator: int) -> int:
    """Signed integer division truncating toward zero (as a small RTL divider)."""
    if denominator == 0:
        raise ZeroDivisionError("division by zero")
    negative = (numerator < 0) ^ (denominator < 0)
    result = abs(numerator) // abs(denominator)
    return -result if negative else result


def clamp(value: int, low: int, high: int) -> int:
    """Clamp value into the inclusive [low, high] interval."""
    if value < low:
        return low
    if value > high:
        return high
    return value
