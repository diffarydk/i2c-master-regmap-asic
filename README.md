# i2c-master-regmap-asic

Perancangan I2C Master Berbasis Register Map untuk Pemantauan Suhu Rantai
Dingin (Cold Chain) Vaksin: Prototipe FPGA dan Realisasi ASIC dengan
LibreLane.

## Golden Model Python (versi ringkas)

Golden model bit-accurate yang **dirampingkan untuk ASIC kecil** tersedia di
folder `golden_model/`. Sasaran: kecil dan tuntas (area/daya/timing), bukan
lengkap fitur.

Fitur yang dipertahankan:

- **I2C master TMP102**: tulis pointer `0x00`, baca 2 byte, retry, NACK,
  timeout.
- **Register inti** 32-bit word-aligned (lihat `docs/bab3_spesifikasi.md`).
- **Alarm 2 kanal** (`low_warn`, `high_warn`) dengan histeresis, debounce,
  latch, dan W1C; aturan masuk `>=` (high) / `<=` (low).
- **Filter EMA** shift-only (alpha = 1/8), tanpa pengali/pembagi.
- **Antarmuka host UART** 115200 8N1 (frame tulis/baca sederhana).

Dibuang: kalibrasi gain/offset, median-3/5, slew limiter, WMA, FIFO, kanal
`low_crit`/`high_crit`, `EXCURSION_*`, deteksi stuck, dan bit CTRL/STATUS yang
tidak dipakai. Register yang dihapus: baca = 0, tulis diabaikan.

### Quick start

```bash
python3 -m golden_model                     # demo alarm (filter mati)
python3 -m golden_model --scenario alarm_ema # demo alarm dengan EMA aktif
python3 -m golden_model --scenario filter   # demo filter EMA
python3 -m golden_model --scenario uart     # demo akses register via UART

python3 tests/test_equivalence.py           # uji ekuivalensi vs model asli
python3 tools/gen_vectors.py                # buat vektor uji $readmemh
python3 -m pytest tests/ reference/ -q      # seluruh test suite
```

Detail: `docs/bab3_spesifikasi.md` (Bab III), `docs/register_map.md` dan
`docs/golden_model.md` (model penuh, referensi).

## RTL Verilog (`src/`)

Implementasi RTL synthesizable yang mengikuti perilaku golden model, di folder
`src/` (lihat `src/README.md`):

- `cold_chain_monitor.sv` — top level (register file, sequencer, integrasi)
- `i2c_master.sv` — I2C master byte-level (retry + watchdog timeout)
- `ema_filter.sv` — filter EMA guard bit
- `alarm_engine.sv` — alarm 2 kanal (histeresis/debounce/latch/W1C)
- `uart.sv` — UART 8N1 (rx/tx), `regmap.svh` — definisi register

```bash
make lint   # verilator lint
make sim    # compile + jalankan testbench (Icarus Verilog)
```

Testbench self-checking (`tb/tb_cold_chain_monitor.sv`) memverifikasi akses
register UART, sampling suhu, konvergensi EMA, alarm, ambang, dan W1C — semua
**PASS**.

## Struktur Repository

```
golden_model/   # golden model ringkas (aktif)
reference/      # salinan model penuh + test regresinya (untuk ekuivalensi)
tests/          # test suite model ringkas + uji ekuivalensi
tools/          # gen_vectors.py (vektor uji Verilog $readmemh)
tb/vectors/     # vektor uji hasil generate
src/            # RTL Verilog (top, i2c, ema, alarm, uart)
tb/             # testbench RTL + model slave I2C
docs/           # Bab III, register map, dokumentasi golden model
fpga/           # (prototipe FPGA)
librelane/      # (flow ASIC LibreLane)
```
