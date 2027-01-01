# Ketahanan dan penerimaan

[Indeks dan workflow](index.md) · [PRD v1.1](../../plan/workpaces.md) · Satu nomor S per feature. Dependency wajib dan saran integrasi memakai nomor tersebut.

## Slice 8

<a id="s14"></a>

### 14. Pemulihan sumber dan sesi · in-progress

Uji kegagalan pembacaan, descriptor, pembukaan dan hasil tertunda pada tujuan nyata. Hindari runtime asinkron.

**Done when:** Kandidat rusak tidak membuang sesi, retry sah memulihkan sumber dan hasil lama tidak bisa mengambil alih konteks terbaru. Injeksi U hanya memengaruhi permintaan atau pendaftaran yang dituju.

S14 · PRD §4.1, 7.3, 7.4, 7.6 · Wajib S13 · Disarankan S10
SH-02, SH-06, SH-08, SH-11, SH-14, SH-15, SH-16 · AC-06, AC-09, AC-13, AC-14, AC-15, AC-16, AC-18, AC-19, AC-27

- [x] Design it (spec): `/architect Pemulihan sumber dan sesi`
- [ ] Build it: `/develop Pemulihan sumber dan sesi`
   - [ ] Sumber gagal lalu pulih (AC-06, AC-09, AC-14, AC-15, AC-18)
   - [ ] Kegagalan terarah dan penolakan hasil lama (AC-09, AC-13, AC-16, AC-19, AC-27)
   - [ ] Pemulihan terpisah antarkategori (AC-09, AC-14, AC-15, AC-27)
- [ ] Verify it: `/check verify Pemulihan sumber dan sesi`
- [ ] Test it: `/test Pemulihan sumber dan sesi`

Spec [0014](../specs/0014-failure-recovery.md)

## Slice 9

<a id="s15"></a>

### 15. Diagnostik lokal dan kegagalan simpan · in-progress

Pisahkan pesan kegagalan, retensi log dan pemulihan saat keluar dengan sesi hidup. Batasi data pada informasi operasional.

**Done when:** Pesan tetap dapat ditindaklanjuti tanpa status. Berkas terakhir aman, retensi terbatas dan gangguan log tidak menghentikan shell. Modal tetap terjangkau dari Dock dan retry tidak merusak cadangan terakhir.

S15 · PRD §7.5, 7.6, 8.1 · Wajib S10, S12 · Disarankan S14
SH-01, SH-08, SH-09, SH-11, SH-14, SH-19 · AC-09, AC-20, AC-22, AC-24, AC-25, AC-27

- [x] Design it (spec): `/architect Diagnostik lokal dan kegagalan simpan`
- [ ] Build it: `/develop Diagnostik lokal dan kegagalan simpan`
   - [ ] Pesan terpisah dan retensi log (AC-09, AC-20, AC-25, AC-27)
   - [ ] Pemulihan backup dan keputusan keluar dengan sesi (AC-09, AC-20, AC-22, AC-24, AC-25, AC-27)
- [ ] Verify it: `/check verify Diagnostik lokal dan kegagalan simpan`
- [ ] Test it: `/test Diagnostik lokal dan kegagalan simpan`

Spec [0015](../specs/0015-local-diagnostics.md)

## Slice 10

<a id="s16"></a>

### 16. Stabilitas sesi dan aksesibilitas · in-progress

Uji beban pergantian, pembersihan resource dan alur keyboard dengan VoiceOver pada shell lengkap.

**Done when:** Sesudah 1.000 perpindahan hanya dua sesi pernah dibuat. Setelah penghapusan seluruh referensi sesi nol. Alur utama dapat diselesaikan tanpa mouse. Sebelum G09c, kalibrasi membedakan frame terlihat dari input yang sudah diterima. S16 di Gelombang 06 wajib meluluskan G00b sebelum G09c. Catat bukti tiap baris [matriks host](../specs/0001-technical-feasibility/verify.md#g00b).

S16 · PRD §3.1, 4.3, 5.4, 7.4, 8.1, 9.3 · Wajib S14, S15
SH-01, SH-04, SH-06, SH-10, SH-14, SH-17, SH-18 · AC-08, AC-11, AC-12, AC-19, AC-22, AC-23, AC-24, AC-26, AC-28 · Alihan S01 juga mencakup SH-09, SH-12 dan AC-01, AC-03, AC-10, AC-20, AC-21

- [x] Design it (spec): `/architect Stabilitas sesi dan aksesibilitas`
- [ ] Build it: `/develop Stabilitas sesi dan aksesibilitas`
   - [ ] Tren resource dan pelepasan (AC-11, AC-12, AC-19, AC-23, AC-24)
   - [ ] Kalibrasi frame dan input, aksesibilitas dan regresi perangkat (AC-08, AC-19, AC-22, AC-23, AC-24, AC-26, AC-28)
   - [ ] G00b · Ulangi V1–V6 terintegrasi, tuntaskan celah host, tetapkan API serta batas macOS sebelum G09c (AC-01, AC-03, AC-10, AC-20, AC-21, AC-22, AC-26)
- [ ] Verify it: `/check verify Stabilitas sesi dan aksesibilitas`
- [ ] Test it: `/test Stabilitas sesi dan aksesibilitas`

Spec [0016](../specs/0016-stability-accessibility.md)

## Slice 11

<a id="s17"></a>

### 17. Validasi rilis mandiri · in-progress · GA

Validasi bundle bersih, isolasi, operasi luring, regresi, pengukuran dan bukti penerimaan v1.

**Done when:** Seluruh SH, AC dan §8.1 lulus pada profil yang tepat, pengukuran §8.2 ditinjau dan paket bukti §10 lengkap. Bukti AC-02 tersedia per PID R dan U. Hasil waktu memakai alat yang lolos kalibrasi.

S17 · PRD §2, 3, 8.1, 8.2, 9, 10 · Wajib S16 dengan G00b lalu G09c
SH-01 hingga SH-19 · AC-01 hingga AC-28

- [x] Design it (spec): `/architect Validasi rilis mandiri`
- [ ] Build it: `/develop Validasi rilis mandiri`
   - [ ] Kandidat bersih dan mandiri (AC-01, AC-10, AC-25)
   - [ ] Regresi lengkap sesuai profil (AC-01, AC-02, AC-03, AC-04, AC-05, AC-06, AC-07, AC-08, AC-09, AC-11, AC-12, AC-13, AC-14, AC-15, AC-16, AC-17, AC-18, AC-19, AC-20, AC-21, AC-22, AC-23, AC-24, AC-26, AC-27, AC-28)
   - [ ] Kalibrasi, pengukuran respons dan ketahanan (AC-01, AC-05, AC-19, AC-23, AC-24)
   - [ ] Bukti penerimaan dan petunjuk lokal (AC-01, AC-10, AC-11, AC-20, AC-25, AC-26, AC-28)
- [ ] Verify it: `/check verify Validasi rilis mandiri`
- [ ] Test it: `/test Validasi rilis mandiri`
- [ ] Review it (fresh model): `/check review Validasi rilis mandiri`
- [ ] Document it: `/document Validasi rilis mandiri`

Spec [0017](../specs/0017-release-validation/index.md)
