# Bab III — Spesifikasi Core Digital

Dokumen ini adalah draf Bab III (Spesifikasi) untuk core **I2C Master berbasis
Register Map untuk Pemantauan Suhu Rantai Dingin (Cold Chain) Vaksin**, dan
diselaraskan dengan golden model versi ringkas (`golden_model/`). Sasaran
desain: **kecil dan tuntas**, bukan lengkap fitur, karena penilaian utama ada
pada area, daya, dan timing.

> Catatan verifikasi: fakta TMP102 yang belum dikonfirmasi ke datasheet
> ditandai **[perlu diverifikasi]**.

## 3.1 Fungsi

Core berfungsi sebagai *master* I2C yang secara periodik membaca suhu dari
sensor digital TMP102, memprosesnya dengan filter EMA sederhana, membandingkan
hasilnya terhadap dua ambang alarm rantai dingin yang dapat dikonfigurasi host,
dan mengekspos seluruh keadaan melalui register map 32-bit yang dapat diakses
host lewat UART.

Fungsi utama:

1. **Akuisisi I2C** — menulis pointer `0x00` ke sensor lalu membaca 2 byte
   suhu; mendukung retry untuk NACK/timeout.
2. **Filter EMA** — low-pass IIR satu langkah dengan akumulator *guard bit*,
   hanya operasi geser bit dan penjumlahan, tanpa pengali/pembagi (lihat §3.2.1).
3. **Alarm rantai dingin** — dua kanal (`low_warn`, `high_warn`) dengan ambang
   yang dapat diatur host, histeresis, debounce, latch, dan pembersihan W1C.
4. **Statistik** — nilai minimum/maksimum suhu terfilter, jumlah sample valid,
   jumlah kegagalan akuisisi.
5. **Antarmuka host UART** — baca/tulis register lewat frame byte sederhana.

## 3.2 Parameter Desain

| Parameter | Nilai | Keterangan |
|---|---|---|
| `CLK_HZ` | 50 MHz | Clock sistem core |
| `SCL_HZ` | 100 kHz | Frekuensi SCL I2C (target) |
| `BAUD` | 115200 | UART host, 8N1 |
| `TEMP_FORMAT` | signed Q8.8 | 1 LSB = 1/256 °C, sign-extended di `[15:0]` |
| `SENSOR_ADDR` | `0x48` | Alamat I2C 7-bit TMP102 **[perlu diverifikasi]** |
| `SENSOR_PTR` | `0x00` | Pointer register suhu TMP102 **[perlu diverifikasi]** |
| `SENSOR_FORMAT` | 12-bit, 0.0625 °C, big-endian | Word 16-bit, left-aligned **[perlu diverifikasi]** |
| `LOW_WARN` | 2.0 °C (reset) | Ambang alarm rendah, dapat diubah host |
| `HIGH_WARN` | 8.0 °C (reset) | Ambang alarm tinggi, dapat diubah host |
| `EMA_SHIFT` | 3 | alpha = 1/8 (tetap) |
| `EMA_ACC_BITS` | 19 | Lebar akumulator EMA = 16 + `EMA_SHIFT` (guard bit) |
| `SENSOR_VALID` | −100 … +150 °C | Jendela validasi hasil sensor |

Catatan SCL: field `SCL_PRESCALE` 3-bit dihapus karena tidak cukup untuk
menurunkan 50 MHz ke 100 kHz (butuh pembagi 250). Pembagi SCL menjadi parameter
tetap yang diturunkan dari `CLK_HZ` dan `SCL_HZ`:

```
SCL_DIV = CLK_HZ / (2 * SCL_HZ) = 50_000_000 / 200_000 = 250
```

yaitu 250 siklus `clk` per setengah periode SCL (satu phase generator 4-fase
memakai 125 siklus per kuadran). Golden model bersifat *byte-level* dan tidak
memodelkan timing SCL, sehingga nilai ini hanya dicatat sebagai parameter RTL.

### 3.2.1 Filter EMA dengan Guard Bit

EMA diimplementasikan sebagai:

```
acc  : akumulator signed (16 + EMA_SHIFT) bit, menyimpan state * 2^EMA_SHIFT
prime: acc = x << EMA_SHIFT
update: acc = sat(acc + x - (acc >> EMA_SHIFT))     (>> aritmetika)
output: TEMP_FILTERED = acc >> EMA_SHIFT
```

`EMA_SHIFT` tetap 3, sehingga `acc` adalah 19-bit signed. Semua operasi adalah
geser dan penjumlahan integer (dapat disintesis tanpa pengali/pembagi).

**Alasan guard bit.** Formula lama `state += (x - state) >> 3` memakai geser
aritmetika yang membulat ke bawah. Selisih positif di bawah 8 LSB menghasilkan
geseran 0, sehingga saat sensor **naik** EMA berhenti ~7 LSB (≈0.027 °C) di
bawah target, sedangkan saat **turun** EMA tepat sasaran. Contoh: sensor naik
dari 4.0 °C ke 8.0 °C dan ditahan — EMA lama berhenti di 7.9727 °C (Q8.8 =
`0x07F9` = 2041), sehingga `high_warn` (yang butuh `t >= 2048`) **tidak pernah**
menyala. Dengan akumulator guard bit, bagian pecahan tidak hilang: `acc`
konvergen tepat ke `x * 2^EMA_SHIFT`, dan output mencapai 8.0 °C (`0x0800`)
dalam ≤ 57 sample, sehingga `high_warn` menyala. Perilaku ini diuji pada
`tests/test_equivalence.py::test_ema_guard_bit_convergence`.

## 3.3 Daftar Pin Core

| Pin | Arah | Lebar | Deskripsi |
|---|---|---|---|
| `clk` | in | 1 | Clock sistem 50 MHz |
| `rst_n` | in | 1 | Reset aktif rendah (asinkron) |
| `rx` | in | 1 | UART receive dari host |
| `tx` | out | 1 | UART transmit ke host |
| `sda_i` | in | 1 | SDA dibaca (input) |
| `sda_oe` | out | 1 | SDA output-enable (open-drain: 1 = tarik rendah) |
| `scl_oe` | out | 1 | SCL output-enable (open-drain: 1 = tarik rendah) |
| `alarm_hi` | out | 1 | Indikator alarm `high_warn` aktif |
| `alarm_lo` | out | 1 | Indikator alarm `low_warn` aktif |

Catatan: `sda_oe`/`scl_oe` adalah sinyal *output-enable* untuk driver
open-drain; SDA/SCL eksternal diberi pull-up. Tidak ada pin `sda_o`/`scl_o`
karena jalur hanya menarik ke rendah.

## 3.4 Register Map Final

Seluruh register 32-bit, word-aligned (kelipatan 4), alamat 8-bit, data
little-endian pada antarmuka host. Register milik fitur yang dibuang **tidak
diimplementasikan**: baca = 0, tulis diabaikan.

| Alamat | Nama | Akses | Reset | Deskripsi |
|---|---|---|---|---|
| `0x00` | `ID` | RO | `0x43434831` | Device ID ASCII `"CCH1"` |
| `0x04` | `CTRL` | RW/W1P | `0x00000230` | Kontrol utama |
| `0x08` | `STATUS` | RO/W1C | `0x00000000` | Status sample, error sticky, alarm aktif/latch |
| `0x0C` | `SAMPLE_PERIOD` | RW | `0x000003E8` (1000) | Periode sampling kontinu (ms), 0 dianggap 1 |
| `0x10` | `I2C_CFG` | RW | `0x64020048` | Alamat sensor, retry, timeout |
| `0x20` | `TEMP_RAW` | RO | `0` | Suhu sensor mentah Q8.8 |
| `0x28` | `TEMP_FILTERED` | RO | `0` | Output filter EMA Q8.8 |
| `0x34` | `TEMP_MIN` | RO | `0` | Minimum `TEMP_FILTERED` sejak reset/clear |
| `0x38` | `TEMP_MAX` | RO | `0` | Maksimum `TEMP_FILTERED` sejak reset/clear |
| `0x3C` | `ALARM_LOW_WARN` | RW | `0x00000200` (2.0 °C) | Ambang alarm rendah, signed Q8.8 |
| `0x40` | `ALARM_HIGH_WARN` | RW | `0x00000800` (8.0 °C) | Ambang alarm tinggi, signed Q8.8 |
| `0x4C` | `ALARM_CFG` | RW | `0x00000308` | Histeresis & debounce alarm |
| `0x58` | `SAMPLE_CNT` | RO | `0` | Jumlah sample valid (saturating) |
| `0x5C` | `ERROR_CNT` | RO | `0` | Jumlah kegagalan akuisisi (saturating) |
| `0xFC` | `SCRATCH` | RW | `0` | Register uji baca/tulis |

> `TEMP_FILTERED` (`0x28`) ditambahkan agar keluaran filter dapat diamati (lihat
> daftar keputusan). `ALARM_LOW_WARN`/`ALARM_HIGH_WARN` kini register yang dapat
> diatur host (reset 2.0/8.0 °C). `SENSOR_CFG` (`0x6C`) dihapus: alamat sensor
> sudah ada di `I2C_CFG`; baca `0x6C` = 0 dan tulis diabaikan.

### 3.4.1 `CTRL` (0x04)

| Bit | Nama | Akses | Fungsi |
|---:|---|---|---|
| 0 | `ENABLE` | RW | Enable modul; sample diabaikan jika 0 |
| 1 | `SOFT_RESET` | W1P | Reset seluruh register & state internal |
| 2 | `SAMPLE_START` | W1P | Trigger satu sample langsung |
| 3 | `CONT_MODE` | RW | Sampling otomatis tiap `SAMPLE_PERIOD` |
| 4 | `FILTER_EN` | RW | Enable pipeline filter |
| 5 | `ALARM_EN` | RW | Enable alarm engine |
| 8 | `CLEAR_STATS` | W1P | Clear min/max, `SAMPLE_CNT`, `ERROR_CNT` |
| 9 | `EMA_EN` | RW | Enable stage EMA |
| lainnya | reserved | — | Tulis 0, baca 0 |

Reset default: bit 4, 5, 9 = 1 (`0x230`). `ENABLE` dan `CONT_MODE` default 0.

### 3.4.2 `STATUS` (0x08)

| Bit | Nama | Tipe | Fungsi |
|---:|---|---|---|
| 1 | `SAMPLE_VALID` | RO | Sample terakhir valid |
| 2 | `FILTER_INIT` | RO | Filter sudah ter-priming |
| 3 | `NACK_ERR` | W1C | Error NACK final setelah retry |
| 4 | `TIMEOUT_ERR` | W1C | Error timeout I2C |
| 5 | `RANGE_ERR` | W1C | Raw di luar jendela valid [−100, +150] °C |
| 9 | `ALARM_LOW_WARN` | RO | Alarm low_warn aktif |
| 10 | `ALARM_HIGH_WARN` | RO | Alarm high_warn aktif |
| 13 | `ANY_ALARM` | RO | OR dari bit 9, 10 |
| 16 | `LATCH_LOW_WARN` | W1C | low_warn pernah aktif |
| 17 | `LATCH_HIGH_WARN` | W1C | high_warn pernah aktif |
| lainnya | reserved | — | 0 |

W1C: tulis bit 1 pada posisi yang diinginkan untuk menghapus flag sticky.

### 3.4.3 `I2C_CFG` (0x10)

| Bit | Field | Default | Keterangan |
|---:|---|---:|---|
| 6:0 | `SENSOR_ADDR` | `0x48` | Alamat I2C 7-bit sensor |
| 23:16 | `RETRY_COUNT` | 2 | Retry NACK/timeout; total attempt = retry+1 |
| 31:24 | `TIMEOUT_CYCLES` | 100 | Batas timeout (model memakai injeksi fault) |
| lainnya | reserved | 0 | Termasuk bit 10:8 (`SCL_PRESCALE` lama, dihapus) |

Mask tulis `I2C_CFG` = `0xFFFF007F` (alamat `[6:0]`, retry `[23:16]`,
timeout `[31:24]`). Field `SCL_PRESCALE` `[10:8]` dihapus; pembagi SCL menjadi
parameter tetap (lihat §3.2).

### 3.4.4 `ALARM_CFG` (0x4C)

| Bit | Field | Default | Keterangan |
|---:|---|---:|---|
| 7:0 | `HYSTERESIS` | 8 | Satuan 1/16 °C (8 = 0.5 °C) |
| 15:8 | `DEBOUNCE_SAMPLES` | 3 | Jumlah sample berturut-turut; 0 diperlakukan 1 |
| 31:16 | reserved | 0 | |

### 3.4.5 `ALARM_LOW_WARN` (0x3C) dan `ALARM_HIGH_WARN` (0x40)

Ambang alarm, **signed Q8.8** sign-extended di 32 bit (bit `[15:0]`, bit
`[31:16]` = sign-extension). Penulisan menjenuhkan nilai ke 16 bit signed
(`sat_s16`), sama seperti model penuh. Reset: `ALARM_LOW_WARN` = `0x00000200`
(2.0 °C), `ALARM_HIGH_WARN` = `0x00000800` (8.0 °C).

## 3.5 Protokol UART

Antarmuka host: **UART 115200 baud, 8 data bit, tanpa parity, 1 stop bit
(8N1)**. Semua register diakses lewat frame berikut.

**Frame tulis (host → core, tanpa balasan):**

```
byte 0 : 0x80 | (alamat >> 2)      (bit7 = 1 menandai tulis)
byte 1 : data[7:0]                 (little-endian, LSB dulu)
byte 2 : data[15:8]
byte 3 : data[23:16]
byte 4 : data[31:24]
```

**Frame baca (host → core, core membalas 4 byte):**

```
byte 0 :        (alamat >> 2)      (bit7 = 0 menandai baca)
balasan: data[7:0], data[15:8], data[23:16], data[31:24]   (little-endian)
```

`alamat` adalah alamat register kelipatan 4 (0x00 … 0xFC); `alamat >> 2`
menempati 6 bit (0x00 … 0x3F) sehingga tidak bertabrakan dengan bit penanda
tulis. Contoh: tulis `SCRATCH = 0x11223344` → `BF 44 33 22 11`; baca `ID` →
kirim `00`, terima `31 48 43 43`.

**Header di luar jangkauan.** Byte header `0x40`–`0x7F` (baca) dan
`0xC0`–`0xFF` (tulis) menghasilkan alamat di atas `0xFC`. RTL tidak pernah
melempar error, sehingga:

- **Frame baca** dengan alamat di luar peta (`> 0xFC`) dibalas 4 byte `0x00`.
- **Frame tulis** dengan alamat di luar peta tetap mengonsumsi 4 byte data
  (agar sinkronisasi frame terjaga), lalu diabaikan.
- Alamat yang **valid** tetapi tidak ada register-nya (mis. `0x6C`): baca = 0,
  tulis diabaikan.

> Asumsi: protokol ini **usulan** dan boleh diubah tim. Frame baca tidak
> memiliki timeout/retry di level protokol; host bertanggung jawab menunggu
> balasan. Belum ada penanganan error/CRC pada frame.

## 3.6 Aturan Alarm

Dua kanal alarm dengan ambang **dapat dikonfigurasi host** lewat register
`ALARM_LOW_WARN` (`L`, reset 2.0 °C) dan `ALARM_HIGH_WARN` (`H`, reset 8.0 °C).
Nilai reset mengikuti standar rantai dingin vaksin 2–8 °C.

Untuk setiap sample dengan `TEMP_FILTERED = t` (Q8.8), `HYSTERESIS = h`
(satuan 1/16 °C), `DEBOUNCE = d` (0 diperlakukan 1):

**Kanal `high_warn` (masuk bila `t >= H`):**

- Jika belum aktif: hitung sample berturut-turut dengan `t >= H`; alarm aktif
  (dan latch diset) setelah `d` sample berturut-turut.
- Jika sudah aktif: hitung sample berturut-turut dengan `t <= H - h`; alarm
  nonaktif setelah `d` sample berturut-turut. Selama `H - h < t < H` alarm
  tetap aktif (histeresis).

**Kanal `low_warn` (masuk bila `t <= L`):**

- Jika belum aktif: hitung sample berturut-turut dengan `t <= L`; alarm aktif
  (dan latch diset) setelah `d` sample berturut-turut.
- Jika sudah aktif: hitung sample berturut-turut dengan `t >= L + h`; alarm
  nonaktif setelah `d` sample berturut-turut. Selama `L < t < L + h` alarm
  tetap aktif (histeresis).

Ketentuan tambahan:

- Aturan masuk tetap `>=` untuk high dan `<=` untuk low.
- `ANY_ALARM` = OR dari kedua kanal aktif.
- `LATCH_*` hanya diset saat alarm pertama kali aktif, dan hanya dihapus oleh
  W1C; latch tetap ada meski alarm sudah nonaktif.
- Jika `ALARM_EN = 0`, kanal aktif dibersihkan tetapi latch dipertahankan.
- Pin `alarm_hi`/`alarm_lo` mengikuti bit aktif `ALARM_HIGH_WARN` /
  `ALARM_LOW_WARN`.
- Batas "dalam rentang" pada analytics host memakai aturan ketat
  `L < t < H` (komplemen dari aturan masuk alarm); default `2.0 < t < 8.0`.

## 3.7 Ringkasan Perubahan terhadap Model Penuh

Dibuang: kalibrasi gain/offset, median-3/5, slew limiter, WMA, FIFO
(`FIFO_CTRL`/`FIFO_STATUS`/`FIFO_DATA`), kanal `low_crit`/`high_crit`,
`EXCURSION_CNT`/`EXCURSION_TIME_MS`, deteksi sensor *stuck*, `SENSOR_CFG`,
field `I2C_SCL_PRESCALE`, serta bit `CTRL` dan `STATUS` yang tidak dipakai.
Filter EMA dipertahankan dengan akumulator guard bit (§3.2.1).

Ditambahkan: `TEMP_FILTERED` (0x28) sebagai keluaran filter yang dapat diamati,
register ambang `ALARM_LOW_WARN`/`ALARM_HIGH_WARN`, dan modul antarmuka UART
host (termasuk perilaku header di luar jangkauan).
