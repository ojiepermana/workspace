# Rencana tujuh gelombang Blood Workspace Shell v1

[Prompt koordinasi untuk Codex](workflow-prompts.md#prompt-utama) membuka satu sesi per gelombang. Sesi gelombang membuat commit lokal. Parent memeriksa hasil dan melakukan push sebelum melanjutkan.

**Mulai dari Gelombang 1, S01 T2.** [Eksperimen S01](../experiments/s01/README.md) berhasil membuka jendela secara luring pada satu Mac. Uji menu V5 gagal. V2, V3, V4 dan V6 masih terhalang. **G00 belum lulus sehingga S02 belum bisa dimulai.** [Progres dan titik lanjut](development-progress.md#resume-point) mencatat posisi terbaru.

## Peta gelombang

Rencana ini mengelompokkan [17 scope](../docs/scope/index.md) berdasarkan hasil yang bisa diuji. [Urutan kerja](development-order.md) dan tahap [PRD §10](workpaces.md) tetap berlaku. Kode G menandai syarat kelulusan tiap scope.

| Gelombang | Tahap PRD | Scope | Jam aktif | Hari kerja | Hasil yang diperiksa |
| --- | --- | --- | ---: | --- | --- |
| [1. Kelayakan native](#gelombang-1) | 00 | S01 | 60 | 1 s.d. 10 | G00 · Bukti untuk memilih API Blood UI dan batas dukungan macOS |
| [2. Fondasi proyek](#gelombang-2) | 01, 02 | S02 s.d. S04 | 72 | 11 s.d. 22 | G02 · Dua bundle mandiri dan aturan sesi serta navigasi yang teruji tanpa UI |
| [3. Shell yang bisa digunakan](#gelombang-3) | 03, 04, 05 | S05 s.d. S08 | 120 | 23 s.d. 42 | G05 · Pengguna bisa membuka kedua panel dan kembali dengan keyboard |
| [4. Preferensi dan pemulihan](#gelombang-4) | 06 | S09, S10 | 66 | 43 s.d. 53 | G06b · Pilihan dan geometri jendela pulih saat aplikasi dibuka lagi |
| [5. Daftar dan sesi uji](#gelombang-5) | 07, 08 | S11 s.d. S13 | 108 | 54 s.d. 71 | G08b · ID baru berfungsi setelah build dan dua tata letak bisa bergantian |
| [6. Ketahanan dan aksesibilitas](#gelombang-6) | 09 | S14 s.d. S16 | 96 | 72 s.d. 87 | G09c · Pemulihan, beban, VoiceOver dan alat ukur terverifikasi |
| [7. Penerimaan v1](#gelombang-7) | 10 | S17 | 42 | 88 s.d. 94 | G10 · Bukti lengkap untuk keputusan rilis |

[Estimasi Realistic](development-timeline.md#realistic) memakai satu pengembang, 6 jam efektif per hari dan 5 hari per minggu. Total sejak awal S01 adalah **564 jam aktif** atau 94 hari kerja. Cadangan 24 jam membawa proyeksi ke **98 hari kerja**. Waktu tunggu perangkat, operator dan perbaikan Blood UI berada di luar hitungan. Jam aktual S01 belum diukur.

**Batas v1.** Logika memakai Bloodlang dan seluruh antarmuka native memakai Blood UI. R (rilis) membuka daftar kosong secara luring. U (uji) memakai inti dan navigasi yang sama dengan simulasi di memori. Pemasangan dan eksekusi Mini App serta distribusi publik berada di luar rencana.

## Pekerjaan yang bisa berjalan paralel

Nomor gelombang mengikuti jadwal satu pengembang. Jika ada kapasitas tambahan, [dependensi wajib tiap scope](development-order.md#dependency-dan-milestone) menentukan kapan pekerjaan bisa dimulai.

| Setelah | Bisa berjalan bersamaan | Titik pertemuan |
| --- | --- | --- |
| S04 | S05 untuk jendela dan S06 untuk kontrol | S07 membutuhkan keduanya. S08 menyusul setelah S07. |
| S08 | Gelombang 4 (S09 → S10) dan Gelombang 5 (S11 → S12 → S13) | S10 juga memakai S05. S15 membutuhkan S10 dan S12. |
| S12 | S13 → S14 bisa dimulai langsung. S15 bisa berjalan bersamaan jika S10 sudah selesai. | S16 membutuhkan S14 dan S15. S17 menunggu G09c. |

## Pelaksanaan dan bukti

Tautan S membuka daftar pekerjaan di scope. Nomor empat digit membuka bagian *Build plan* pada spesifikasi. Gelombang selesai ketika seluruh scope di dalamnya lulus.

S01 sampai S16 mengikuti alur Beta (implementasi, verifikasi dan pengujian). S17 mengikuti alur GA dengan tambahan review dan dokumentasi. Setiap tahap mengulang regresi yang sudah bisa dijalankan, termasuk [skenario RC1 sampai RC6](development-progress.md#review-rc) yang relevan. Hasil per profil masuk ke [matriks bukti](requirements-traceability.md) dan [catatan progres](development-progress.md#tracking).

<a id="gelombang-1"></a>
### 1. Kelayakan native

[S01](../docs/scope/foundation.md#s01) · [0001](../docs/specs/0001-technical-feasibility/index.md#build-plan) · [Protokol G00](../docs/specs/0001-technical-feasibility/verify.md)

T1 sudah memiliki bukti V1 pada Blood 0.0.23. Untuk melanjutkan percobaan, siapkan Mac arm64, operator, dua layar termasuk Retina dan VoiceOver.

1. **T2, V2 dan V3.** Periksa apakah jendela yang sama kembali aktif melalui Dock setelah disembunyikan atau diminimalkan. Ulangi setelah Mac bangun dari mode tidur. Simulasikan gagal simpan saat menekan Cmd+Q dengan jendela diminimalkan. Klik Dock saat dialog menunggu keputusan. Uji Coba Lagi dan Keluar Tanpa Menyimpan lewat keyboard dalam proses terpisah. Pastikan sumber daya dilepas sekali setelah keputusan akhir.
2. **T3, V4.** Rekam posisi tanpa mengubah ukuran, perpindahan layar, fullscreen dan pemulihan setelah monitor dilepas.
3. **T4, V5 dan V6.** Verifikasi lima menu berbahasa Indonesia, perilaku Edit, fokus, VoiceOver, perubahan tema dan Reduce Motion saat aplikasi berjalan.
4. **T5, G00.** Lengkapi bukti V1 sampai V6, pilih jalur API yang terbukti dan catat minimum macOS terpisah dari versi tertua yang diuji. Tinjau kembali S02, S05, S06, S08, S10 dan [estimasi sesudah G00](development-timeline.md#revisi-sesudah-g00).

Jika perilaku wajib masih gagal, G00 tetap tertahan. Catat keterbatasan dan usulkan perbaikan pada Blood UI sebelum mengganti pendekatan. Ulangi pengujian yang terdampak sesuai [aturan proyek](../AGENTS.md).

<a id="gelombang-2"></a>
### 2. Fondasi proyek

Setelah G00 lulus, pemilik produk mengonfirmasi domain penerbit untuk identitas permanen di S02.

1. [S02](../docs/scope/foundation.md#s02) · [0002](../docs/specs/0002-project-foundation/index.md#build-plan) · **G01a**. Bangun ulang R dan U dari sumber bersih. Buka kedua bundle arm64 di luar direktori proyek dan buktikan identitas serta profilnya terpisah.
2. [S03](../docs/scope/foundation.md#s03) · [0003](../docs/specs/0003-local-build-checks.md#build-plan) · **G01b**. Jalankan `/audit` pada proyek S02. Ulangi pemeriksaan dari lokasi kedua dan buktikan dependensi terlarang serta pencampuran profil terdeteksi.
3. [S04](../docs/scope/foundation.md#s04) · [0004](../docs/specs/0004-shell-domain-contracts/index.md#build-plan) · **G02**. Uji identitas, tujuan, panel dan sesi tanpa jendela. Pemutaran ulang menghasilkan transisi yang sama. Klik dan aksi lama ditolak sebelum mengubah keadaan.

<a id="gelombang-3"></a>
### 3. Shell yang bisa digunakan

**Demo pertama pada S07, hari kerja 35.** Dari Beranda kosong, pengguna membuka Tambah Aplikasi melalui tombol konten atau + di MiniDock, lalu kembali ke pemicu asal. S08 memperluas Navigator yang sama ke Pengaturan dan menu.

1. [S05](../docs/scope/shell.md#s05) · [0005](../docs/specs/0005-window-lifecycle.md#build-plan) · **G03**. Buktikan satu jendela saat dibuka ulang. Tombol merah, Cmd+W dan Cmd+Q memakai satu prosedur keluar. Dock bisa memfokuskan dialog yang menunggu keputusan.
2. [S06](../docs/scope/shell.md#s06) · [0006](../docs/specs/0006-visual-controls.md#build-plan) · **G04a**. Verifikasi kontrol Blood UI pada ukuran minimum, Retina dan kedua tema. Fokus berbeda dari pilihan aktif dan Reduce Motion dihormati.
3. [S07](../docs/scope/shell.md#s07) · [0007](../docs/specs/0007-empty-home.md#build-plan) · **G04b**. Uji AC-01 dan AC-02. Dua pemicu dikombinasikan dengan Esc dan Kembali menghasilkan [empat jejak per profil](../docs/specs/0017-release-validation/verify.md#rc5) tanpa upaya jaringan.
4. [S08](../docs/scope/shell.md#s08) · [0008](../docs/specs/0008-navigation-input/index.md#build-plan) · **G05**. Uji lima menu, pintasan, Edit dan Tab dua arah. Satu Esc menutup satu panel. Tiap input memicu paling banyak satu aksi. Perubahan bilah status langsung terlihat selama sesi.

<a id="gelombang-4"></a>
### 4. Preferensi dan pemulihan

**Demo dua peluncuran.** Sembunyikan bilah status dan pindahkan jendela. Buka ulang untuk memeriksa posisi dan pilihan, lalu ubah ukuran dan buka ulang lagi. Keduanya dimulai dari Beranda tanpa panel atau sesi lama.

1. [S09](../docs/scope/preferences.md#s09) · [0009](../docs/specs/0009-local-preferences/index.md#build-plan) · **G06a**. Simpan preferensi secara atomik. Bandingkan hash berkas yang dilindungi saat memakai versi asing atau mode sementara. Cadangan terakhir harus bertahan setelah dua kegagalan `SyncDir` dengan peluncuran ulang di antaranya.
2. [S10](../docs/scope/preferences.md#s10) · [0010](../docs/specs/0010-window-restoration.md#build-plan) · **G06b**. Uji AC-03 dan AC-21 termasuk fullscreen dan monitor yang dilepas. Saat gagal simpan, kedua pilihan keluar bisa dijangkau dengan keyboard. S15 mengulangi kasus ini dengan sesi aktif.

<a id="gelombang-5"></a>
### 5. Daftar dan sesi uji

**Bukti modularitas pada S12, hari kerja 67.** Satu proses U dapat menerima ID baru setelah build tanpa mengubah kode inti, membangun ulang atau memulai ulang aplikasi.

1. [S11](../docs/scope/integration.md#s11) · [0011](../docs/specs/0011-app-source-snapshots/index.md#build-plan) · **G07**. Uji daftar berisi 0, 1, 8, 30 dan 100 entri. Hanya hasil pembacaan yang valid dan terkini boleh mengubah daftar. Keyboard menjangkau semua ikon. Perubahan urutan menjaga fokus berdasarkan ID dan tidak membuka sesi otomatis.
2. [S12](../docs/scope/integration.md#s12) · [0012](../docs/specs/0012-generic-sessions/index.md#build-plan) · **G08a**. Ikuti [protokol AC-11](../docs/specs/0012-generic-sessions/index.md#protokol-utama-ac-11). Buat ID C setelah A dan B dibuka. Buka C lewat keyboard, edit nilainya, lalu pindah ke A dan B. Ubah nama dan urutan C saat tersembunyi. Saat kembali, nilai dan fokus C pulih. Saat C dihapus, sesinya dilepas sekali dan nilai A serta B tetap utuh. Simpan ID C, PID, checksum dan hasil inspeksi komponen inti.
3. [S13](../docs/scope/integration.md#s13) · [0013](../docs/specs/0013-contextual-composition.md#build-plan) · **G08b**. Bandingkan dua tata letak dari penyedia yang sama pada ukuran minimum dan saat bilah status tersembunyi. AC-28 memastikan ruang, aksi dan fokus lama hilang. Tandai tangkapan layar U sebagai simulasi.

<a id="gelombang-6"></a>
### 6. Ketahanan dan aksesibilitas

**Demo pemulihan.** Saat pembaruan daftar, pembukaan tampilan dan penyimpanan bermasalah, tiap pesan tetap bisa ditindaklanjuti meski bilah status tersembunyi. Pemulihan satu masalah menjaga konteks dan pesan lain.

1. [S14](../docs/scope/quality.md#s14) · [0014](../docs/specs/0014-failure-recovery.md#build-plan) · **G09a**. Uji daftar rusak, kegagalan pembukaan dan hasil terlambat. Daftar tepercaya dan sesi tetap utuh. Hasil lama tidak merebut fokus dari tujuan terbaru.
2. [S15](../docs/scope/quality.md#s15) · [0015](../docs/specs/0015-local-diagnostics.md#build-plan) · **G09b**. Uji retensi log, isolasi profil dan kegagalan penulisan. Ulangi keputusan keluar dengan sesi aktif dan tersembunyi. Periksa cadangan dan pelepasan tepat sekali.
3. [S16](../docs/scope/quality.md#s16) · [0016](../docs/specs/0016-stability-accessibility.md#build-plan) · **G09c**. Gabungkan kasus S14 dan S15. Setelah 1.000 perpindahan hanya dua sesi pernah dibuat. Penghapusan seluruh entri menyisakan nol referensi sesi. Uji keyboard dan VoiceOver di R serta U, lalu [kalibrasikan pengukuran tampilan dan penerimaan input](../docs/specs/0017-release-validation/verify.md#rc6).

<a id="gelombang-7"></a>
### 7. Penerimaan v1

[S17](../docs/scope/quality.md#s17) · [0017](../docs/specs/0017-release-validation/index.md#build-plan) · [Protokol G10](../docs/specs/0017-release-validation/verify.md)

1. Setelah G09c, bangun pasangan R dan U dari sumber bersih dan catat identitas keduanya. Periksa kemandirian R, isolasi profil dan kesamaan inti.
2. Ulangi seluruh regresi sesuai profil. Sertakan delapan jejak AC-02, ID C baru untuk AC-11 di U dan bukti AC-25 di R. Kriteria R/U memerlukan hasil terpisah.
3. Ulangi kalibrasi dan ukur waktu mulai, perpindahan, CPU, memori dan ketahanan. Siapkan 8 jam pengamatan pasif U tanpa putus, terpisah dari jam kerja aktif.
4. Lengkapi review dan dokumentasi GA, petunjuk build, uji, peluncuran dan pemulihan, serta gambar Beranda, Pengaturan dan dua tata letak simulasi.

**G10** memerlukan kelulusan 19 persyaratan fungsional, 28 skenario penerimaan dan seluruh §8.1. Lima metrik §8.2 harus diukur dan ditinjau. Setiap penyimpangan memerlukan keputusan, dampak dan penanggung jawab. Bila kandidat berubah, tetapkan ulang pasangan akhir dan ulangi regresi lengkap sebelum mengambil keputusan.
