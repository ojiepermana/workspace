# Review, main, 2027-01-01

**Reviewed by** Astra high, sesi independen `S02-review01`. Penulis Sol high.
**Scope** S02, tugas `bundle`, 22 berkas pada `main` dari `29aff51889d538bcb924c6187ca2159ea71bc052` sampai `89b13613618cd45d4b335ae91d2aaded11fad2d7`. Jumlah ini mencakup lock dan lima keluaran Graphify.
**Verdict** Approve with nits

## Ringkasan

Dua titik masuk Blood memilih identitas masing masing saat build dan memakai satu bootstrap Blood Native UI. [Bukti pengembangan](development-report.md) mendukung pembukaan kedua bundle arm64 di luar checkout serta isolasi profil untuk [S02](../../../docs/specs/0002-project-foundation/index.md). Dua temuan ringan menyangkut ketahanan skrip uji. K02 hanya mencakup instalasi dan registrasi yang tersedia pada host. Identitas historis PoC tetap belum diketahui.

## Minor

### 🟡 Uji dapat memulihkan sendiri penanda yang hilang, `app/smoke.sh:58`

**Masalah** Setiap kali aplikasi keluar, skrip menulis ketiga penanda bila `preferences.json` tidak ada. Jika peluncuran kedua menghapus preferensi, skrip mengembalikan isinya sebelum pemeriksaan akhir.
**Dampak** Uji dapat melaporkan bahwa penanda bertahan meskipun aplikasi menghapusnya. Kode Blood saat ini hanya menyiapkan direktori.
**Saran** Pisahkan pengisian sesudah peluncuran pertama dari pemeriksaan pada peluncuran berikutnya. Uji kontrol dengan menghilangkan satu penanda sementara dan pastikan pemeriksaan gagal.

### 🟡 Penantian keluar tidak dibatasi, `app/smoke.sh:54`

**Masalah** Pengamat membatasi waktu pencarian jendela. Setelah permintaan keluar diterima, `wait` dapat terus menunggu jika aplikasi tidak selesai.
**Dampak** Satu aplikasi yang macet dapat menghentikan seluruh urutan uji tanpa hasil akhir.
**Saran** Batasi waktu keluar dan laporkan target serta PID jika waktu habis. Pertahankan pembersihan khusus proses yang diluncurkan skrip.

## Kekuatan

* Build menyalin tepat satu titik masuk. Berkas tes hanya ikut pada jalur `--test` yang selesai sebelum bundling. ID untuk plist berasal dari konstanta target yang juga dipakai untuk profil.
* Pengamat membandingkan ID proses dengan nilai O02 yang terpisah dari logika pembentukan plist. Sandbox menolak akses profil tetangga di kedua arah.

## Cakupan uji

Pemeriksaan baca saja atas `git diff HEAD^ HEAD`, `git diff --check HEAD^ HEAD`, `sh -n app/build.sh` dan `sh -n app/smoke.sh` selesai dengan exit 0. Versi CLI `0.0.23`, compiler `d1b78d0b`, store `ce5d0f30`, SHA256 lock dan ekstraksi kedua ID cocok dengan laporan. Graph memuat sembilan sumber Blood dan skrip serta laporan pengembangan.

Tiga tes Blood per target mencakup HOME kosong atau relatif, penyiapan ulang dengan preferensi tersimpan dan penolakan tautan simbolis pada akar profil. Laporan pengembangan mencatat hasil peluncuran luring dan pengulangan dari lokasi kedua. Reviewer tidak menjalankan ulang build, tes Blood atau UI. Tester independen memeriksa hasil aktual sebelum keputusan G01a. Penolakan akses jaringan oleh sandbox membuktikan aplikasi dapat berjalan luring. Pengukuran jumlah percobaan jaringan tetap terbuka untuk verifikasi terintegrasi.

## Review kedua, main, 2027-01-01

**Reviewed by** Astra high, sesi independen `S02-review02`. Penulis seluruh sumber S02 adalah Sol high sesuai konfirmasi Leader.

**Scope** S02, tugas `bundle`, 21 berkas di luar satu lock dan lima keluaran Graphify. Basis `origin/main` dan `HEAD~2` sama di `29aff51889d538bcb924c6187ca2159ea71bc052`. Revisi akhir `845ffdc23c055a7a4aa6f95c2b37a7c344f64874`.

**Verdict** Approve

### Ringkasan

Kedua temuan awal sudah ditangani dalam [skrip pengujian](../../../app/smoke.sh). Pengujian tanpa layar mendeteksi penanda yang hilang dan proses yang macet. Tidak ada temuan baru untuk tahap fondasi.

### Kekuatan

* [BUG-001](bugs/BUG-001.md) selesai. Pada baris 71 sampai 95, setiap profil mendapat tiga penanda hanya sekali. Setelah R kedua dan U kedua, `cmp` membaca keenam berkas dan membandingkan seluruh isinya.
* [BUG-002](bugs/BUG-002.md) selesai. Pada baris 54 sampai 66, setelah permintaan keluar, skrip memeriksa PID anak hingga 50 interval 0,1 detik. Saat tenggat tercapai, skrip melaporkan ID serta PID. Saat anak telah berhenti, skrip meneruskan kode keluarnya dan mengosongkan PID sebelum pemeriksaan berikutnya.
* Kedua akar memilih ID profil dan metadata dari konstanta yang sama. Pengamat memeriksa identitas proses dengan nilai O02 terpisah. Cabang `--test` berhenti sebelum pengemasan.

### Cakupan uji dan bukti

| Kriteria | Harapan | Hasil | Perintah atau inspeksi | Exit | Bukti | Status |
| --- | --- | --- | --- | --- | --- | --- |
| Cakupan | Seluruh perubahan S02 | Dua commit lokal, tanpa perubahan lain saat mulai | `git diff HEAD~2 HEAD`, `git diff --check HEAD~2 HEAD`, `git status --short` | 0 | 27 berkas termasuk keluaran otomatis dan lock | PASS |
| AC-01 dan AC-10 | Inti dan resep build tetap | Sumber Blood, lock dan build identik dengan revisi pertama. CLI dan SHA256 lock cocok dengan [resep](development-report.md) | `git diff --exit-code HEAD^ HEAD -- 'app/*.blood' app/package.lock app/build.sh`, `blood --version`, `shasum -a 256 app/package.lock` | 0 | Blood 0.0.23, d1b78d0b, ce5d0f30 | PASS |
| AC-25 | Sintaks valid | Ketiga skrip lolos | `sh -n` per skrip | 0 | build.sh, smoke.sh, tests/smoke_controls.sh | PASS |
| Kedua perbaikan | Sukses, kehilangan penanda, kegagalan anak dan tenggat dapat dibedakan | intact 0, missing 2, failed 7, hung 124 dengan ID R serta PID | `sh app/tests/smoke_controls.sh` | 0 | [Kontrol tanpa layar](../../../app/tests/smoke_controls.sh) | PASS |

Kontrol mengganti peluncur dan pengamat host dengan simulasi. Reviewer tidak menjalankan build, tes Blood atau UI. [Laporan pengembangan](development-report.md) mencatat empat peluncuran setelah perbaikan. [Laporan pengujian awal](test-report.md) hanya berlaku untuk revisi pertama. Penguji independen perlu mengulangi pengujian pada revisi akhir sebelum Leader memutuskan G01a.

K02 terbatas pada instalasi, registrasi dan profil yang dapat diperiksa. Pemilik menduga PoC belum dibuat. Identitas historisnya tetap tidak diketahui. Jika artefak tersedia, periksa kembali kedua ID sebelum digunakan. Audit dependensi lanjutan mengikuti S03. Pengukuran upaya jaringan dan Beranda lengkap tetap mengikuti tahap integrasi.

### Handoff review kedua

```yaml
scope_id: S02
role: reviewer
workstream: bundle
task_id: bundle
stage: review
repo: workspace
branch: main
revision: 845ffdc23c055a7a4aa6f95c2b37a7c344f64874
dependency_revisions: {S01: 29aff51889d538bcb924c6187ca2159ea71bc052}
session: {id: S02-review02, parent: /root, mode: session, kind: delegated-helper}
placement: upstream-delegated
skill_and_mode: check review
status: PASS
summary: Approve. Kedua perbaikan terverifikasi tanpa layar.
route: {runtime: codex, family: astra, profile: sol, requested_model: gpt-6.3-astra, requested_effort: high, verification: Leader}
authors: [sol]
criteria: [AC-01, AC-10, AC-25, BUG-001, BUG-002]
checked_left_alone: [G00a, S02-design, S02-develop, S02-verify]
questions: []
artifact_paths: [plan/development-waves/S02/review-report.md]
changed_files: [plan/development-waves/S02/review-report.md]
commits: []
no_changes: false
commands:
  - {command: "git diff --check HEAD~2 HEAD", exit_code: 0}
  - {command: "sh app/tests/smoke_controls.sh", exit_code: 0}
evidence: plan/development-waves/S02/review-report.md
open_issues: []
next_action: Leader memproses laporan dan menugaskan penguji independen pada revisi akhir.
```
