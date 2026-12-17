"""Abstract I2C master / bus / TMP102-compatible sensor models.

The golden model does not simulate SCL/SDA edges cycle by cycle; instead it
models byte-level transactions, ACK/NACK, timeouts, retries, and a transaction
trace.  This is sufficient to verify the register-map / control behaviour of
the RTL while keeping the golden model deterministic and fast.
"""

from __future__ import annotations

from dataclasses import dataclass, field
from typing import Dict, List, Optional

from .fixed import sat_s16


class I2CError(Exception):
    """Base class for I2C transfer errors."""


class I2CNackError(I2CError):
    """Raised when an I2C address/data byte is not acknowledged."""


class I2CTimeoutError(I2CError):
    """Raised when the master times out waiting for the sensor."""


@dataclass
class I2CTransaction:
    time_ms: int
    op: str                 # "W" or "R"
    addr: int
    data: bytes
    ack: bool
    error: Optional[str] = None


class I2CSlave:
    """Minimal byte-oriented I2C slave interface."""

    def __init__(self, addr: int) -> None:
        self.addr = addr & 0x7F

    def on_write(self, data: bytes) -> bool:
        raise NotImplementedError

    def on_read(self, length: int) -> bytes:
        raise NotImplementedError


class TMP102Sensor(I2CSlave):
    """TMP102-compatible digital temperature sensor.

    Temperature register (pointer 0x00) is 12-bit signed, left-aligned in a
    16-bit big-endian word (LSB = 0.0625 degC).
    """

    TEMP_PTR = 0x00
    CONFIG_PTR = 0x01
    TLOW_PTR = 0x02
    THIGH_PTR = 0x03

    def __init__(self, addr: int = 0x48) -> None:
        super().__init__(addr)
        self.pointer = 0
        self.regs = [0, 0x60A0, 0x4B00, 0x5000]  # temp, config, tlow, thigh
        self.set_temperature_c(25.0)

    # -- temperature encoding -------------------------------------------------
    @staticmethod
    def _encode_temp_c(temp_c: float) -> int:
        """Quantize degC to 12-bit signed raw and return left-aligned word."""
        raw = int(round(temp_c / 0.0625))
        if raw > 2047:
            raw = 2047
        elif raw < -2048:
            raw = -2048
        raw12 = raw & 0x0FFF
        return (raw12 << 4) & 0xFFFF

    @staticmethod
    def _decode_temp_word(word: int) -> int:
        """Decode a 16-bit temperature register to signed Q8.8."""
        raw12 = (word >> 4) & 0x0FFF
        if raw12 & 0x0800:
            raw12 -= 0x1000
        # 1 raw LSB = 0.0625 degC = 16 Q8.8 LSBs
        return sat_s16(raw12 << 4)

    def set_temperature_c(self, temp_c: float) -> None:
        self.regs[self.TEMP_PTR] = self._encode_temp_c(temp_c)

    def set_temperature_q8_8(self, value_q: int) -> None:
        self.set_temperature_c(value_q / 256.0)

    def temperature_q8_8(self) -> int:
        return self._decode_temp_word(self.regs[self.TEMP_PTR])

    def temperature_c(self) -> float:
        return self.temperature_q8_8() / 256.0

    # -- I2C slave behaviour --------------------------------------------------
    def on_write(self, data: bytes) -> bool:
        if not data:
            return True
        self.pointer = data[0] & 0x03
        # Optional register writes: pointer byte followed by 16-bit MSB-first words
        rest = data[1:]
        idx = 0
        while idx + 1 < len(rest):
            word = (rest[idx] << 8) | rest[idx + 1]
            if self.pointer == self.TEMP_PTR:
                # treat as read-only in this simple sensor model
                pass
            else:
                self.regs[self.pointer] = word
            idx += 2
            self.pointer = (self.pointer + 1) & 0x03
        if rest and (len(rest) % 2 == 1):
            self.pointer = rest[-1] & 0x03
        return True

    def on_read(self, length: int) -> bytes:
        out = bytearray()
        for _ in range(length):
            word = self.regs[self.pointer] & 0xFFFF
            out.extend(((word >> 8) & 0xFF, word & 0xFF))
            self.pointer = (self.pointer + 1) & 0x03
        return bytes(out[:length])


class I2CBus:
    """Shared I2C bus with slave registry, fault injection and trace log."""

    def __init__(self) -> None:
        self.slaves: Dict[int, I2CSlave] = {}
        self.transactions: List[I2CTransaction] = []
        self._nack_count: Dict[int, int] = {}
        self._timeout_count: Dict[int, int] = {}

    def attach(self, slave: I2CSlave) -> None:
        self.slaves[slave.addr & 0x7F] = slave

    def detach(self, addr: int) -> None:
        self.slaves.pop(addr & 0x7F, None)

    def inject_nack(self, addr: int, count: int = 1) -> None:
        self._nack_count[addr & 0x7F] = self._nack_count.get(addr & 0x7F, 0) + count

    def inject_timeout(self, addr: int, count: int = 1) -> None:
        self._timeout_count[addr & 0x7F] = (
            self._timeout_count.get(addr & 0x7F, 0) + count
        )

    def clear_log(self) -> None:
        self.transactions.clear()

    def _consume(self, table: Dict[int, int], addr: int) -> bool:
        count = table.get(addr, 0)
        if count > 0:
            table[addr] = count - 1
            return True
        return False

    def _log(self, time_ms: int, op: str, addr: int, data: bytes,
             ack: bool, error: Optional[str] = None) -> None:
        self.transactions.append(
            I2CTransaction(time_ms, op, addr & 0x7F, bytes(data), ack, error)
        )

    def write(self, addr: int, data: bytes, time_ms: int = 0) -> None:
        addr &= 0x7F
        if self._consume(self._timeout_count, addr):
            self._log(time_ms, "W", addr, data, False, "timeout")
            raise I2CTimeoutError(f"I2C timeout writing to 0x{addr:02X}")
        if self._consume(self._nack_count, addr):
            self._log(time_ms, "W", addr, data, False, "nack")
            raise I2CNackError(f"I2C NACK writing to 0x{addr:02X}")
        slave = self.slaves.get(addr)
        if slave is None:
            self._log(time_ms, "W", addr, data, False, "nack")
            raise I2CNackError(f"no I2C slave at 0x{addr:02X}")
        ack = slave.on_write(bytes(data))
        self._log(time_ms, "W", addr, data, ack, None if ack else "nack")
        if not ack:
            raise I2CNackError(f"I2C NACK writing to 0x{addr:02X}")

    def read(self, addr: int, length: int, time_ms: int = 0) -> bytes:
        addr &= 0x7F
        if self._consume(self._timeout_count, addr):
            self._log(time_ms, "R", addr, b"", False, "timeout")
            raise I2CTimeoutError(f"I2C timeout reading from 0x{addr:02X}")
        if self._consume(self._nack_count, addr):
            self._log(time_ms, "R", addr, b"", False, "nack")
            raise I2CNackError(f"I2C NACK reading from 0x{addr:02X}")
        slave = self.slaves.get(addr)
        if slave is None:
            self._log(time_ms, "R", addr, b"", False, "nack")
            raise I2CNackError(f"no I2C slave at 0x{addr:02X}")
        data = bytes(slave.on_read(length))
        self._log(time_ms, "R", addr, data, True, None)
        return data


class I2CMaster:
    """I2C master engine with pointer-write + 2-byte temperature read."""

    POINTER_TEMP = 0x00

    def __init__(self, bus: I2CBus) -> None:
        self.bus = bus

    def read_temperature_q8_8(
        self,
        sensor_addr: int,
        retry_count: int = 0,
        time_ms: int = 0,
    ) -> int:
        """Read a TMP102 temperature word and return signed Q8.8.

        Retries NACK and timeout up to ``retry_count`` times (total attempts =
        ``retry_count + 1``).  Raises the final I2C error if all attempts fail.
        """
        attempts = max(1, retry_count + 1)
        last_error: Optional[I2CError] = None
        for _ in range(attempts):
            try:
                self.bus.write(
                    sensor_addr, bytes([self.POINTER_TEMP]), time_ms=time_ms
                )
                data = self.bus.read(sensor_addr, 2, time_ms=time_ms)
                if len(data) != 2:
                    raise I2CTimeoutError("short temperature read")
                word = (data[0] << 8) | data[1]
                return TMP102Sensor._decode_temp_word(word)
            except I2CError as exc:
                last_error = exc
        assert last_error is not None
        raise last_error
