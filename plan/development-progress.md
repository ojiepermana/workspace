# Progres Blood Workspace Shell

[PRD v1.1](workpaces.md) · [Indeks scope](../docs/scope/index.md) · [Urutan utama](development-order.md) · [Estimasi](development-timeline.md) · [Keterlacakan](requirements-traceability.md)

## Status proyek

| Indikator | Posisi terakhir |
|---|---|
| Planning | 17 desain dikonfirmasi. Spesifikasi 0001 sampai 0010 Accepted dan 7 sisanya Proposed |
| Current phase | Tahap 06 di Gelombang 04 |
| Current scope | S10 lulus [G06b](development-waves/S10/final-report.md) lokal |
| Next recommended scope | Parent memeriksa rentang commit lokal Gelombang 04 |
| Completed scope | 10 dari 17 |
| Remaining scope | 7, S11 sampai S17 |
| Blocked scope | V5 gagal di probe. G00b pada S16 menahan G09c dan S17 |
| Overall development progress | **58,82%** · 10 dari 17 scope selesai. G00b tetap pada S16 |
| Proyeksi | Realistic bersyarat 564 jam aktif dan 24 jam cadangan, 98 hari kerja. Waktu tunggu perangkat dan perbaikan host di luar estimasi |

## Tracking

Planning Status mengikuti status scope dan spec. Kotak desain menunjukkan keputusan yang sudah disetujui. Review Status menyatakan review perubahan implementasi.

| Order | Scope ID | Scope Name | Spec Reference | Planning Status | Development Status | Review Status | Verification Status | Testing Status | Progress | Blocker | Last Updated | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 01 | [S01](../docs/scope/foundation.md#s01) | Kelayakan teknis Blood Native UI | [0001](../docs/specs/0001-technical-feasibility/index.md) | done · Accepted | Selesai | Selesai | Lulus | Lulus | 100% | ∅ | 2027-01-01 | [G00a](development-waves/S01/final-report.md) · [review](development-waves/S01/review-report.md) · [uji](development-waves/S01/test-report.md). Jam aktual belum diukur |
| 02 | [S02](../docs/scope/foundation.md#s02) | Fondasi proyek dan bundle | [0002](../docs/specs/0002-project-foundation/index.md) | done · Accepted | Selesai | Selesai | Lulus | Lulus | 100% | ∅ | 2027-01-01 | [G01a](development-waves/S02/final-report.md) · [review](development-waves/S02/review-report.md) · [uji](development-waves/S02/test-report.md). Dua kontrol regresi tertutup |
| 03 | [S03](../docs/scope/foundation.md#s03) | Standar kode dan pemeriksaan lokal | [0003](../docs/specs/0003-local-build-checks.md) | done · Accepted | Selesai | Selesai | Lulus | Lulus | 100% | ∅ | 2027-01-01 | [G01b](development-waves/S03/final-report.md) · [review](development-waves/S03/review-report.md) · [uji](development-waves/S03/test-report.md). Dua temuan ditutup |
| 04 | [S04](../docs/scope/foundation.md#s04) | Kontrak domain dan kepemilikan state | [0004](../docs/specs/0004-shell-domain-contracts/index.md) | done · Accepted | Selesai | Selesai | Lulus | Lulus | 100% | ∅ | 2027-01-01 | [G02](development-waves/S04/final-report.md) · [review](development-waves/S04/review-report.md) · [uji](development-waves/S04/test-report.md). Domain tanpa layar |
| 05 | [S05](../docs/scope/shell.md#s05) | Siklus jendela tunggal | [0005](../docs/specs/0005-window-lifecycle.md) | done · Accepted | Selesai | Selesai | Lulus | Lulus | 100% | ∅ | 2027-01-01 | [G03](development-waves/S05/final-report.md) · [review](development-waves/S05/review-report.md) · [uji](development-waves/S05/test-report.md). AC-01, AC-03, AC-19 sampai AC-22 pada kontrak jendela dan RC1, 53/53 per profil |
| 06 | [S06](../docs/scope/shell.md#s06) | Token visual dan kontrol dasar | [0006](../docs/specs/0006-visual-controls.md) | done · Accepted | Selesai | Selesai | Lulus | Lulus | 100% | ∅ | 2027-01-01 | [G04a](development-waves/S06/final-report.md) · [review](development-waves/S06/review-report.md) · [uji](development-waves/S06/test-report.md). AC-02, AC-08, AC-26 dan AC-28 pada kontrol, dua tema, dua skala, dua ukuran dan 58/58 per profil |
| 07 | [S07](../docs/scope/shell.md#s07) | Beranda kosong dan Tambah Aplikasi | [0007](../docs/specs/0007-empty-home.md) | done · Accepted | Selesai | Selesai | Lulus | Lulus | 100% | ∅ | 2027-01-02 | [G04b](development-waves/S07/final-report.md) · [review](development-waves/S07/review-report.md) · [uji](development-waves/S07/test-report.md). AC-01 dan AC-02, 8/8 jejak RC5 terkalibrasi tanpa upaya jaringan, 63/63 per profil |
| 08 | [S08](../docs/scope/shell.md#s08) | Navigasi, menu dan fokus | [0008](../docs/specs/0008-navigation-input/index.md) | done · Accepted | Selesai | Selesai | Lulus | Lulus | 100% | ∅ | 2027-01-02 | [G05](development-waves/S08/final-report.md) · [review](development-waves/S08/review-report.md) · [uji](development-waves/S08/test-report.md). AC-17, AC-19 dan RC2, lima menu pada adapter, regresi native Pengaturan R/U dan 71/71 per profil. V5 tetap gagal pada pin |
| 09 | [S09](../docs/scope/preferences.md#s09) | Preferensi lokal dan perlindungan berkas | [0009](../docs/specs/0009-local-preferences/index.md) | done · Accepted | Selesai | Selesai | Lulus | Lulus | 100% | ∅ | 2027-01-02 | [G06a](development-waves/S09/final-report.md) · [review](development-waves/S09/review-report.md) · [uji](development-waves/S09/test-report.md). AC-03, AC-09, AC-20, AC-25 dan RC3, 75/75 per profil, dua kegagalan SyncDir dan arsip terverifikasi |
| 10 | [S10](../docs/scope/preferences.md#s10) | Pemulihan jendela dan keluar aman | [0010](../docs/specs/0010-window-restoration.md) | done · Accepted | Selesai | Selesai | Lulus | Lulus | 100% | ∅ | 2027-01-02 | [G06b](development-waves/S10/final-report.md) · [review](development-waves/S10/review-report.md) · [uji](development-waves/S10/test-report.md). AC-03, AC-20, AC-21, AC-22, AC-24 dan RC1 lokal. R dan U 85/85, dua pembukaan ulang, frame stabil saat fullscreen dan kedua pilihan keyboard |
| 11 | [S11](../docs/scope/integration.md#s11) | Snapshot AppSource dan MiniDock dinamis | [0011](../docs/specs/0011-app-source-snapshots/index.md) | in-progress · Proposed | Belum dimulai | Belum dimulai | Belum diuji | Belum diuji | 0% | Tidak ada | 2026-12-31 | G07 · daftar dinamis tepercaya · RC4 |
| 12 | [S12](../docs/scope/integration.md#s12) | Sesi generik dan bukti AC-11 | [0012](../docs/specs/0012-generic-sessions/index.md) | in-progress · Proposed | Belum dimulai | Belum dimulai | Belum diuji | Belum diuji | 0% | Tidak ada | 2026-12-31 | Bukti utama AC-11 · RC2, RC4 |
| 13 | [S13](../docs/scope/integration.md#s13) | Komposisi tampilan kontekstual | [0013](../docs/specs/0013-contextual-composition.md) | in-progress · Proposed | Belum dimulai | Belum dimulai | Belum diuji | Belum diuji | 0% | Tidak ada | 2026-12-31 | G08b · dua konfigurasi pulih · RC2, RC4 |
| 14 | [S14](../docs/scope/quality.md#s14) | Pemulihan sumber dan sesi | [0014](../docs/specs/0014-failure-recovery.md) | in-progress · Proposed | Belum dimulai | Belum dimulai | Belum diuji | Belum diuji | 0% | Tidak ada | 2026-12-31 | G09a · kegagalan terisolasi · RC4 |
| 15 | [S15](../docs/scope/quality.md#s15) | Diagnostik lokal dan kegagalan simpan | [0015](../docs/specs/0015-local-diagnostics.md) | in-progress · Proposed | Belum dimulai | Belum dimulai | Belum diuji | Belum diuji | 0% | Tidak ada | 2026-12-31 | G09b · kegagalan simpan aman · RC1, RC3 |
| 16 | [S16](../docs/scope/quality.md#s16) | Stabilitas sesi dan aksesibilitas | [0016](../docs/specs/0016-stability-accessibility.md) | in-progress · Proposed | Belum dimulai | Belum dimulai | Belum diuji | Belum diuji | 0% | Tidak ada | 2027-01-01 | G00b semua kewajiban native sebelum G09c. Kriteria lama tetap |
| 17 | [S17](../docs/scope/quality.md#s17) | Validasi rilis mandiri | [0017](../docs/specs/0017-release-validation/index.md) | in-progress · Proposed | Belum dimulai | Belum dimulai | Belum diuji | Belum diuji | 0% | Tidak ada | 2027-01-01 | S16 G00b dan G09c wajib sebelum G10 |

## Aturan pembaruan

1. Baca baris target, dependency di development order, spec, PRD terkait dan instruksi proyek terbaru. Cek perubahan yang belum tersimpan di riwayat Git. Jangan menimpa pekerjaan sesi lain.
2. Saat implementasi dimulai, perbarui spec terkait ke `In Progress` melalui workflow development. Cadangan jam dan kegiatan desain tidak dihitung sebagai penyelesaian development. Gunakan status pelaksanaan Belum dimulai, Berjalan, Terhalang atau Selesai pada tabel ini.
3. Terima bukti per milestone dan tautkan hasil nyata. Untuk scope aktif, laporkan porsi jam rencana dari tugas yang sudah diverifikasi, tandai estimasi parsial dan sisakan status belum selesai sampai gate tertutup. Progres keseluruhan konservatif adalah 100 × jumlah scope berstatus `done` dibagi 17. Hitung ulang bila jumlah scope berubah.
4. Verifikasi dan pengujian menggunakan Belum diuji, Berjalan, Lulus, Gagal atau Terhalang. Catat versi R serta U yang diuji secara terpisah. Review kode memakai Belum dimulai, Berjalan, Revisi atau Selesai. Hubungkan kegagalan ke langkah reproduksi, pemilik dan pengujian ulang.
5. Beta mengikuti Build, Verify dan Test. S17 GA menambahkan review model baru dan dokumentasi. Saat gate terpenuhi, selaraskan `done` dan `Accepted` sesuai workflow serta simpan bukti tiap tahap. Perbarui summary, tabel ini, riwayat, status matriks dan estimasi setelah setiap sesi.

## Technical decisions

| ID | Keputusan | Alasan dan dampak | Sumber |
|---|---|---|---|
| D01 | Tracer Bullet, Beta dan GA di S17 | Satu alur nyata dahulu lalu perluas. Tidak ada navigasi sementara | [Scope](../docs/scope/index.md) |
| D02 | Blood, Blood Native UI dan Mac arm64. Versi 0.0.23 acuan awal | Tetap satu proses dan satu inti. Pin akhir mengikuti percobaan | [0001](../docs/specs/0001-technical-feasibility/index.md), [0002](../docs/specs/0002-project-foundation/index.md) |
| D03 | Model 0004 dikonfirmasi. Nilai sesi hanya di memori, preferensi shell satu profil | AppId dibedakan dari SessionId, ViewId opsional dan lokal | [0004](../docs/specs/0004-shell-domain-contracts/index.md) |
| D04 | R kosong lokal. U memakai sumber memori dan satu ViewProvider sinkron | AC-11 menguji ID yang dibuat sesudah build tanpa cabang bisnis | [0011](../docs/specs/0011-app-source-snapshots/index.md), [0012](../docs/specs/0012-generic-sessions/index.md) |
| D05 | Enam rekomendasi review disetujui untuk perencanaan | Kontrak, milestone dan bukti RC1 sampai RC6 masuk ke scope yang ada. Tambahan Realistic 18 jam aktif | [Keputusan dan uji](#review-rc) · [Estimasi](development-timeline.md) |
| D06 | Blood 0.0.23 dipakai sementara dengan adapter Runner. Batas OS akhir pada G00b | Uji unit, profil dan rollback lokal wajib. [Bukti F](../experiments/s01/README.md#bukti-native-f) belum menutup V5 dan V6 | [Keputusan](../docs/specs/0001-technical-feasibility/index.md) |

## Open decisions dan known issues

Keputusan pengguna DEV07 menyetujui build-first. G00a di S01 membuka S02 setelah commit terverifikasi, review independen, pengujian dan serah terima Parent. G00b wajib pada S16 Gelombang 06 sebelum G09c dan S17. G10 tetap memerlukan semua kriteria penerimaan pada kandidat akhir. Riwayat P01 sampai DEV06 menunjukkan urutan sebelum revisi. O02 ditutup atas konfirmasi pemilik, sedangkan uji produk masih menunggu S02.

| ID | Pemilik dan tenggat | Kondisi, rekomendasi dan bukti penutup |
|---|---|---|
| O01 | S16 · Gelombang 06 | [G00b](../docs/specs/0001-technical-feasibility/verify.md#g00b). V2 input tersembunyi dan sleep/wake parsial. V4 dua layar terhalang. V5 menu gagal pada pin G00a, [lima deklarasi diuji lokal](development-waves/S08/final-report.md). V6 keyboard parsial, VoiceOver, tema dan gerak belum lengkap. Ulangi V1 dan V3 dalam R dan U, putuskan API serta minimum macOS sebelum G09c |
| O02 | Pemilik produk · disetujui | O02 sudah diputuskan. R `io.github.ojiepermana.workspace` dan U `io.github.ojiepermana.workspace.test`. S02 memeriksa keunikan, metadata dan isolasi profil terhadap PoC dan satu sama lain. |
| O03 | Pengembang · S06, S09 dan S10 | Kalibrasi token, format preferensi, publikasi eksklusif backup, AtomicFile dan finalisasi SyncDir, argumen default sementara dan interval penggabungan perubahan. Gunakan hasil Retina, hash dan jejak commit |
| O04 | Pengembang · S11 dan S15 | Tinjau aturan descriptor ambigu, timeout usulan 5 detik dan batas log usulan 5 MB serta 7 hari dengan data terkendali |
| O05 | Pengembang dan pemilik rilis · S07, S16 dan S17 | [Atribusi per PID R dan U](development-waves/S07/network-traces.md) lulus untuk delapan perjalanan S07. Kalibrasikan waktu, frame dan input sebelum G09c dan ulangi semua kontrol di G10. Nilai dampak penyimpangan §8.2 satu per satu |
| K01 | Referensi · selama perencanaan | PRD asli ada sebagai `plan/workpaces.md` berformat RTF. Untuk membaca dari root gunakan `textutil -format rtf -convert txt -stdout plan/workpaces.md`. Jangan buat salinan atau ubah sumber |
| K02 | Referensi · ketika tersedia | Folder BloodMiniApps dan dua PNG belum ditemukan. Pemilik menyetujui PRD §3 serta §5 dan [API lokal](../docs/specs/0001-technical-feasibility/rationale.md) sebagai dasar. Bukti PoC tidak langsung. Periksa kelak jika tersedia |

## Pemeriksaan dokumen

P01 mencatat 17 spesifikasi Proposed. Saat validasi P02, status [0001](../docs/specs/0001-technical-feasibility/index.md) sudah berubah di ruang kerja bersama dan terdapat berkas di `experiments/s01/`. Tabel mengikuti status spesifikasi yang ditemukan. Perubahan dari luar sesi ini belum menjadi bukti penyelesaian T1, kelulusan V1 atau persetujuan G00.

- Baseline PRD v1.1 memiliki SHA256 `b6b31def63d19fb5ef744f47543c3417829fba45d66e1081f22a7a1978d163a5`. Pemeriksaan membandingkan isi dan hash tanpa menulis ke berkas ini.
- Review struktur mencocokkan 17 feature dengan 17 spec, 65 tugas dan milestone terkait. Pemeriksaan juga membandingkan teks kriteria serta profil dengan PRD, target tautan, urutan dependency, jumlah jam dan kapasitas mingguan.
- Pemeriksaan ulang mencakup enam keputusan review, sumber nilai, pemilik state, kasus gagal, bukti per profil dan konsistensi estimasi dengan Build plan.

### Hasil validasi dokumen P02

| Pemeriksaan | Hasil |
|---|---|
| RC1 sampai RC6 | 6 keputusan terhubung ke 14 scope dan 14 spesifikasi. Setiap keputusan memiliki skenario dan bukti yang harus dikumpulkan |
| Struktur dan tautan | 37 dokumen diperiksa. Seluruh 1.076 rujukan lokal beserta target bagian yang digunakan dapat ditemukan. Setiap scope terhubung dua arah dengan spesifikasinya |
| PRD dan keterlacakan | Hash PRD tetap. Cakupan rencana 19/19 SH, 28/28 AC, 11 pemeriksaan untuk 4 kelompok §8.1 dan 5 sasaran §8.2. Seluruh 63 baris berstatus Belum diuji |
| Urutan dan estimasi | 20 dependency wajib dan 5 opsional tanpa siklus. Jalur kritis, jam per tugas, kapasitas mingguan dan tiga proyeksi konsisten. Diagram dependency dan Gantt berhasil dirender. Gantt Realistic mencakup 93 hari aktif dan 4 hari cadangan |
| Batas hasil | Kelulusan G00a, G00b sampai G10 memerlukan bukti aplikasi tersendiri. P02 tidak menandai satu pun milestone build, verifikasi atau pengujian selesai |

<a id="review-rc"></a>
### Catatan pemeriksaan independen

**6/6 rekomendasi disetujui dan diterapkan dalam perencanaan.** Kontrak serta skenario uji tercantum di scope, spesifikasi, [urutan](development-order.md) dan [matriks bukti](requirements-traceability.md). Bukti lokal RC1 dan RC3 tercatat pada [G06b](development-waves/S10/final-report.md) dan [G06a](development-waves/S09/final-report.md). Pengujian penuh pada produk mengikuti gerbang masing-masing.

| ID | Spesifikasi dan syarat | Keputusan dan bukti yang harus dikumpulkan |
|---|---|---|
| RC1 | [0001](../docs/specs/0001-technical-feasibility/index.md), [0005](../docs/specs/0005-window-lifecycle.md), [0010](../docs/specs/0010-window-restoration.md), [0015](../docs/specs/0015-local-diagnostics.md) · AC-20, AC-22 | Pulihkan dan fokuskan modal pada jendela yang sama saat Cmd+Q gagal menyimpan dari kondisi minimize. Catat handle, aktivasi Dock, dua pilihan keyboard dan jumlah pelepasan sesi. |
| RC2 | [0004](../docs/specs/0004-shell-domain-contracts/index.md), [0008](../docs/specs/0008-navigation-input/index.md), [0012](../docs/specs/0012-generic-sessions/index.md), [0013](../docs/specs/0013-contextual-composition.md) · AC-13, AC-19, AC-28 | Cocokkan generation asal klik dan mountSeq asal aksi sebelum mengubah state. Uji pendaftaran ulang dan Context → Full → Context dengan satu SessionId. Hanya aksi baru boleh diterima. |
| RC3 | [0009](../docs/specs/0009-local-preferences/index.md), [0015](../docs/specs/0015-local-diagnostics.md) · AC-20, W09 | Pertahankan backup terakhir saat SyncDir gagal dua kali dengan restart di antaranya. Bandingkan hash dan uji terpisah kegagalan sinkronisasi sesudah penghapusan penanda. |
| RC4 | [0011](../docs/specs/0011-app-source-snapshots/index.md), [0012](../docs/specs/0012-generic-sessions/index.md), [0013](../docs/specs/0013-contextual-composition.md), [0014](../docs/specs/0014-failure-recovery.md) · AC-04, AC-06, AC-11, AC-15, AC-27, AC-28 | Ikuti notifikasi U hingga pembacaan bernomor dan rekonsiliasi. Pisahkan konfigurasi per pendaftaran dari descriptor. Uji keterlambatan respons, rename dan kegagalan terarah. |
| RC5 | [0007](../docs/specs/0007-empty-home.md), [0017](../docs/specs/0017-release-validation/index.md) · AC-02, W03 | [Kalibrasi pengamatan jaringan](../docs/specs/0017-release-validation/verify.md#rc5) dan simpan empat kombinasi per PID R dan U sampai fokus kembali. AC-25 tetap khusus R. |
| RC6 | [0016](../docs/specs/0016-stability-accessibility.md), [0017](../docs/specs/0017-release-validation/index.md) · §8.2, M01–M04 | [Kalibrasi jam, presentasi dan input](../docs/specs/0017-release-validation/verify.md#rc6) sebelum G09c dan ulangi pada kandidat G10. Simpan jejak per PID, kontrol dan ketidakpastian. |

## Session history

| Sesi | Completed work | Pending work | Technical decisions | Known issues | Resume point | Next action |
|---|---|---|---|---|---|---|
| P01 · 2026-12-31 | Analisis v1.1, scope, DAG, spesifikasi, review konsistensi dan koordinasi. Tanpa implementasi | S01 sampai S17 dan semua hasil aplikasi | D01 sampai D04 | K01, K02 dan keputusan O01 sampai O05 | S01 T1 · V1 | Periksa Mac dan jalankan G00 di sesi development berikutnya |
| P02 · 2026-12-31 | Penerapan RC1 sampai RC6 dan validasi ulang dokumen. Proyeksi Realistic direvisi dari 540 menjadi 558 jam aktif | Validasi perangkat dan seluruh bukti aplikasi | D05 | K01, K02 dan O01 sampai O05 | S01 T1 · V1 | Periksa pekerjaan S01 yang ada sebelum melanjutkan G00 pada sesi development terpisah |
| DEV01 · 2026-12-31 | [S01 A dan B](../experiments/s01/README.md), V1 lulus, V2 sampai V6 parsial. Jam aktif tidak diukur, jeda Dock sekitar 6 jam 49 menit | G00 dan O01. R dan U belum dibangun | D06 · Realistic dari 558 ke 564 jam, S01 dari 54 ke 60 | Menu V5 gagal, RC1 belum lengkap | S01 T2 | Ulangi V2 dan RC1 dengan operator serta dua layar |
| DEV02 · 2027-01-01 | [S01 C](../experiments/s01/README.md#s01-t2-pada-1-januari-2027), dua uji logika dan empat proses selesai. Jam aktif dan pasif belum diukur | V2, V3 dan RC1 memerlukan operator. R dan U belum dibangun | D06 tetap bersyarat. T2 dihitung setelah seluruh bukti lengkap | Fokus keyboard, Dock, minimize dan pelepasan sesi | S01 T2 | Ulangi RC1 pada profil baru tanpa injeksi pilihan |
| DEV03 · 2027-01-01 | [Fokus RC1](../experiments/s01/README.md#fokus-awal-dan-permintaan-berulang) pulih sebelum Tab di dua proses. Kedua pilihan lulus pada probe. Jam aktif dan pasif belum diukur | V2 serta V3, termasuk pembukaan lewat Dock setelah sleep alami | D06 tetap bersyarat | BUG-001 diperbaiki di eksperimen | S01 T2 | [Lanjutkan V2](../experiments/s01/README.md#hasil-rc1-d) dan lengkapi matriks V3 |
| DEV04 · 2027-01-01 | [Tiga jalur simpan normal E](../experiments/s01/README.md#v3-pada-target-tersedia), 5 uji logika dan headless pada F. Jam aktif dan pasif belum diukur | V2 dan regresi gagal simpan pada F | D06 tetap bersyarat | BUG-002 diperbaiki. BUG-001 diulang setelah draw | S01 T2 | Periksa kedua pilihan tanpa injeksi keputusan pada build yang sama |
| DEV05 · 2027-01-01 | [Uji tanpa layar](../experiments/s01/README.md#t2-tanpa-layar). 10 kasus tanpa cache, 9 replay, 48 mutasi dan kontrol guard. Jam aktif belum diukur | Masih perlu desktop native di F untuk bukti host | Bukti replay terpisah dari acceptance | BUG-003 dan uji pin | S01 T2 | [Satu sesi Mac](../experiments/s01/native-session.md) setelah desktop aktif |
| DEV06 · 2027-01-01 | [Bukti F](../experiments/s01/README.md#bukti-native-f). Dua keputusan RC1, sembilan profil V3 dan reopen V2. Jam aktif belum diukur | Dock dipulihkan dengan operator. Sleep dan wake alami terhalang | Tahan keputusan siklus host | Uji ulang BUG-001 serta BUG-002 | S01 T2 | Verifikasi sleep dan wake pada PID sama di V2 |
| DEV07 · 2027-01-01 | Keputusan pengguna build-first, PRD §3.1 dan §10, O02. Review dan pengujian G00a diperlukan | Validasi host V1 sampai V6 tetap di S16 G00b | Runner sementara dan keputusan akhir sebelum G09c | V5 gagal dan V2 parsial tetap di register | S01 T2 | Periksa G00a lalu serahkan ke Parent |
| DEV08 · 2027-01-01 | [G00a lulus pada probe](development-waves/S01/final-report.md). Verifikasi, dua review independen dan dua sesi uji. 10 kasus luring, 12 profil V3 dan RC1 F | Native terintegrasi di S16 T5 | Pin sementara dengan adapter dan rollback | Dua batas replay dicocokkan langsung pada bukti F. V5 gagal | S02 oleh Leader berikut | Parent memeriksa rentang commit dan serah terima |
| DEV09 · 2027-01-01 | [S02 lulus G01a](development-waves/S02/final-report.md) setelah dua review dan dua penguji. R dan U arm64, 3 uji Blood per target | Audit dan kontrol negatif S03 | Dua entrypoint Blood, profil Application Support dan pin G00a | BUG-001 dan BUG-002 ditutup. Bukti K02 tidak langsung | S03 T1 | Audit scaffold dan ulangi dari direktori terpisah |
| DEV10 · 2027-01-01 | [G01b S03](development-waves/S03/final-report.md), audit, build arm64 pada dua lokasi, graf dan sebelas kontrol negatif | Pengamatan per PID pada produk tetap wajib | Pin graf, uji profil startup dan inspeksi artefak | [BUG-001](development-waves/S03/bugs/BUG-001.md) dan [BUG-002](development-waves/S03/bugs/BUG-002.md) selesai | S04 T1 | Validasi kontrak Blood tanpa jendela |
| DEV11 · 2027-01-01 | [G02 S04](development-waves/S04/final-report.md) · data, navigasi, sesi dan replay deterministik per pesan | Integrasi pemilik native di scope berikutnya | Generasi per pendaftaran dan identitas pemasangan per kontribusi | [Persetujuan independen](development-waves/S04/review-report.md) dan [hasil pengujian](development-waves/S04/test-report.md) | Parent · tinjau rentang lokal | sh app/check.sh lalu periksa hasil R dan U |
| DEV12 · 2027-01-01 | [G03 S05](development-waves/S05/final-report.md) · AC-01, AC-03, AC-19 sampai AC-22 pada kontrak jendela dan RC1, 53/53 per profil | G00b di S16 | Blood UI 0.0.23 sesuai G00a | [Review dan batas](development-waves/S05/review-report.md) | S06 melanjutkan token visual dan kontrol | sh app/check.sh |
| DEV13 · 2027-01-01 | [G04a S06](development-waves/S06/final-report.md) · AC-02, AC-08, AC-26 dan AC-28 pada kontrol, dua tema, dua skala, dua ukuran dan 58/58 per profil | G00b di S16 | Blood UI 0.0.23 sesuai G00a | [Review dan batas](development-waves/S06/review-report.md) | S07 melanjutkan Beranda kosong dan delapan jejak AC-02 | sh app/check.sh |
| DEV14 · 2027-01-02 | [G04b S07](development-waves/S07/final-report.md) · AC-01 dan AC-02, 8/8 jejak RC5 terkalibrasi tanpa upaya jaringan, 63/63 per profil | G00b di S16 | Blood UI 0.0.23 sesuai G00a | [Review dan batas](development-waves/S07/review-report.md) | S08 melanjutkan navigasi, menu, input dan fokus | sh app/check.sh |
| DEV15 · 2027-01-02 | [G05 S08](development-waves/S08/final-report.md) · AC-17, AC-19 dan RC2, lima menu pada adapter, regresi native Pengaturan R/U dan 71/71 per profil. V5 tetap gagal pada pin | G00b di S16 | Blood UI 0.0.23 sesuai G00a | [Review dan batas](development-waves/S08/review-report.md) | Parent memeriksa rentang commit lokal Gelombang 03 | sh app/check.sh |
| DEV16 · 2027-01-02 | [G06a](development-waves/S09/final-report.md) · AC-03, AC-09, AC-20, AC-25 dan RC3, 75/75 per profil, dua kegagalan SyncDir dan arsip terverifikasi | G00b di S16 | Blood UI 0.0.23, pin G00a | [Bukti](development-waves/S09/development-report.md) | S10 T1, pemulihan jendela | sh app/check.sh |
| DEV17 · 2027-01-02 | [G06b](development-waves/S10/final-report.md) · AC-03, AC-20, AC-21, AC-22, AC-24 dan RC1 lokal. R dan U 85/85, dua pembukaan ulang, frame stabil saat fullscreen dan kedua pilihan keyboard | G00b di S16 | Blood UI 0.0.23, pin G00a | [Bukti](development-waves/S10/development-report.md) | Parent memeriksa rentang commit lokal Gelombang 04 | sh app/check.sh |

### Format catatan sesi berikut

- **Sesi** · nomor, tanggal, scope, build dan jam aktif atau pasif aktual.
- **Completed work** · tugas, pemeriksaan, hasil dan tautan bukti.
- **Pending work** · tugas belum lengkap dan dependency.
- **Technical decisions** · ID, keputusan, alasan, konsekuensi dan spec terdampak.
- **Known issues** · gejala, langkah reproduksi, pemilik dan kondisi penutupan.
- **Resume point** · berkas, bagian, T berikutnya dan keadaan lingkungan.
- **Next action** · satu perintah dan hasil yang harus diperiksa.

## Resume point

[G06b](development-waves/S10/final-report.md) · AC-03, AC-20, AC-21, AC-22, AC-24 dan RC1 lokal. R dan U 85/85, dua pembukaan ulang, frame stabil saat fullscreen dan kedua pilihan keyboard. V5 tetap gagal pada pin. Parent memeriksa rentang commit lokal Gelombang 04.

```text
sh app/check.sh
```
