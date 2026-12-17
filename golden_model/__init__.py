"""Golden model package for the slim cold-chain vaccine I2C master ASIC.

This is the reduced, ASIC-oriented model.  The original full-feature model is
preserved under ``reference.golden_model_original`` for the equivalence test.
"""

from .analytics import compute_metrics, mean_kinetic_temperature
from .device import ColdChainMonitor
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
    I2CSlave,
    I2CTimeoutError,
    TMP102Sensor,
)
from .regmap import Reg, RegisterFile
from .uart import (
    UartHost,
    addr_in_range,
    decode_response,
    encode_read,
    encode_write,
    parse_frames,
)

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
    "UartHost",
    "encode_write",
    "encode_read",
    "decode_response",
    "parse_frames",
    "addr_in_range",
]
