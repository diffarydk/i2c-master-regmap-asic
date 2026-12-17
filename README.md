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
make lint   # lint RTL dengan Verilator
make sim    # compile + jalankan testbench (Icarus Verilog)
make wave   # buka gelombang ccm.vcd di GTKWave
```

Hasil verifikasi terakhir:

- **Verilator 5.020** — `make lint` bersih, tanpa error.
- **Icarus Verilog 12.0** — `make sim` menghasilkan `checks=12 errors=0` dan
  `RESULT: PASS`; durasi simulasi `9.284.310 ns`, gelombang tersimpan di
  `ccm.vcd`.

Testbench self-checking (`tb/tb_cold_chain_monitor.sv`) memverifikasi akses
register UART, sampling suhu, konvergensi EMA, alarm, ambang, dan W1C — semua
**PASS**.

## Prototipe FPGA (`fpga/`)

Wrapper top-level `fpga/fpga_top.sv` menginstansiasi core
`cold_chain_monitor` dari `src/` tanpa mengubah kode RTL inti. Batasan timing
berada di `fpga/cold_chain_monitor.sdc` (clock `CLOCK_50`, periode 20,0 ns /
50 MHz). Proyek Quartus: `fpga/cold_chain_monitor.qpf`.

- **Tool**: Quartus Prime Lite `24.1std.0 Build 1077 (03/04/2025) SC Lite Edition`
- **Target**: Intel/Altera Cyclone V `5CGXFC7D6F27C6`
- **Top-level**: `fpga_top`

| Parameter | Hasil |
|---|---|
| Flow Status | `Successful` |
| ALMs | `587 / 56.480 (1%)` (final placement `665`) |
| Register | `852` (`761` desain + `91` routing optimization) |
| Pin I/O | `9 / 378 (2%)` |
| Block memory / DSP / PLL / DLL | `0` |
| Fmax (`Slow 1100mV 85C Model`, `CLOCK_50`) | `109,11 MHz` |

Sintesis dan implementasi FPGA sudah lulus. Pengujian fungsional pada papan
fisik dengan sensor TMP102 nyata **belum** dilakukan.

Menjalankan ulang di Quartus Prime:

1. Buka `fpga/cold_chain_monitor.qpf`.
2. Jalankan **Processing → Start Compilation**.
3. Hasil bitstream tersedia di `fpga/output_files/fpga_top.sof`.

## Realisasi ASIC (`librelane/`)

Alur LibreLane `3.0.17` (lingkungan Nix) dengan PDK SkyWater SKY130
(`sky130A`, library `sky130_fd_sc_hd`). Konfigurasi ada di
`librelane/config.json`; run terakhir: `RUN_2026-12-17_15-10-52`.

Parameter utama:

- Target clock `20,0 ns` (`50 MHz`)
- `FP_CORE_UTIL = 40`
- `PL_TARGET_DENSITY_PCT = 50`
- `FP_SIZING = relative`

| Parameter | Hasil |
|---|---|
| Sel standar | `5.754` (`54.285,8 µm²`); core `102.034 µm²` |
| Die | `331,91 × 342,63 µm` (`113.722 µm²`); utilisasi `53,20%` |
| Setup WS | `+2,859 ns` (worst, `max_ss_100C_1v60`) / `+9,935 ns` (nominal, `nom_tt_025C_1v80`) |
| Hold WS | `+0,105 ns` (worst, `min_ff_n40C_1v95`) / `+0,307 ns` (nominal, `nom_tt_025C_1v80`) |
| WNS / TNS | `0 / 0` |
| Daya total (`nom_tt_025C_1v80`) | `3,129 mW` (internal `2,381 mW`, switching `0,748 mW`, leakage `0,109 µW`) |
| Verifikasi fisik | DRC (Magic, KLayout, routing) = `0`, LVS = `0`, XOR = `0`, Antenna = `0`, worst IR drop `0,664 mV` |

Menjalankan ulang alur dari root repository:

```bash
librelane --pdk sky130A librelane/config.json
```

Catatan: berkas metrik mencatat DRV (max slew, max fanout, max cap) pada
beberapa corner, tetapi signoff timing dan DRC routing tetap `0`.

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
fpga/           # wrapper FPGA (fpga_top.sv) + constraint (cold_chain_monitor.sdc) + proyek Quartus
librelane/      # konfigurasi alur ASIC (config.json) + hasil run (runs/)
```
