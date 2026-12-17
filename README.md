# i2c-master-regmap-asic

Perancangan I2C Master Berbasis Register Map untuk Pemantauan Suhu Rantai
Dingin (Cold Chain) Vaksin: Prototipe FPGA dan Realisasi ASIC dengan
LibreLane.

## Golden Model Python

Golden model bit-accurate untuk verifikasi RTL tersedia di folder
`golden_model/`:

- **Register map** 32-bit word-aligned (lihat `docs/register_map.md`)
- **I2C master** dengan retry NACK/timeout, log transaksi, fault injection
- **Model sensor TMP102** (12-bit, 0.0625 °C, big-endian)
- **Pipeline suhu fixed-point Q8.8**:
  kalibrasi offset/gain → median-of-3/5 → slew-rate limiter → EMA/IIR →
  weighted moving average 4-tap dengan bobot programmable
- **Alarm cold-chain**: warning/critical rendah & tinggi, hysteresis,
  debounce, latch W1C, counter dan durasi excursion
- **Deteksi fault**: NACK, timeout, range, sensor stuck
- **FIFO 16 entry** (mode semua sample atau alarm-only)
- **Analytics host**: Mean Kinetic Temperature (MKT) Arrhenius dan metrik
  time-in-range

### Quick start

```bash
python -m golden_model --scenario normal
python -m golden_model --scenario excursion
python -m pytest tests/test_golden_model.py -v
```

Detail lengkap: `docs/register_map.md` dan `docs/golden_model.md`.

## Struktur Repository

```
golden_model/   # golden model Python (fixed-point, I2C, filter, alarm, FIFO)
tests/          # pytest suite untuk golden model
docs/           # dokumentasi register map & golden model
fpga/           # (prototipe FPGA)
librelane/      # (flow ASIC LibreLane)
src/            # (RTL)
tb/             # (testbench RTL)
```
