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
