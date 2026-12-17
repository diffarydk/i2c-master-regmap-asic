# Register Map — Cold-Chain I2C Master Monitor

> **Catatan:** dokumen ini menjelaskan **model penuh** (referensi, kini
> disimpan di `reference/golden_model_original/`). Register map final untuk
> desain ASIC yang dirampingkan ada di `docs/bab3_spesifikasi.md`.

Spesifikasi register map untuk golden model dan implementasi RTL (FPGA / ASIC
LibreLane). Seluruh register berukuran 32-bit, word-aligned (4-byte), alamat
8-bit. Pada antarmuka host byte-level, data 32-bit ditransfer little-endian
(4 byte).

Format temperatur internal: **signed Q8.8** (1 LSB = 1/256 °C), disimpan
sign-extended pada bit `[15:0]` ke register 32-bit (bit `[31:16]` adalah
sign-extension). Rentang kerja ±128 °C.

## Daftar Register

| Alamat | Nama | Akses | Reset | Deskripsi |
|---|---:|---|---|---|
| 0x00 | `ID` | RO | `0x43434831` | Device ID ASCII `"CCH1"` (Cold Chain v1) |
| 0x04 | `CTRL` | RW/W1P | `0x00002E30` | Kontrol utama & enable pipeline |
| 0x08 | `STATUS` | RO/W1C | `0x00000000` | Status sample, error sticky, alarm aktif/latch |
| 0x0C | `SAMPLE_PERIOD` | RW | `1000` | Periode sampling mode kontinu (ms), 0 dianggap 1 |
| 0x10 | `I2C_CFG` | RW | `0x64020048` | Alamat sensor, prescale SCL, retry, timeout |
| 0x14 | `FILTER_CFG` | RW | `0x20012343` | Konfigurasi EMA, median, WMA, slew limiter |
| 0x18 | `CAL_OFFSET` | RW | `0` | Offset kalibrasi signed Q8.8 (°C) |
| 0x1C | `CAL_GAIN` | RW | `0x0100` | Gain kalibrasi unsigned Q8.8 (1.0 = 0x0100) |
| 0x20 | `TEMP_RAW` | RO | `0` | Hasil konversi sensor mentah Q8.8 |
| 0x24 | `TEMP_CAL` | RO | `0` | Setelah kalibrasi Q8.8 |
| 0x28 | `TEMP_FILTERED` | RO | `0` | Output akhir pipeline filter Q8.8 |
| 0x2C | `TEMP_EMA` | RO | `0` | State/output EMA Q8.8 |
| 0x30 | `TEMP_WMA` | RO | `0` | Output WMA Q8.8 |
| 0x34 | `TEMP_MIN` | RO | `0` | Minimum `TEMP_FILTERED` sejak reset/clear |
| 0x38 | `TEMP_MAX` | RO | `0` | Maksimum `TEMP_FILTERED` sejak reset/clear |
| 0x3C | `ALARM_LOW_WARN` | RW | `512` (2.0 °C) | Threshold warning rendah |
| 0x40 | `ALARM_HIGH_WARN` | RW | `2048` (8.0 °C) | Threshold warning tinggi |
| 0x44 | `ALARM_LOW_CRIT` | RW | `0` (0.0 °C) | Threshold critical rendah |
| 0x48 | `ALARM_HIGH_CRIT` | RW | `2560` (10.0 °C) | Threshold critical tinggi |
| 0x4C | `ALARM_CFG` | RW | `0x00000308` | Hysteresis & debounce alarm |
| 0x50 | `EXCURSION_CNT` | RO | `0` | Jumlah sample dengan alarm aktif (saturating) |
| 0x54 | `EXCURSION_TIME_MS` | RO | `0` | Akumulasi waktu excursion (ms, saturating) |
| 0x58 | `SAMPLE_CNT` | RO | `0` | Jumlah sample valid yang diproses (saturating) |
| 0x5C | `ERROR_CNT` | RO | `0` | Jumlah kegagalan akuisisi (saturating) |
| 0x60 | `FIFO_CTRL` | RW/W1P | `0` | Kontrol FIFO |
| 0x64 | `FIFO_STATUS` | RO | `0x00000200` | Level/full/empty FIFO |
| 0x68 | `FIFO_DATA` | RO (pop) | `0` | Entry FIFO paling lama; read = pop |
| 0x6C | `SENSOR_CFG` | RW | `10` | Konfigurasi deteksi sensor stuck |
| 0xFC | `SCRATCH` | RW | `0` | Register uji baca/tulis |

Catatan:
- Write ke register RO diabaikan.
- Alamat tidak aligned (bukan kelipatan 4) ditolak oleh model (`ValueError`).
- Reserved bit di-mask menjadi 0 saat write; read reserved bit = 0.
- `SOFT_RESET`, `SAMPLE_START`, `CLEAR_STATS`, `FIFO_CLEAR` adalah W1P
  (write-1-pulse, selalu terbaca 0).

## Detail Field

### `CTRL` (0x04)

| Bit | Nama | Akses | Fungsi |
|---:|---|---|---|
| 0 | `ENABLE` | RW | Enable modul; sample diabaikan jika 0 |
| 1 | `SOFT_RESET` | W1P | Reset seluruh register dan state internal |
| 2 | `SAMPLE_START` | W1P | Trigger satu sample langsung |
| 3 | `CONT_MODE` | RW | Sampling otomatis tiap `SAMPLE_PERIOD` |
| 4 | `FILTER_EN` | RW | Enable master pipeline filter |
| 5 | `ALARM_EN` | RW | Enable alarm engine |
| 6 | `FIFO_EN` | RW | Enable logging ke FIFO |
| 7 | `STUCK_DET_EN` | RW | Enable deteksi sensor stuck |
| 8 | `CLEAR_STATS` | W1P | Clear min/max, counter, error counter (bukan FIFO/latch) |
| 9 | `EMA_EN` | RW | Enable stage EMA |
| 10 | `WMA_EN` | RW | Enable stage WMA |
| 11 | `MEDIAN_EN` | RW | Enable median filter |
| 12 | `SLEW_EN` | RW | Enable slew-rate limiter |
| 13 | `CAL_EN` | RW | Enable kalibrasi offset/gain |
| 31:14 | reserved | — | Tulis 0 |

Reset default: bit 4,5,9,10,11,13 = 1 (`0x2E30`). `ENABLE` dan `CONT_MODE`
default 0.

### `STATUS` (0x08)

| Bit | Nama | Tipe | Fungsi |
|---:|---|---|---|
| 0 | `BUSY` | RO | Selalu 0 pada model (operasi sinkron) |
| 1 | `SAMPLE_VALID` | RO | Sample terakhir valid |
| 2 | `FILTER_INIT` | RO | Filter sudah ter-priming oleh sample valid pertama |
| 3 | `SENSOR_NACK_ERR` | W1C | Error NACK final setelah retry |
| 4 | `SENSOR_TIMEOUT_ERR` | W1C | Error timeout I2C |
| 5 | `SENSOR_RANGE_ERR` | W1C | Raw di luar rentang valid [-100, +150] °C |
| 6 | `SENSOR_STUCK_ERR` | W1C | Sensor stuck (raw identik berulang) |
| 7 | `FIFO_FULL` | RO | FIFO berisi 16 entry |
| 8 | `FIFO_OVERFLOW` | W1C | Ada sample baru yang di-drop karena FIFO penuh |
| 9 | `ALARM_LOW_WARN` | RO | Alarm low warning aktif |
| 10 | `ALARM_HIGH_WARN` | RO | Alarm high warning aktif |
| 11 | `ALARM_LOW_CRIT` | RO | Alarm low critical aktif |
| 12 | `ALARM_HIGH_CRIT` | RO | Alarm high critical aktif |
| 13 | `ANY_ALARM` | RO | OR dari bit 9..12 |
| 15:14 | reserved | — | 0 |
| 16 | `LATCH_LOW_WARN` | W1C | Latch pernah aktif |
| 17 | `LATCH_HIGH_WARN` | W1C | Latch pernah aktif |
| 18 | `LATCH_LOW_CRIT` | W1C | Latch pernah aktif |
| 19 | `LATCH_HIGH_CRIT` | W1C | Latch pernah aktif |
| 31:20 | reserved | — | 0 |

W1C: tulis bit 1 pada posisi yang diinginkan untuk menghapus flag sticky.
Bit RO tidak berubah oleh write.

### `I2C_CFG` (0x10)

| Bit | Field | Default | Keterangan |
|---:|---|---:|---|
| 6:0 | `SENSOR_ADDR` | `0x48` | Alamat I2C 7-bit sensor |
| 7 | reserved | 0 | |
| 10:8 | `SCL_PRESCALE` | 0 | Field konfigurasi clock (dicatat model) |
| 15:11 | reserved | 0 | |
| 23:16 | `RETRY_COUNT` | 2 | Retry NACK/timeout; total attempt = retry+1 |
| 31:24 | `TIMEOUT_CYCLES` | 100 | Batas timeout (model memakai injeksi fault) |

### `FILTER_CFG` (0x14)

| Bit | Field | Default | Keterangan |
|---:|---|---:|---|
| 2:0 | `EMA_SHIFT` | 3 | Alpha = 1/2^shift; 0 = bypass (output = input) |
| 3 | `MEDIAN5_EN` | 0 | 0 = median-of-3, 1 = median-of-5 |
| 7:4 | `WMA_W0` | 4 | Bobot sample terbaru x[n] |
| 11:8 | `WMA_W1` | 3 | Bobot x[n-1] |
| 15:12 | `WMA_W2` | 2 | Bobot x[n-2] |
| 19:16 | `WMA_W3` | 1 | Bobot x[n-3] (terlama) |
| 23:20 | reserved | 0 | |
| 31:24 | `SLEW_LIMIT` | 32 | Batas delta per sample, satuan 1/16 °C (32 = 2.0 °C) |

### `ALARM_CFG` (0x4C)

| Bit | Field | Default | Keterangan |
|---:|---|---:|---|
| 7:0 | `HYSTERESIS` | 8 | Satuan 1/16 °C (8 = 0.5 °C) |
| 15:8 | `DEBOUNCE_SAMPLES` | 3 | Jumlah sample berturut-turut; 0 diperlakukan 1 |
| 31:16 | reserved | 0 | |

### `FIFO_CTRL` (0x60), `FIFO_STATUS` (0x64), `FIFO_DATA` (0x68)

`FIFO_CTRL`:
- bit 0 `CLEAR` (W1P): kosongkan FIFO dan hapus `FIFO_OVERFLOW`.
- bit 1 `ALARM_ONLY`: jika 1, hanya sample dengan alarm aktif yang dicatat.

`FIFO_STATUS`:
- bit 7:0 `LEVEL` (0..16)
- bit 8 `FULL`
- bit 9 `EMPTY`

`FIFO_DATA` (read = pop oldest, 0 jika kosong):
- bit 15:0: `TEMP_FILTERED` signed Q8.8 (two's complement)
- bit 19:16: flags alarm `{high_crit, low_crit, high_warn, low_warn}`
  (bit0 = low_warn, bit1 = high_warn, bit2 = low_crit, bit3 = high_crit)
- bit 31:20: `SAMPLE_CNT[11:0]` (sequence number sample)

### `SENSOR_CFG` (0x6C)

| Bit | Field | Default | Keterangan |
|---:|---|---:|---|
| 7:0 | `STUCK_SAMPLES` | 10 | Jumlah pembacaan raw identik berturut-turut untuk fault stuck |
| 31:8 | reserved | 0 | |
