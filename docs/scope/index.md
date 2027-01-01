# Scope: Blood Workspace Shell

Satu jendela luring bagi pengguna macOS Apple Silicon. Rilis memulai dengan daftar kosong. Hanya pengujian yang menerima ID dinamis untuk membuktikan AC-11.

**Build approach:** Tracer Bullet (buktikan satu jalur utuh dari daftar kosong ke panel dan kembali, kemudian perluas jalur yang sama).  
**Workflow:** Beta (setelah `/develop` disarankan `/check verify` lalu `/test`). Tag GA menambahkan `/check review` dan `/document`. Anda dapat menyesuaikan proses dengan tetap memenuhi [PRD v1.1](../../plan/workpaces.md) §10.

[Rencana tujuh gelombang](../../plan/development-waves.md) mengelompokkan 17 scope di bawah menurut hasil yang bisa diuji, dependensi dan estimasi waktu.

## At a glance

| # | Feature | Phase | Status |
|---|---|---|---|
| 1 | [Kelayakan teknis Blood Native UI](foundation.md#s01) | Foundation · 00 | done |
| 2 | [Fondasi proyek dan bundle](foundation.md#s02) | Foundation · 01 | in-progress |
| 3 | [Standar kode dan pemeriksaan lokal](foundation.md#s03) | Foundation · 01 | in-progress |
| 4 | [Kontrak domain dan kepemilikan state](foundation.md#s04) | Foundation · 02 | in-progress |
| 5 | [Siklus jendela tunggal](shell.md#s05) | Foundation · 03 | in-progress |
| 6 | [Token visual dan kontrol dasar](shell.md#s06) | Foundation · 04 | in-progress |
| 7 | [Beranda kosong dan Tambah Aplikasi](shell.md#s07) | Slice 1 · 04 | in-progress |
| 8 | [Navigasi, menu dan fokus](shell.md#s08) | Slice 2 · 05 | in-progress |
| 9 | [Preferensi lokal dan perlindungan berkas](preferences.md#s09) | Slice 3 · 06 | in-progress |
| 10 | [Pemulihan jendela dan keluar aman](preferences.md#s10) | Slice 4 · 06 | in-progress |
| 11 | [Snapshot AppSource dan MiniDock dinamis](integration.md#s11) | Slice 5 · 07 | in-progress |
| 12 | [Sesi generik dan bukti AC-11](integration.md#s12) | Slice 6 · 08 | in-progress |
| 13 | [Komposisi tampilan kontekstual](integration.md#s13) | Slice 7 · 08 | in-progress |
| 14 | [Pemulihan sumber dan sesi](quality.md#s14) | Slice 8 · 09 | in-progress |
| 15 | [Diagnostik lokal dan kegagalan simpan](quality.md#s15) | Slice 9 · 09 | in-progress |
| 16 | [Stabilitas sesi dan aksesibilitas](quality.md#s16) | Slice 10 · 09 | in-progress |
| 17 | [Validasi rilis mandiri](quality.md#s17) | Slice 11 · 10 | in-progress |

## Epics

- [Fondasi teknis dan kontrak](foundation.md) · 1 done, 3 in-progress
- [Jendela dan alur shell](shell.md) · 4 in-progress
- [Preferensi dan pemulihan](preferences.md) · 2 in-progress
- [Integrasi internal](integration.md) · 3 in-progress
- [Ketahanan dan penerimaan](quality.md) · 4 in-progress

## Batas v1

Hanya shell. Semua perluasan di luar §2 ditunda, termasuk Mini App, paket, SDK, distribusi publik dan layanan daring. Perubahan entri hanya di memori profil uji. Nomor dua digit di Phase mengikuti §10. S07 membawa jalur Tambah Aplikasi dari tahap 05 ke akhir 04 agar navigasi nyata terbukti sejak awal.

Seluruh desain dan [enam keputusan hasil review](../../plan/development-progress.md#review-rc) sudah dikonfirmasi untuk perencanaan. Status `in-progress` di sini hanya menandakan spesifikasi telah dicatat. Penyelesaian development dihitung dari scope yang sudah `done`. Status tiap spesifikasi dan catatan sesi tersedia di tabel progres. Lihat [urutan development](../../plan/development-order.md), [timeline](../../plan/development-timeline.md), [progres](../../plan/development-progress.md) dan [matriks keterlacakan](../../plan/requirements-traceability.md).

## Legend

- `planned` berarti belum dimulai. Label `needs a decision` menunjuk ke `/architect`. Kotak bertanda `(spec)` melacak desain.
- `in-progress` bisa berarti spesifikasi sudah dicatat. Kotak Build, Verify dan Test tetap kosong hingga ada pekerjaan nyata. Tugas rinci ada di Build plan. Kotak pertama yang kosong menyarankan langkah berikutnya.
- `done` mengikuti keputusan penyelesaian Anda dan bukti tier. `existing` untuk fitur sebelum alur kerja, `dropped` untuk riwayat pembatalan. `Assumed` memerlukan ratifikasi.
- Tanpa tag, pendekatan dan tier mengikuti header. S03 memakai `/audit` sesudah proyek ada. Tautan kode menyusul ketika implementasi tersedia.

## Keputusan build-first

[S01 lulus G00a](../../plan/development-waves/S01/final-report.md). Parent memverifikasi main dan menyerahkan S02 kepada Gelombang 02. Gelombang 02 sampai 05 memakai adapter terbatas dan menjalankan tes lokal setiap scope. Tugas geometri, aksesibilitas dan keputusan host yang terbuka dipindahkan ke [S16](quality.md#s16) dalam Gelombang 06. S16 memerlukan [G00b](../specs/0001-technical-feasibility/verify.md#g00b) sebelum G09c. S17 bergantung pada keduanya. Semua AC dan gate lokal tetap wajib.
