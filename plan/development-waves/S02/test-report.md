# Uji S02 · bundle · pra perbaikan

Sesi S02-test01, penguji independen, delegated helper Codex, Sol medium sesuai penugasan. Leader menjalankan tahap utama. Revisi sumber `89b13613618cd45d4b335ae91d2aaded11fad2d7` pada main. Bukti ini terbatas pada revisi awal. Parent meminta perbaikan dua [temuan review](review-report.md) dan pengujian baru sebelum keputusan G01a.

| Kriteria | Harapan | Hasil | Perintah | Exit | Bukti | Status |
| --- | --- | --- | --- | --- | --- | --- |
| T1 dan T3 | Build mandiri | Dua direktori baru di /private/tmp, masing masing berisi app dari Git. Blood 0.0.23 dengan CLT dan cache paket terpasang | `git archive 89b13613618cd45d4b335ae91d2aaded11fad2d7 app` disalurkan ke `tar -xf - -C "$dir"` lalu `sh app/build.sh R` dan `sh app/build.sh U` di salinan masing masing | 0 | SHA256 di bawah | PASS |
| T2 dan T3 · AC-25 | Uji profil dijalankan | Tiap target menjalankan 3 tes, lulus 3, skipped 0, gagal 0 | `sh app/build.sh R --test` dan `sh app/build.sh U --test` dengan `BLOOD_NO_VERDICT_CACHE=1 blood test --frozen` di skrip | 0 | HOME relatif dan kosong, preferensi lama, tautan simbolis | PASS |
| T1 dan T2 · AC-10 | Identitas O02 dan inti bersih | Workspace dan WorkspaceTest arm64, versi 0.1.0 build 1. ID sesuai O02. Setiap bundle memuat plist, executable dan CodeResources. 14 tautan sistem per executable. Hanya U memuat Workspace Uji | `plutil -p`, `find`, `lipo -archs`, `otool -L`, `strings -a` | 0 | Pencarian BloodMiniApps, profile_tests, /Users/, /private/tmp/, Tables.blood, Notes.blood, ViewProvider, GPUI, WebView kosong di R | PASS |
| T2 · AC-10 | Dependensi sama | 8 paket terkunci. Enam berkas utama per staging, satu main.blood tiap target. Graf identik, skipped=0 | `blood map --deps --frozen`, `cmp`, `shasum -a 256` | 0 | Hash graf dan lock di bawah | PASS |
| T1–T3 · AC-01 dan AC-25 | Peluncuran luring di luar proyek | R U R U satu per satu, empat jendela 960 × 640 masing masing satu per PID. Keluar normal. ID host io.github.ojiepermana.workspace dan io.github.ojiepermana.workspace.test | `sh app/smoke.sh "$R" "$U"` di salinan R | 0 | HOME sementara, jaringan dan akses profil tetangga ditolak, hasil isolasi lulus | PASS |
| T2 · AC-25 | Penanda dua arah bertahan | Dua peluncuran tambahan U lalu R, satu jendela 960 × 640 per proses. Enam penanda cocok setelah setiap proses keluar | `sh ../sentinel.sh "$R" "$U"` di salinan R | 0 | Kontrol independen di bawah | PASS |

## Bukti

Masing masing variabel R dan U menunjuk baris pertama keluaran build target. Variabel DEVELOPER_DIR menggunakan /Library/Developer/CommandLineTools. Hash cocok dengan [laporan pengembangan](development-report.md).

| SHA256 | Nilai |
| --- | --- |
| R | `8418fc1342dd78157ede1ed6ff5f202849287847b38d5f90b80b70cac85e71bb` |
| U | `18d02323b65ebde9da028dda36aefdf7c073c7e74db7a9e3ae6bf340cf004d5a` |
| Graf | `c6d44d2cb3bbe02424d82bda56ee04e639c8cab7be2fb03ce9fbd8ee74fddade` |
| Lock | `6d64c775894d3166baa8347ece9fbce0757e01801367459d4b907cd643880a75` |

Kontrol sementara di luar repo mengambil fungsi peluncuran sampai pemeriksaan direktori Logs. Penguji membuat referensi UUID berbeda untuk preferences.json, Recovery/probe dan Logs/probe milik masing masing ID, lalu menyalin kedua profil sebelum peluncuran. Memindahkan satu preferensi membuat pemeriksa menolak profil. Setelah kontrol dikembalikan, pemeriksa memakai test -f dan cmp untuk semua penanda sebelum peluncuran dan sesudah setiap proses. Tidak ada pengisian ulang sesudah aplikasi berjalan.

## Batas dan tindak lanjut

K02 mengacu pada pemeriksaan instalasi awal oleh pengembang. Pemilik menduga PoC belum dibuat. Riwayat PoC belum terverifikasi dan artefak pembanding tidak tersedia. Pengukuran percobaan jaringan serta Beranda lengkap mengikuti tahap integrasi. Keenam peluncuran selesai tanpa perlombaan host yang teramati.

Leader menangani risiko pengisian ulang penanda dan wait tanpa batas di app/smoke.sh. Setelah perubahan, ulangi review dan pengujian pada SHA baru. Pemulihan memakai artefak sebelumnya yang terverifikasi dan mempertahankan profil masing masing.

| Repo | Branch | Commit dan subjek | Berkas | Task | Publikasi |
| --- | --- | --- | --- | --- | --- |
| workspace | main | 89b1361 feat(s02): bangun dua bundle Blood arm64 dengan bootstrap dan profil terpisah | app/ | bundle | Lokal |

## Handoff pra perbaikan

```yaml
scope_id: S02
role: tester
task_id: bundle
stage: test
revision: 89b13613618cd45d4b335ae91d2aaded11fad2d7
session: {id: S02-test01, parent: /root, mode: session, kind: delegated-helper}
placement: coordinated-task
status: PASS
criteria: [T1, T2, T3]
checked_left_alone: [G00a, S02-design, S02-develop, S02-review]
changed_files: [plan/development-waves/S02/test-report.md]
commits: []
evidence: plan/development-waves/S02/test-report.md
next_action: Leader membuka ulang pengembangan untuk kedua catatan review sebelum verifikasi baru.
```

## Uji final setelah perbaikan · S02-test02

Penguji independen pada main `845ffdc23c055a7a4aa6f95c2b37a7c344f64874`. Satu salinan `git archive HEAD app` per target diekstrak di dua direktori baru di /private/tmp. Lingkungan memakai `DEVELOPER_DIR=/Library/Developer/CommandLineTools` dan Blood 0.0.23 d1b78d0b, store ce5d0f30. R dan U menunjuk baris pertama keluaran build masing masing.

| Kriteria | Harapan | Hasil dan bukti | Perintah | Exit | Status |
| --- | --- | --- | --- | --- | --- |
| T1–T3 · AC-01 | Build arm64 dan satu jendela per proses | Workspace dan WorkspaceTest versi 0.1.0 build 1 lolos verifikasi tanda tangan. Satu rangkaian R U R U menghasilkan satu jendela 960 × 640 per PID dan empat terminasi normal | `sh app/build.sh R`, `sh app/build.sh U`, `lipo -archs`, `sh app/smoke.sh "$R" "$U"` | 0 | PASS |
| T1–T3 · AC-10 | R mandiri dan inti sama | Tiga berkas per bundle dan 14 tautan sistem. Hanya U memuat Workspace Uji. Kedua executable bebas string /Users/, /private/tmp/, BloodMiniApps, profile_tests, Tables.blood, Notes.blood, ViewProvider, GPUI dan WebView. Lima masukan bersama identik. SHA256 R, U, graf dan lock sama dengan keempat nilai di bagian Bukti | `plutil -p`, `find`, `otool -L`, `strings -a`, `blood map --deps --frozen`, `cmp`, `shasum -a 256` | 0 | PASS |
| T2–T3 · AC-25 | Uji profil dijalankan tanpa cache hasil | 3/3 per target, skipped 0, failed 0 | `sh app/build.sh R --test`, `sh app/build.sh U --test` | 0 | PASS |
| T2–T3 · AC-25 | Luring dan isolasi dua arah | ID plist dan proses cocok dengan io.github.ojiepermana.workspace dan io.github.ojiepermana.workspace.test. Sandbox menolak jaringan serta akses profil tetangga. Enam penanda sesuai setelah R kedua dan U kedua | Rangkaian smoke yang sama di salinan R | 0 | PASS |
| BUG-001 | Deteksi kehilangan penanda | intact 0, missing 2 | `sh app/tests/smoke_controls.sh` | 0 | PASS |
| BUG-002 | Teruskan kegagalan anak dan batasi waktu tunggu | failed 7, hung 124. Pesan memuat ID R dan PID setelah batas lima detik | Rangkaian kontrol yang sama | 0 | PASS |

Tidak ada temuan baru. K02 memakai [pemeriksaan host awal](development-report.md#keputusan-o02) yang tidak menemukan konflik. Pemilik menduga PoC belum dibuat. Artefak PoC historis tidak tersedia untuk pembandingan langsung. Periksa kembali jika artefak muncul. Beranda lengkap dan jumlah upaya jaringan per PID tetap memerlukan uji integrasi.

### Handoff final penguji

```yaml
scope_id: S02
role: tester
task_id: bundle
workstream: bundle
stage: test
repo: workspace
branch: main
revision: 845ffdc23c055a7a4aa6f95c2b37a7c344f64874
session: {id: S02-test02, parent: /root, mode: session, kind: delegated-helper}
placement: coordinated-task
skill_and_mode: test
status: PASS
criteria: [T1, T2, T3, AC-01, AC-10, AC-25, BUG-001, BUG-002]
checked_left_alone: [G00a, S02-design, S02-develop, S02-verify]
changed_files: [plan/development-waves/S02/test-report.md]
commits: []
evidence: plan/development-waves/S02/test-report.md
open_issues: []
next_action: Leader mengevaluasi G01a berdasarkan hasil S02 dan batas bukti K02.
```
