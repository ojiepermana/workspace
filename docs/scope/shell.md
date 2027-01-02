# Jendela dan alur shell

[Indeks dan workflow](index.md) · [PRD v1.1](../../plan/workpaces.md) · Satu nomor S per feature. Dependency wajib dan saran integrasi memakai nomor tersebut.

## Foundation

<a id="s05"></a>

### 5. Siklus jendela tunggal · done

Hubungkan satu jendela native dengan perintah proses, geometri normal dan izin input. Penyimpanan menyusul.

**Done when:** Buka ulang, Dock, hide, minimize, fullscreen, sleep dan wake menjaga konteks. Ketiga aksi keluar melalui satu prosedur. Saat keluar menunggu keputusan, Dock dapat memfokuskan modal di jendela yang sama. Di G03, buktikan reducer dan adapter dengan urutan hide, minimize, sleep dan wake terkendali, uji positif serta negatif dan regresi native lokal yang tersedia. Bukti fisik dan integrasi lintas host wajib di S16 G00b. [G03](../../plan/development-waves/S05/final-report.md)

S05 · PRD §3.1, 4.3, 5.1, 7.5 · Wajib S04  
SH-01, SH-06, SH-09, SH-17 · AC-01, AC-03, AC-19, AC-20, AC-21, AC-22

- [x] Design it (spec): `/architect Siklus jendela tunggal`
- [x] Build it: `/develop Siklus jendela tunggal`
   - [x] Satu jendela dan izin interaksi (AC-01, AC-19, AC-22)
   - [x] Frame normal, modal terjangkau dan keluar sekali (AC-03, AC-20, AC-21, AC-22)
- [x] Verify it: `/check verify Siklus jendela tunggal`
- [x] Test it: `/test Siklus jendela tunggal`

Spec [0005](../specs/0005-window-lifecycle.md)

<a id="s06"></a>

### 6. Token visual dan kontrol dasar · done

Satukan gaya, bahasa, tema dan perilaku kontrol shell. Batasi pada komponen bersama.

**Done when:** Kontrol terbaca dalam dua tema di Retina dan ukuran minimum. Fokus berbeda dari pilihan dan Reduce Motion dihormati. Di G04a, simulasi tema, skala, fokus, semantik dan pengaturan gerak dengan uji kontrak serta pemeriksaan native lokal. Matriks fisik V5 dan V6 termasuk VoiceOver lengkap wajib di S16 G00b. [G04a](../../plan/development-waves/S06/final-report.md)

S06 · PRD §5.1, 5.2, 5.3, 5.4, 8.1 · Wajib S04 · Disarankan S05  
SH-03, SH-10, SH-16, SH-18 · AC-02, AC-08, AC-26, AC-28

- [x] Design it (spec): `/architect Token visual dan kontrol dasar`
- [x] Build it: `/develop Token visual dan kontrol dasar`
   - [x] Token dan kamus Indonesia (AC-02, AC-26)
   - [x] Kontrol adaptif dan fokus terbaca (AC-08, AC-26, AC-28)
- [x] Verify it: `/check verify Token visual dan kontrol dasar`
- [x] Test it: `/test Token visual dan kontrol dasar`

Spec [0006](../specs/0006-visual-controls.md)

## Slice 1

<a id="s07"></a>

### 7. Beranda kosong dan Tambah Aplikasi · done

Hubungkan sumber kosong rilis ke MiniDock, toolbar, ContentHost dan status. Gunakan Navigator untuk perjalanan pertama dari dua pemicu hingga kembali.

**Done when:** Profil baru membuka Workspace kosong secara luring. Kedua pemicu menampilkan pesan yang sama dan mengembalikan fokus asal. Kedua jalur bebas upaya jaringan pada R dan U. [G04b](../../plan/development-waves/S07/final-report.md)

S07 · PRD §2, 4.1, 4.4, 5.1, 5.2, 7.3 · Wajib S05, S06  
SH-02, SH-03, SH-05, SH-10, SH-12, SH-16, SH-18 · AC-01, AC-02, AC-04, AC-17, AC-18, AC-25, AC-26

- [x] Design it (spec): `/architect Beranda kosong dan Tambah Aplikasi`
- [x] Build it: `/develop Beranda kosong dan Tambah Aplikasi`
   - [x] Beranda lokal melalui inti bersama (AC-01, AC-04, AC-18, AC-25, AC-26)
   - [x] Panel dari kedua pemicu dan kembali tanpa jaringan pada R dan U (AC-02, AC-17, AC-26)
- [x] Verify it: `/check verify Beranda kosong dan Tambah Aplikasi`
- [x] Test it: `/test Beranda kosong dan Tambah Aplikasi`

Spec [0007](../specs/0007-empty-home.md)

## Slice 2

<a id="s08"></a>

### 8. Navigasi, menu dan fokus · done

Lengkapi panel Pengaturan, menu lokal, prioritas input dan fokus. Perubahan bilah status berlaku langsung dalam sesi.

**Done when:** Satu panel dapat diganti dan ditutup sekali. Menu dan pintasan menjalankan aksi yang sama. Kontrol tersembunyi tidak menerima input. Aktivasi yang berasal dari pendaftaran lama tidak dapat membuka kembali ID yang sama. Di G05, uji implementasi menu, routing kelima kelompok, Edit dan pintasan per aksi dengan event terkendali serta regresi host lokal yang tersedia. Pemasangan host terintegrasi V5 dan koreksi pin menjadi syarat S16 G00b. [G05](../../plan/development-waves/S08/final-report.md)

S08 · PRD §4.1, 4.2, 4.3, 4.4, 5.4, 7.1 · Wajib S07  
SH-01, SH-05, SH-06, SH-10, SH-15, SH-16, SH-18 · AC-02, AC-03, AC-05, AC-07, AC-13, AC-17, AC-19, AC-22, AC-26, AC-28

- [x] Design it (spec): `/architect Navigasi, menu dan fokus`
- [x] Build it: `/develop Navigasi, menu dan fokus`
   - [x] Panel, asal tunggal dan penolakan klik usang (AC-02, AC-03, AC-05, AC-07, AC-13, AC-17, AC-28)
   - [x] Menu native serta perute input (AC-02, AC-17, AC-19, AC-22, AC-26, AC-28)
- [x] Verify it: `/check verify Navigasi, menu dan fokus`
- [x] Test it: `/test Navigasi, menu dan fokus`

Spec [0008](../specs/0008-navigation-input/index.md)

## Bukti implementasi sebelum G00b

Gelombang 02 sampai 05 tetap menjalankan build, pemeriksaan statis, uji logika, integrasi dan regresi native lokal sesuai scope. Pemilik adapter membuktikan jalur yang dipakai atau menahan gate lokal yang gagal. Laporkan bukti dan batas versi ke S16. Hanya pengulangan matriks host lengkap dan keputusan akhir yang dijadwalkan di G00b.

| Gate | Bukti yang wajib di scope pemilik | Bukti host yang harus kembali di S16 |
|---|---|---|
| S05 G03 | Reopen dan fokus pada handle yang sama. Simulasikan hide, minimize, bangun, tahan input dan keluar. Uji ulang RC1 lokal dan ketiga pemicu dengan modal tunggal | V2 dan V3, kirim input saat tersembunyi secara aman, wake nyata, Dock dan urutan modal lengkap |
| S06 G04a | Tes kontrak kontrol termasuk dua tema, skala dan Reduce Motion dengan event terarah | V5 ruang host dan V6 VoiceOver, tema serta perubahan gerak langsung |
| S08 G05 | Implementasikan lima deklarasi menu Indonesia, pengiriman aksi, Edit dan pintasan satu kali di adapter. Jalankan uji native lokal yang tersedia | Pemasangan menu di host lengkap, perbaikan V5 gagal dan ulang kontrol aksesibilitas |
| S10 G06b | Dua peluncuran dan fixture untuk frame, drag, perubahan layar, skala, wake dan pemulihan profil | V4 dua layar fisik, drag tanpa resize, perpindahan, fullscreen serta cabut monitor pada produk |

Catat kasus perangkat yang memerlukan host sebagai Tertahan dengan pemilik, alasan, artefak lokal dan rencana ulang. S01, scope pemilik dan S16 menguji lapisan berbeda. Bila perbaikan host diperlukan, usulkan pada Blood UI, pertahankan adapter yang bisa diganti dan uji ulang pada pin hasil koreksi. Bukti integrasi tetap terbuka sampai G00b.

Batas adapter S01 berlaku sementara sejak G00a.
