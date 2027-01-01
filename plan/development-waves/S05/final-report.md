# Serah terima S05 · Siklus jendela tunggal

G03 lulus pada lingkup lokal [0005](../../../docs/specs/0005-window-lifecycle.md). Basis main `de9057dbf7b28475a8620949d7616d3c5729d45b`, [G02](../S04/final-report.md). Revisi teknis `5bf3f9ee003e008d325b8e367a7fba43d5f84a82`, tree app `8a13ebf951e32c53a9566245d695199a2819ccaa`. Seluruh perubahan lokal. Parent memegang publikasi. Tidak ada PR, merge atau push dalam sesi ini.

## Hasil pada revisi teknis

| Kriteria | Pengamatan | Bukti |
| --- | --- | --- |
| T1 · AC-01, AC-22 | MAIN tunggal, pemulihan mempertahankan handle. Empat proses baru memiliki satu jendela masing masing | [Verifikasi](development-report.md) dan [uji](test-report.md) |
| T2 · AC-19, AC-22 | Blur menutup input. Hide, minimize dan sleep terkontrol menjeda sesi. Pemulihan menunggu layar terkonfirmasi. Penggantian kontrol selama panel terbuka menolak aksi lama | [Tes siklus](../../../app/tests/lifecycle_tests.blood) dan [sesi](../../../app/tests/sessions_tests.blood) |
| T3 · AC-03, AC-21 | Sampel stabil menerima perubahan posisi dan skala. Sampel di luar layar, transisi dan fullscreen mempertahankan geometri normal | [Kasus posisi](../../../app/tests/lifecycle_tests.blood) |
| T4 · AC-20, AC-22 | Tiga jalur keluar, duplikat tertahan, satu pelepasan. Lima urutan enam putaran mencakup kegagalan dari minimize, pilihan awal, penolakan input dini, Reopen, aktivasi tanpa Reopen dan Wake | [Review](review-report.md) dan [pengujian](test-report.md) |

Leader menjalankan sh app/check.sh dan git diff --check dengan exit 0. Dua profil lulus 53/53 tanpa skip. Per profil terdapat 126 baris peta, delapan paket, sepuluh relasi dan 14 pustaka. Kedua executable arm64 lulus kontrol G01b. sh app/build.sh R dan U serta sh app/smoke.sh "$R" "$U" keluar 0. Empat PID 14400, 14441, 14500 dan 14540 membuka satu jendela 1100 × 700 setiap proses. Pengamat tidak berinteraksi dengan probe lama.

U di HOME sementara terpisah memakai WORKSPACE_FAIL_FIRST_FLUSH=1, jaringan ditolak. Sesudah tiap permintaan NSRunningApplication.terminate, tunggu 1,2 detik dan ukur melalui CGWindowListCopyWindowInfo. PID 14636 mempertahankan satu jendela 34806 dua kali, tidak ada preferences.json, pengamat keluar 0. Pengamat menghentikan proses uji itu dengan TERM setelah pengukuran. Bukti ini hanya mengamati jendela yang masih hidup. Keputusan keyboard dan pelepasan dibuktikan terpisah lewat Runner tanpa layar.

## Riwayat lokal dan tanggung jawab

| Commit main · lifecycle | Perubahan | Verifikasi |
| --- | --- | --- |
| `0a25346e37611fd36c31593c1d546659550ac74e` | feat(s05) · satu jendela, izin input, keputusan keluar. app/core/bootstrap, lifecycle, window, app/test/main, daftar input dan tes lifecycle serta sesi | 49/49. [BUG-001](bugs/BUG-001.md) |
| `078573bf47ac3f73fd3e47f8e1d2b92203cf4639` | fix(s05) · pemulihan modal dan penjagaan fokus di window dan tes lifecycle | 51/51. [BUG-002](bugs/BUG-002.md) dan [BUG-003](bugs/BUG-003.md) |
| `5bf3f9ee003e008d325b8e367a7fba43d5f84a82` | fix(s05) · aktivasi tanpa Reopen di lifecycle, window dan tes lifecycle | 53/53. [BUG-004](bugs/BUG-004.md) |
| Penutupan | Laporan dan checklist, matriks bukti serta lima keluaran Graphify portabel | git log -1 --format=%H -- plan/development-waves/S05/final-report.md |

Sesi teknis terdelegasi langsung ke Leader Codex. Semua model terverifikasi lewat metadata host. Penulis utama gpt-6.3-astra high. S05-dev01 sampai dev03 memeriksa API dan staging. S05-debug01 sampai debug04 membuktikan gejala pada salinan. Semua memakai Astra high. Reviewer independen gpt-6.2-sol high meminta dua putaran revisi. S05-review03 memeriksa rentang penuh. S05-test01 menjalankan pengujian terpisah pada Astra medium. Graphify memakai Astra medium untuk ekstraksi semantik dan pemetaan deklarasi Blood tambahan karena detektor melewatkan ekstensi .blood.

## Batas integrasi

Pin G00a tetap sementara. [Keterbatasan dan usulan Blood UI](development-report.md#batas-dan-usulan-untuk-s16) berlaku untuk visibilitas, pemulihan, fullscreen dan observasi daya. S10 menangani penyesuaian frame serta penulisan nyata. S12 memeriksa penyedia terintegrasi. S16 mengulang V2 sampai V4, Dock, sleep, dua layar dan fokus modal fisik di G00b. Jika gagal, bandingkan terhadap G02 di salinan terpisah dengan pin yang sama, pertahankan profil dan tahan gate terkait. S06 melanjutkan token dan kontrol tanpa mengubah kontrak siklus.
