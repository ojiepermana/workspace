# Progres Blood Workspace Shell

[PRD v1.1](workpaces.md) · [Indeks scope](../docs/scope/index.md) · [Urutan utama](development-order.md) · [Estimasi](development-timeline.md) · [Keterlacakan](requirements-traceability.md)

## Status proyek

| Indikator | Posisi terakhir |
|---|---|
| Planning | 17 dari 17 desain dicatat dan dikonfirmasi sebagai dasar perencanaan. 5 epic, 17 spesifikasi berstatus `Proposed`. Review dokumen tidak menggantikan review implementasi |
| Current phase | Praimplementasi. Tahap berikutnya 00, Technical Feasibility |
| Current scope | Tidak ada development aktif |
| Next recommended scope | [S01](../docs/scope/foundation.md#s01) · [0001](../docs/specs/0001-technical-feasibility/index.md) · [protokol G00](../docs/specs/0001-technical-feasibility/verify.md) |
| Completed scope | 0 dari 17 |
| Remaining scope | 17, S01 sampai S17 |
| Blocked scope | 0 terkonfirmasi terhalang saat ini. S02 sampai S17 menunggu dependency normal. Ketidakmampuan memenuhi G00 akan menahan keputusan terkait |
| Overall development progress | **0%**. Tidak ada build, uji aplikasi, pengukuran atau verifikasi native dalam sesi perencanaan |
| Proyeksi | Realistic 540 jam aktif dan 24 jam cadangan. Tinjau ulang setelah G00. Belum ada tanggal mulai |

## Tracking

Planning Status mengikuti status scope dan spec. `in-progress` pada kolom desain menunjukkan kotak keputusan sudah dicentang. Seluruh milestone build dan tahap verifikasi masih kosong. Review Status di bawah menyatakan review perubahan implementasi.

| Order | Scope ID | Scope Name | Spec Reference | Planning Status | Development Status | Review Status | Verification Status | Testing Status | Progress | Blocker | Last Updated | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 01 | [S01](../docs/scope/foundation.md#s01) | Kelayakan teknis Blood Native UI | [0001](../docs/specs/0001-technical-feasibility/index.md) | in-progress · Proposed | Belum dimulai | Belum dimulai | Belum diuji | Belum diuji | 0% | Tidak ada | 2026-12-31 | Mulai V1. Belum ada hasil G00 |
| 02 | [S02](../docs/scope/foundation.md#s02) | Fondasi proyek dan bundle | [0002](../docs/specs/0002-project-foundation/index.md) | in-progress · Proposed | Belum dimulai | Belum dimulai | Belum diuji | Belum diuji | 0% | Tidak ada | 2026-12-31 | Tetapkan ID permanen di S02 |
| 03 | [S03](../docs/scope/foundation.md#s03) | Standar kode dan pemeriksaan lokal | [0003](../docs/specs/0003-local-build-checks.md) | in-progress · Proposed | Belum dimulai | Belum dimulai | Belum diuji | Belum diuji | 0% | Tidak ada | 2026-12-31 | /audit setelah S02 |
| 04 | [S04](../docs/scope/foundation.md#s04) | Kontrak domain dan kepemilikan state | [0004](../docs/specs/0004-shell-domain-contracts/index.md) | in-progress · Proposed | Belum dimulai | Belum dimulai | Belum diuji | Belum diuji | 0% | Tidak ada | 2026-12-31 | G02 · kontrak tunggal stabil |
| 05 | [S05](../docs/scope/shell.md#s05) | Siklus jendela tunggal | [0005](../docs/specs/0005-window-lifecycle.md) | in-progress · Proposed | Belum dimulai | Belum dimulai | Belum diuji | Belum diuji | 0% | Tidak ada | 2026-12-31 | G03 · satu jendela dan satu keluar |
| 06 | [S06](../docs/scope/shell.md#s06) | Token visual dan kontrol dasar | [0006](../docs/specs/0006-visual-controls.md) | in-progress · Proposed | Belum dimulai | Belum dimulai | Belum diuji | Belum diuji | 0% | Tidak ada | 2026-12-31 | G04a · primitif dapat dipakai |
| 07 | [S07](../docs/scope/shell.md#s07) | Beranda kosong dan Tambah Aplikasi | [0007](../docs/specs/0007-empty-home.md) | in-progress · Proposed | Belum dimulai | Belum dimulai | Belum diuji | Belum diuji | 0% | Tidak ada | 2026-12-31 | G04b · perjalanan kosong lengkap |
| 08 | [S08](../docs/scope/shell.md#s08) | Navigasi, menu dan fokus | [0008](../docs/specs/0008-navigation-input/index.md) | in-progress · Proposed | Belum dimulai | Belum dimulai | Belum diuji | Belum diuji | 0% | Tidak ada | 2026-12-31 | G05 · shell dapat dioperasikan |
| 09 | [S09](../docs/scope/preferences.md#s09) | Preferensi lokal dan perlindungan berkas | [0009](../docs/specs/0009-local-preferences/index.md) | in-progress · Proposed | Belum dimulai | Belum dimulai | Belum diuji | Belum diuji | 0% | Tidak ada | 2026-12-31 | G06a · data lama terlindung |
| 10 | [S10](../docs/scope/preferences.md#s10) | Pemulihan jendela dan keluar aman | [0010](../docs/specs/0010-window-restoration.md) | in-progress · Proposed | Belum dimulai | Belum dimulai | Belum diuji | Belum diuji | 0% | Tidak ada | 2026-12-31 | G06b · pemulihan dua peluncuran |
| 11 | [S11](../docs/scope/integration.md#s11) | Snapshot AppSource dan MiniDock dinamis | [0011](../docs/specs/0011-app-source-snapshots/index.md) | in-progress · Proposed | Belum dimulai | Belum dimulai | Belum diuji | Belum diuji | 0% | Tidak ada | 2026-12-31 | G07 · daftar dinamis tepercaya |
| 12 | [S12](../docs/scope/integration.md#s12) | Sesi generik dan bukti AC-11 | [0012](../docs/specs/0012-generic-sessions/index.md) | in-progress · Proposed | Belum dimulai | Belum dimulai | Belum diuji | Belum diuji | 0% | Tidak ada | 2026-12-31 | Bukti utama AC-11 |
| 13 | [S13](../docs/scope/integration.md#s13) | Komposisi tampilan kontekstual | [0013](../docs/specs/0013-contextual-composition.md) | in-progress · Proposed | Belum dimulai | Belum dimulai | Belum diuji | Belum diuji | 0% | Tidak ada | 2026-12-31 | G08b · dua konfigurasi pulih |
| 14 | [S14](../docs/scope/quality.md#s14) | Pemulihan sumber dan sesi | [0014](../docs/specs/0014-failure-recovery.md) | in-progress · Proposed | Belum dimulai | Belum dimulai | Belum diuji | Belum diuji | 0% | Tidak ada | 2026-12-31 | G09a · kegagalan terisolasi |
| 15 | [S15](../docs/scope/quality.md#s15) | Diagnostik lokal dan kegagalan simpan | [0015](../docs/specs/0015-local-diagnostics.md) | in-progress · Proposed | Belum dimulai | Belum dimulai | Belum diuji | Belum diuji | 0% | Tidak ada | 2026-12-31 | G09b · kegagalan simpan aman |
| 16 | [S16](../docs/scope/quality.md#s16) | Stabilitas sesi dan aksesibilitas | [0016](../docs/specs/0016-stability-accessibility.md) | in-progress · Proposed | Belum dimulai | Belum dimulai | Belum diuji | Belum diuji | 0% | Tidak ada | 2026-12-31 | G09c · siap validasi rilis |
| 17 | [S17](../docs/scope/quality.md#s17) | Validasi rilis mandiri | [0017](../docs/specs/0017-release-validation/index.md) | in-progress · Proposed | Belum dimulai | Belum dimulai | Belum diuji | Belum diuji | 0% | Tidak ada | 2026-12-31 | GA, regresi penuh dan §8 |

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

## Open decisions dan known issues

| ID | Pemilik dan tenggat | Kondisi, rekomendasi dan bukti penutup |
|---|---|---|
| O01 | Pengembang · S01 | Runner dengan kebijakan eksplisit dahulu, evaluasi Window langsung jika posisi atau lifecycle tidak cukup. Konfirmasi menu Indonesia, tema, Reduce Motion, VoiceOver, move tanpa resize, reopen, sleep, fullscreen dan penundaan keluar. Rekam API, CLT, Blood, minimum macOS dan versi tertua teruji |
| O02 | Pemilik produk · S02 | Nilai final bundle ID sengaja ditunda sampai S02. Konfirmasi domain penerbit, gunakan pola `<domain-terbalik>.workspace` dan akhiran `.test` untuk U. Periksa identitas dan profil terhadap PoC sebelum mengunci |
| O03 | Pengembang · S06, S09 dan S10 | Kalibrasi token, format preferensi, AtomicFile, argumen default sementara dan interval penggabungan perubahan. Gunakan hasil Retina, hash dan jejak commit |
| O04 | Pengembang · S11 dan S15 | Tinjau aturan descriptor ambigu, timeout usulan 5 detik dan batas log usulan 5 MB serta 7 hari dengan data terkendali |
| O05 | Pengembang dan pemilik rilis · S16 dan S17 | Buktikan alat ukur dapat mengaitkan upaya jaringan ke PID serta kesiapan frame dan input. Nilai dampak penyimpangan §8.2 satu per satu |
| K01 | Referensi · selama perencanaan | PRD asli ada sebagai `plan/workpaces.md` berformat RTF. Untuk membaca dari root gunakan `textutil -format rtf -convert txt -stdout plan/workpaces.md`. Jangan buat salinan atau ubah sumber |
| K02 | Referensi · ketika tersedia | Folder BloodMiniApps dan dua PNG belum ditemukan. Pemilik menyetujui PRD §3 serta §5 dan [API lokal](../docs/specs/0001-technical-feasibility/rationale.md) sebagai dasar. Bukti PoC tidak langsung. Periksa kelak jika tersedia |

## Pemeriksaan dokumen

- Baseline PRD v1.1 memiliki SHA256 `b6b31def63d19fb5ef744f47543c3417829fba45d66e1081f22a7a1978d163a5`. Pemeriksaan membandingkan isi dan hash tanpa menulis ke berkas ini.
- Review struktur mencocokkan 17 feature dengan 17 spec, 65 tugas dan milestone terkait. Pemeriksaan juga membandingkan teks kriteria serta profil dengan PRD, target tautan, urutan dependency, jumlah jam dan kapasitas mingguan.
- Peninjauan independen atas spesifikasi menyoroti kasus keluar saat jendela diminimalkan, masa hidup aksi, backup, penggerak U dan observasi jaringan. Konfirmasi tindak lanjut dicatat terpisah dari hasil uji aplikasi.

### Catatan pemeriksaan independen

Usulan berikut menunggu keputusan penerapan dari pemilik produk. Setiap butir menyatakan risiko desain dan pengujian yang disarankan. Belum ada insiden aplikasi yang diamati.

| ID | Cakupan | Risiko dan usulan penutupan |
|---|---|---|
| RC1 | 0005, 0010 · AC-20 dan AC-22 | Modal gagal simpan dapat tersembunyi saat Cmd+Q dari kondisi minimize. Pulihkan handle yang sama untuk AwaitChoice, izinkan Dock memfokuskan modal dan uji kedua keputusan |
| RC2 | 0004, 0008, 0013 · AC-13, AC-19 dan AC-28 | Klik ikon lama dapat mengenai AppId yang didaftarkan ulang. Ikat intent ke generation asal. Ikat aksi kontekstual ke pemasangan kontribusi agar penggantian layout dalam satu sesi menolak aksi lama |
| RC3 | 0009 · AC-20 | Retry setelah kegagalan SyncDir dapat mengganti backup terkonfirmasi dengan data yang baru lolos parsing. Pertahankan backup terakhir sampai commit sukses. Uji gagal dua kali dan buka ulang di antaranya |
| RC4 | 0011 sampai 0014 · AC-04, AC-06, AC-11, AC-15 dan AC-28 | Perjelas pemicu pembacaan baru, identitas konfigurasi penyedia U dan target kesalahan di luar descriptor. Beri prioritas nama descriptor terbaru saat rename |
| RC5 | 0017 · AC-02 | Terapkan pengamatan upaya jaringan terkalibrasi untuk PID U dan R, dari kedua pemicu sampai kembali |
| RC6 | 0016 dan 0017 · §8.2 | Tetapkan sumber waktu, pengamatan frame dan pengukuran kesiapan input sebelum G10. Kalibrasi dengan kontrol terpisah tanpa mengubah R |

## Session history

| Sesi | Completed work | Pending work | Technical decisions | Known issues | Resume point | Next action |
|---|---|---|---|---|---|---|
| P01 · 2026-12-31 | Analisis v1.1, scope, DAG, spesifikasi, review konsistensi dan koordinasi. Tanpa implementasi | S01 sampai S17 dan semua hasil aplikasi | D01 sampai D04 | K01, K02 dan keputusan O01 sampai O05 | S01 T1 · V1 | Periksa Mac dan jalankan G00 di sesi development berikutnya |

### Format catatan sesi berikut

- **Sesi** · nomor, tanggal, scope, build dan jam aktif atau pasif aktual.
- **Completed work** · tugas, pemeriksaan, hasil dan tautan bukti.
- **Pending work** · tugas belum lengkap dan dependency.
- **Technical decisions** · ID, keputusan, alasan, konsekuensi dan spec terdampak.
- **Known issues** · gejala, langkah reproduksi, pemilik dan kondisi penutupan.
- **Resume point** · berkas, bagian, T berikutnya dan keadaan lingkungan.
- **Next action** · satu perintah dan hasil yang harus diperiksa.

## Resume point

Mulai sesi Codex baru dari root. Baca [aturan proyek](../AGENTS.md), [0001](../docs/specs/0001-technical-feasibility/index.md) beserta [bukti statis](../docs/specs/0001-technical-feasibility/rationale.md), [V1 sampai V6](../docs/specs/0001-technical-feasibility/verify.md) dan PRD §3.1. Perintah untuk sesi berikutnya saja.

```text
$develop Kelayakan teknis Blood Native UI (S01). Ikuti docs/specs/0001-technical-feasibility/index.md dan verify.md. Kerjakan hanya tahap 00 pada Mac arm64, catat bukti G00 dan perbarui plan/development-progress.md serta estimasi. Berhenti sebelum S02.
```
