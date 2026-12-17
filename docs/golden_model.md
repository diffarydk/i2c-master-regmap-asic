# Golden Model Python — Cold-Chain I2C Master Monitor

> **Catatan:** dokumen ini menjelaskan **model penuh** (referensi, kini
> disimpan di `reference/golden_model_original/`). Model ringkas yang dipakai
> untuk ASIC ada di `golden_model/` dan dispesifikasikan di
> `docs/bab3_spesifikasi.md`.

Golden model bit-accurate (fixed-point) untuk verifikasi RTL FPGA dan ASIC
LibreLane. Model ini mencakup register map, I2C master, model sensor TMP102,
pipeline pemrosesan suhu (kalibrasi + filter bertingkat), alarm cold-chain,
FIFO, deteksi fault sensor, serta analytics MKT di sisi host.

## Struktur

```
golden_model/
  fixed.py       # fixed-point signed Q8.8, arithmetic shift, trunc-div, saturasi
  regmap.py      # definisi alamat, bit field, reset value, RegisterFile
  i2c.py         # I2CBus, I2CMaster (retry), TMP102Sensor, fault injection
  device.py      # ColdChainMonitor: top-level bit-accurate model
  analytics.py   # Mean Kinetic Temperature (MKT) & metrik cold-chain (float)
  cli.py         # demo skenario normal/excursion
  __init__.py
  __main__.py
tests/
  test_golden_model.py
docs/
  register_map.md
  golden_model.md
```

## Menjalankan

```bash
# dari root repository
python -m golden_model --scenario normal
python -m golden_model --scenario excursion
python -m pytest tests/test_golden_model.py -v
```

Tidak ada dependency runtime (hanya standard library); test memakai `pytest`.

## Arsitektur Pipeline

Setiap sample valid menjalankan urutan berikut:

```
I2C read TMP102 (12-bit, 0.0625 °C, big-endian)
  -> konversi raw Q8.8: raw12 << 4
  -> cek range [-100, +150] °C
  -> deteksi stuck (raw identik berturut-turut)
  -> kalibrasi: ((raw - offset) * gain) >> 8
  -> median-of-3 / median-of-5 (spike rejection)
  -> slew-rate limiter: clamp(delta, ±limit)
  -> EMA / IIR low-pass: state += (x - state) >>> shift
  -> 4-tap weighted moving average: Σ(wi * x[n-i]) / Σwi
  -> alarm engine: warning/critical + hysteresis + debounce + latch
  -> min/max, counter excursion, FIFO logging
```

Semua operasi integer fixed-point:
- Representasi internal: **signed 16-bit Q8.8** (1 LSB = 1/256 °C).
- Shift kanan memakai **arithmetic shift** (floor ke -∞, sesuai `>>>` Verilog).
- Pembagian WMA memakai **truncating division** (ke arah nol).
- Hasil stage di-saturasi ke rentang signed 16-bit.

### Priming Filter

Sample valid pertama menginisialisasi semua history filter (median, slew,
EMA, WMA) dengan nilai terkalibrasi sampel itu dan langsung mengeluarkan
nilai tersebut. Status `FILTER_INIT` menjadi 1. Ini membuat respons filter
deterministik dari kondisi reset.

Jika sebuah stage di-disable, stage tersebut bypass dan state-nya di-reset ke
nilai input saat itu. Jika `FILTER_EN = 0`, seluruh state filter di-reset ke
`TEMP_CAL` dan `TEMP_FILTERED = TEMP_CAL`. Jika `CAL_EN = 0`,
`TEMP_CAL = TEMP_RAW`.

### Detail Algoritma

**Kalibrasi.** `offset` signed Q8.8, `gain` unsigned Q8.8 (1.0 = 256):
`cal = sat_s16(((raw - offset) * gain) >> 8)`.

**Median.** Riwayat 5 nilai terakhir (index 0 = terbaru). Mode 3 mengambil 3
nilai terbaru dan median elemen ke-2; mode 5 mengambil 5 nilai dan median
elemen ke-3.

**Slew limiter.** `limit` dari `FILTER_CFG.SLEW_LIMIT` (satuan 1/16 °C)
dikonversi ke Q8.8 dengan `×16`. `delta = clamp(x - prev, -limit, +limit)`,
`prev = prev + delta`. Jika limit = 0, output menahan nilai sebelumnya.

**EMA.** `state = sat_s16(state + ((x - state) >>> shift))`. `shift=0`
menghasilkan output = input. Default `shift=3` (alpha 1/8).

**WMA.** Empat bobot 4-bit `W0..W3` (masing-masing 0..15), `W0` = sample
terbaru. `num = W0*x[n] + W1*x[n-1] + W2*x[n-2] + W3*x[n-3]`,
`out = num / (W0+W1+W2+W3)` dengan truncating division. Jika total bobot 0,
output = input (bypass, history tetap bergeser). Default bobot 4,3,2,1.

**Alarm.** Empat channel independen: `low_warn`, `high_warn`, `low_crit`,
`high_crit`. Channel high masuk saat `temp >= threshold`, keluar saat
`temp <= threshold - hysteresis`; channel low masuk saat `temp <= threshold`,
keluar saat `temp >= threshold + hysteresis`. Perubahan status (masuk maupun
keluar) harus bertahan `DEBOUNCE_SAMPLES` sample berturut-turut (0 dianggap
1). Saat alarm aktif, latch sticky di-set. `EXCURSION_CNT` dan
`EXCURSION_TIME_MS` bertambah (saturating) setiap sample dengan `ANY_ALARM=1`
(`EXCURSION_TIME_MS` ditambah `SAMPLE_PERIOD`). Men-disable `ALARM_EN`
menghapus status aktif dan counter debounce, tetapi tidak menghapus latch.

**Fault sensor.**
- I2C NACK/timeout di-retry sampai `RETRY_COUNT`, total attempt = retry + 1.
  Kegagalan final men-set flag sticky NACK/timeout, `SAMPLE_VALID=0`,
  `ERROR_CNT++`, dan menahan semua output filter/statistik.
- Range error: raw di luar [-100, +150] °C. `TEMP_RAW` tetap di-update,
  output lain ditahan, flag sticky di-set, `ERROR_CNT++`.
- Stuck: `STUCK_SAMPLES` pembacaan raw identik berturut-turut (sample pertama
  dihitung 1). Saat terpicu: flag sticky, `SAMPLE_VALID=0`, `ERROR_CNT++`,
  pipeline ditahan. Perubahan raw mereset hitungan.

**FIFO.** Depth 16, drop-newest saat penuh dan set `FIFO_OVERFLOW` sticky.
Mode `ALARM_ONLY` hanya mencatat sample dengan minimal satu alarm aktif.
Entry berisi `TEMP_FILTERED`, flags alarm, dan sequence `SAMPLE_CNT[11:0]`.
Read `FIFO_DATA` melakukan pop oldest; FIFO kosong mengembalikan 0.

**Mode kontinu.** `advance_ms(dt)` memajukan waktu simulasi dan memanggil
sample tepat pada batas `SAMPLE_PERIOD` (timestamp transaksi I2C mengikuti
waktu sample). `SAMPLE_START` (W1P) memicu sample manual.

## Model I2C dan Sensor

`TMP102Sensor` mengimplementasikan register pointer 0x00 (temperatur),
0x01 config, 0x02 TLOW, 0x03 THIGH. Temperatur 12-bit signed left-aligned
big-endian, LSB 0.0625 °C. Master melakukan transaksi:

1. Write alamat sensor, byte pointer `0x00`
2. Read 2 byte dari alamat sensor

`I2CBus` menyediakan log transaksi (`bus.transactions`) dan fault injection:
`bus.inject_nack(addr, count)` serta `bus.inject_timeout(addr, count)`.

## Analytics Cold-Chain (Host Software)

`analytics.py` tidak register-mapped; dipakai untuk scoreboard/report:
- `mean_kinetic_temperature(samples_c)`: MKT dengan persamaan Arrhenius
  `ΔH = 83.144 kJ/mol`, `R = 8.3144 J/(mol·K)`, temperatur Kelvin.
- `compute_metrics(...)`: min/max/mean/MKT, waktu in-range, di bawah/atas
  warning, waktu critical, dan persentase excursion.

## Contoh Pemakaian

```python
from golden_model import ColdChainMonitor, I2CBus, Reg, TMP102Sensor, encode_temp
from golden_model import regmap as rm
from golden_model.fixed import c_to_q8_8

bus = I2CBus()
sensor = TMP102Sensor(0x48)
dev = ColdChainMonitor(bus=bus, sensor=sensor)

dev.write_reg(Reg.CTRL, rm.CTRL_ENABLE | rm.CTRL_FILTER_EN |
              rm.CTRL_ALARM_EN | rm.CTRL_MEDIAN_EN | rm.CTRL_EMA_EN |
              rm.CTRL_WMA_EN | rm.CTRL_CAL_EN)
dev.write_reg(Reg.SAMPLE_PERIOD, 1000)
dev.write_reg(Reg.ALARM_CFG, (8 << rm.ALARM_HYST_LSB) | (2 << rm.ALARM_DEBOUNCE_LSB))

sensor.set_temperature_c(4.0)
dev.sample()
sensor.set_temperature_c(20.0)   # spike
dev.sample()
print(dev.get_temperature_c(Reg.TEMP_FILTERED))  # tetap ~4 °C (median menolak spike)
```

## Penggunaan untuk Verifikasi RTL / FPGA / LibreLane

1. Gunakan konstanta di `regmap.py` dan formula di `device.py` sebagai acuan
   perilaku siklus-per-siklus pada testbench (misalnya cocokkan `TEMP_*`,
   `STATUS`, `FIFO_DATA` tiap sample).
2. Feed stimulus suhu yang sama ke model sensor dan DUT; bandingkan register
   hasil baca DUT terhadap `dev.read_reg(...)`.
3. Untuk uji fault, injeksi NACK/timeout/range/stuck ke DUT dan bandingkan
   flag sticky, `ERROR_CNT`, dan holding behavior.
4. Untuk ASIC LibreLane, golden model juga dapat dipakai sebagai referensi
   post-synthesis / gate-level simulation karena semua operasi fixed-point
   sudah eksplisit (tanpa floating-point).
