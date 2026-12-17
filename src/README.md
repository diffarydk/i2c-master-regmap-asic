# `src/` — RTL Verilog (SystemVerilog)

Synthesizable RTL yang mengimplementasikan perilaku `golden_model/` (versi
ringkas). Ditulis dalam SystemVerilog, dapat disintesis (tanpa `initial`,
`$display`, atau delay), dan diuji dengan Icarus Verilog.

## Berkas

| Berkas | Isi |
|---|---|
| `regmap.svh` | Alamat register, bit field, nilai reset (mirror `golden_model/regmap.py`) |
| `uart.sv` | `uart_rx`, `uart_tx` — UART 8N1 byte-level |
| `ema_filter.sv` | Filter EMA dengan akumulator guard bit (16 + `EMA_SHIFT` bit) |
| `alarm_engine.sv` | Alarm 2 kanal: histeresis, debounce, latch, W1C |
| `i2c_master.sv` | I2C master byte-level (START/repeated START/ACK/NACK/STOP), retry + watchdog timeout |
| `cold_chain_monitor.sv` | Top level: register file, UART bridge, sequencer sampling, integrasi |

## Top level: `cold_chain_monitor`

Port: `clk`, `rst_n`, `rx`, `tx`, `sda_i`, `sda_oe`, `scl_oe`, `alarm_hi`,
`alarm_lo`. Parameter: `CLK_HZ` (50 MHz), `SCL_HZ` (100 kHz), `BAUD` (115200).

Alur sampling (sequencer): `Q_IDLE → Q_I2C → Q_RAW → Q_FILTER → Q_UPDATE →
Q_DONE`, dipicu oleh `CTRL.SAMPLE_START` atau mode kontinu
(`CTRL.CONT_MODE` + `SAMPLE_PERIOD`).

## Pemetaan ke golden model

- I2C: tulis pointer `0x00`, baca 2 byte, retry NACK/timeout — `i2c_master.sv`.
- EMA guard bit: `acc = sat(acc + x - (acc >>> 3))`, output `acc >>> 3` —
  `ema_filter.sv` (identik dengan `device.py`).
- Alarm: entry `>=` (high) / `<=` (low), release dengan histeresis, debounce,
  latch W1C — `alarm_engine.sv`.
- Register: alamat/bit/reset sama dengan `docs/bab3_spesifikasi.md`; register
  yang dihapus baca 0, tulis diabaikan.

## Build / simulasi

Dari root repo:

```bash
make lint   # verilator lint
make sim    # compile + jalankan testbench (Icarus Verilog)
make wave   # buka ccm.vcd (gtkwave)
```

Atau manual:

```bash
iverilog -g2012 -I src -I tb -o build/tb.out -s tb_cold_chain_monitor \
  src/uart.sv src/ema_filter.sv src/alarm_engine.sv \
  src/i2c_master.sv src/cold_chain_monitor.sv \
  tb/i2c_slave_model.sv tb/tb_cold_chain_monitor.sv
vvp build/tb.out
```

Testbench `tb/tb_cold_chain_monitor.sv` melakukan self-check: akses register
lewat UART, baca di luar jangkauan, sampling suhu, konvergensi EMA 4.0→8.0,
alarm `high_warn`, ambang yang dapat diatur, dan W1C latch. SCL/BAUD
dipercepat (1 MHz) pada testbench demi kecepatan simulasi; logika identik
dengan konfigurasi 100 kHz / 115200 baud.

## Catatan

- `scl_i` tidak ada pada daftar pin; timeout I2C diimplementasikan sebagai
  watchdog jumlah periode bit (`I2C_CFG.TIMEOUT_CYCLES`).
- Pembagi SCL = `CLK_HZ / (4 * SCL_HZ)` (kuarter periode). Untuk 50 MHz →
  100 kHz, kuarter = 125 siklus.
