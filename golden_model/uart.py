"""Host UART register-access protocol for the slim cold-chain monitor.

Wire format (115200 baud, 8 data bits, no parity, 1 stop bit -- "8N1"):

    Write frame (host -> core, no reply):
        byte 0 : 0x80 | (addr >> 2)      (bit7 = 1 marks a write)
        byte 1 : data[7:0]               (little-endian, LSB first)
        byte 2 : data[15:8]
        byte 3 : data[23:16]
        byte 4 : data[31:24]

    Read frame (host -> core, core replies with 4 bytes):
        byte 0 :        (addr >> 2)      (bit7 = 0 marks a read)
        reply  : data[7:0], data[15:8], data[23:16], data[31:24]  (little-endian)

``addr`` is a 4-byte aligned register address (0x00 .. 0xFC); ``addr >> 2``
therefore fits in 6 bits (0x00 .. 0x3F) and never collides with the write flag.

Out-of-range headers (RTL never raises an error):

* A header byte in 0x40..0x7F (read) or 0xC0..0xFF (write) decodes to an
  address above 0xFC.  Such a **read** frame is answered with four 0x00 bytes;
  such a **write** frame still consumes its four data bytes (to keep frame
  synchronisation) and is then ignored.
* A header that decodes to a valid address with no implemented register reads 0
  and ignores writes (same as the register file).

The model below is a byte-level helper: it encodes frames, decodes a received
byte stream and drives a :class:`~golden_model.device.ColdChainMonitor`.
"""

from __future__ import annotations

from typing import List, Optional, Tuple

from .device import ColdChainMonitor

WRITE_FLAG = 0x80
ADDR_SHIFT = 2
DATA_BYTES = 4
ADDR_MAX = 0xFC

# Baud rate / framing constants (documentation only; the model is byte-level).
BAUD = 115200
DATA_BITS = 8
PARITY = "N"
STOP_BITS = 1


def addr_in_range(addr: int) -> bool:
    """True if ``addr`` is a valid (aligned, in-map) register address."""
    return 0 <= addr <= ADDR_MAX and (addr & 0x3) == 0


def encode_write(addr: int, value: int) -> bytes:
    """Encode a register-write frame."""
    header = WRITE_FLAG | ((addr >> ADDR_SHIFT) & 0x7F)
    return bytes([header]) + (value & 0xFFFFFFFF).to_bytes(DATA_BYTES, "little")


def encode_read(addr: int) -> bytes:
    """Encode a register-read request frame."""
    return bytes([(addr >> ADDR_SHIFT) & 0x7F])


def decode_response(data: bytes) -> int:
    """Decode a 4-byte little-endian read reply into a 32-bit value."""
    if len(data) != DATA_BYTES:
        raise ValueError("read reply must be exactly 4 bytes")
    return int.from_bytes(data, "little")


class UartHost:
    """Byte-level UART front-end that drives a ColdChainMonitor.

    Feed received bytes with :meth:`feed` / :meth:`feed_bytes`; any bytes the
    core must transmit back (read replies) accumulate in :attr:`tx`.
    """

    def __init__(self, dev: ColdChainMonitor) -> None:
        self.dev = dev
        self.tx = bytearray()
        self._pending: Optional[Tuple[int, bytearray]] = None

    def reset(self) -> None:
        self.tx.clear()
        self._pending = None

    def feed(self, byte: int) -> None:
        """Consume one received UART byte.

        Out-of-range headers never raise: reads reply with four 0x00 bytes and
        writes consume their four data bytes before being ignored.
        """
        byte &= 0xFF
        if self._pending is not None:
            addr, buf = self._pending
            buf.append(byte)
            if len(buf) == DATA_BYTES:
                value = int.from_bytes(buf, "little")
                if addr_in_range(addr):
                    self.dev.write_reg(addr, value)
                # else: out-of-range write is consumed and ignored
                self._pending = None
            return
        addr = (byte & 0x7F) << ADDR_SHIFT
        if byte & WRITE_FLAG:
            self._pending = (addr, bytearray())
        else:
            value = self.dev.read_reg(addr) if addr_in_range(addr) else 0
            self.tx += value.to_bytes(DATA_BYTES, "little")

    def feed_bytes(self, data: bytes) -> None:
        for b in data:
            self.feed(b)

    # -- convenience helpers --------------------------------------------------
    def write_reg(self, addr: int, value: int) -> None:
        """Send a write frame (loopback through the parser)."""
        self.feed_bytes(encode_write(addr, value))

    def read_reg(self, addr: int) -> int:
        """Send a read request and return the decoded reply."""
        self.tx.clear()
        self.feed_bytes(encode_read(addr))
        reply = bytes(self.tx)
        self.tx.clear()
        return decode_response(reply)


def parse_frames(data: bytes) -> List[Tuple[str, int, Optional[int]]]:
    """Parse a byte stream into a list of (op, addr, value) tuples.

    ``op`` is ``"W"`` (value is the written word) or ``"R"`` (value is None).
    Never raises: out-of-range addresses are reported as-is (the caller can
    filter them with :func:`addr_in_range`).  Useful for testbench vector
    generation and debugging.
    """
    frames: List[Tuple[str, int, Optional[int]]] = []
    pending: Optional[Tuple[int, bytearray]] = None
    for b in data:
        b &= 0xFF
        if pending is not None:
            addr, buf = pending
            buf.append(b)
            if len(buf) == DATA_BYTES:
                frames.append(("W", addr, int.from_bytes(buf, "little")))
                pending = None
            continue
        if b & WRITE_FLAG:
            pending = ((b & 0x7F) << ADDR_SHIFT, bytearray())
        else:
            frames.append(("R", (b & 0x7F) << ADDR_SHIFT, None))
    return frames
