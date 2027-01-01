# Fondasi teknis dan kontrak

[Indeks dan workflow](index.md) · [PRD v1.1](../../plan/workpaces.md) · Satu nomor S per feature. Dependency wajib dan saran integrasi memakai nomor tersebut.

## Foundation

<a id="s01"></a>

### 1. Kelayakan teknis Blood Native UI · done

G00a pada Gelombang 01 membuktikan pin, bundle arm64 luring dan jalur simpan serta keluar pada satu jendela. Lingkup native penuh pada [G00b S16](quality.md#s16) tetap wajib.

**Done when:** V1 diadopsi. S01 membuktikan bagian teknis AC-01, AC-10, AC-20 dan AC-22. AC-03, AC-21 serta AC-26 berada di S16 G00b bersama seluruh verifikasi terintegrasi. Bukti F menunjukkan tiga pemicu keluar, simpan normal dan gagal, dua keputusan, RC1 dan satu pelepasan. Batas API, mitigasi, validasi serta rollback tercatat. [G00a lulus](../../plan/development-waves/S01/final-report.md). S02 menunggu serah terima Parent.

S01 · PRD §3, 3.1, 4.3, 5.4, 7.5 · Wajib ∅  
SH-01, SH-09, SH-10, SH-12, SH-18 · AC-01, AC-10, AC-20, AC-22

- [x] Design it (spec): `/architect Kelayakan teknis Blood Native UI`
- [x] Build it: `/develop Kelayakan teknis Blood Native UI`
   - [x] Jendela arm64 dan bundle mandiri (AC-01, AC-10) · [Bukti V1](../../experiments/s01/README.md)
   - [x] Buktikan simpan normal, gagal dan RC1 pada F. Catat batas adapter dan cara memulihkan pin (AC-20, AC-22) · [bukti F](../../experiments/s01/README.md#bukti-native-f)
- [x] Verify it: `/check verify Kelayakan teknis Blood Native UI`
- [x] Test it: `/test Kelayakan teknis Blood Native UI`

Spec [0001](../specs/0001-technical-feasibility/index.md)

<a id="s02"></a>

### 2. Fondasi proyek dan bundle · done

Siapkan proyek mandiri dengan dua identitas dan satu inti. O02 disetujui. R `io.github.ojiepermana.workspace` dan U `io.github.ojiepermana.workspace.test`. S02 tetap wajib membuktikan keunikan terhadap PoC serta isolasi metadata dan profil sebelum digunakan. Hanya build uji dapat menerima simulasi.

**Done when:** Kedua bundle arm64 dapat dibuka dari luar checkout dengan profil terpisah dan resep build yang dapat diulang. [G01a](../../plan/development-waves/S02/final-report.md)

S02 · PRD §2, 3, 7.5, 8.1 · Wajib S01  
SH-12, SH-19 · AC-01, AC-10, AC-25

- [x] Decide the stack (spec): `/architect Fondasi proyek dan bundle`
- [x] Build it: `/develop Fondasi proyek dan bundle`
   - [x] Bundle rilis dari pin tervalidasi (AC-01, AC-10)
   - [x] Profil terpisah dan build bersih berulang (AC-01, AC-10, AC-25)
- [x] Verify it: `/check verify Fondasi proyek dan bundle`
- [x] Test it: `/test Fondasi proyek dan bundle`

Spec [0002](../specs/0002-project-foundation/index.md)

<a id="s03"></a>

### 3. Standar kode dan pemeriksaan lokal · done

Turunkan konvensi dan pemeriksaan dari proyek nyata. Batasi pada alur Blood yang dibutuhkan shell.

**Done when:** Aturan proyek dapat dibaca dan pemeriksaan lokal mendeteksi dependensi terlarang tanpa mencampur profil. [G01b](../../plan/development-waves/S03/final-report.md)

S03 · PRD §2, 3, 8.1, 10 · Wajib S02  
SH-12, SH-19 · AC-10, AC-25

- [x] Design it (spec): `/architect Standar kode dan pemeriksaan lokal`
- [x] Catat konvensi dan alat: `/audit`
- [x] Build it: `/develop tooling`
   - [x] Konvensi dari scaffold (AC-10)
   - [x] Pemeriksaan dua profil dan kontrol negatif (AC-10, AC-25)
- [x] Verify it: `/check verify Standar kode dan pemeriksaan lokal`
- [x] Test it: `/test Standar kode dan pemeriksaan lokal`

Spec [0003](../specs/0003-local-build-checks.md)

<a id="s04"></a>

### 4. Kontrak domain dan kepemilikan state · done

Tetapkan identitas, tujuan, data dan transisi bersama. Uji tanpa jendela dan tanpa nilai bisnis.

**Done when:** Aturan identitas dan transisi menolak peristiwa usang dan melindungi sesi pada daftar tidak tepercaya. Klik lama dan aksi dari susunan yang sudah diganti ditolak sebelum state berubah. [G02](../../plan/development-waves/S04/final-report.md)

S04 · PRD §4.4, 5.1, 7.1, 7.2, 7.3, 7.4, 7.5 · Wajib S03  
SH-02, SH-03, SH-04, SH-05, SH-06, SH-07, SH-08, SH-09, SH-11, SH-13, SH-14, SH-15, SH-16, SH-17 · AC-04, AC-05, AC-06, AC-07, AC-09, AC-11, AC-12, AC-13, AC-14, AC-15, AC-16, AC-17, AC-18, AC-19, AC-23, AC-24, AC-27, AC-28

- [x] Design it (spec): `/architect Kontrak domain dan kepemilikan state`
- [x] Build it: `/develop Kontrak domain dan kepemilikan state`
   - [x] Data dan identitas tervalidasi (AC-04, AC-06, AC-11, AC-14, AC-15)
   - [x] Tujuan dan komposisi konsisten (AC-05, AC-07, AC-17, AC-18, AC-28)
   - [x] Sesi, masa berlaku aksi dan efek deterministik (AC-04, AC-09, AC-11, AC-12, AC-13, AC-14, AC-16, AC-19, AC-23, AC-24, AC-27)
- [x] Verify it: `/check verify Kontrak domain dan kepemilikan state`
- [x] Test it: `/test Kontrak domain dan kepemilikan state`

Spec [0004](../specs/0004-shell-domain-contracts/index.md)
