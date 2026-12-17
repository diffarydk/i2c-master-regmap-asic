"""Golden model package for the cold-chain vaccine I2C master register-map ASIC."""

from .analytics import compute_metrics, mean_kinetic_temperature
from .device import ColdChainMonitor, decode_fifo_entry
from .fixed import (
    Q8_8_SCALE,
    c_to_q8_8,
    decode_temp,
    encode_temp,
    q8_8_to_c,
)
from .i2c import (
    I2CBus,
    I2CError,
    I2CMaster,
    I2CNackError,
    I2CTimeoutError,
    TMP102Sensor,
)
from .regmap import Reg, RegisterFile

__all__ = [
    "ColdChainMonitor",
    "Reg",
    "RegisterFile",
    "I2CBus",
    "I2CMaster",
    "I2CSlave",
    "I2CError",
    "I2CNackError",
    "I2CTimeoutError",
    "TMP102Sensor",
    "mean_kinetic_temperature",
    "compute_metrics",
    "Q8_8_SCALE",
    "c_to_q8_8",
    "q8_8_to_c",
    "encode_temp",
    "decode_temp",
    "decode_fifo_entry",
]
