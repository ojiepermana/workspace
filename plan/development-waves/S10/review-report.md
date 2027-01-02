# Review, main, 2027-01-02 · S10-review01

**Reviewed by**: gpt-6.2-sol high (penulis gpt-6.3-astra, sesuai penugasan Leader)
**Scope**: 7 berkas, main `a17cffef..9ae5aeec`, di luar keluaran Graphify
**Verdict**: Changes requested

## Ringkasan

S10 menggabungkan penulisan geometri dengan preferensi dan membekukan perubahan selama keputusan keluar. Dua jalur adapter masih melanggar AC-21 dan RC1 dalam urutan yang dapat disimulasikan di G06b. Temuan berasal dari penelusuran kode pada revisi yang ditinjau.

## Major

### 🟠 Sampel transisi sesaat sebelum fullscreen menggantikan frame stabil, `app/core/window.blood:231`

**Masalah**
Pada area kerja 1280 × 760 dan layar 1280 × 800, ambil dua sampel normal identik A (80, 60, 850, 520). Ambil satu sampel B (10, 10, 1200, 740) saat jendela membesar, lalu frame penuh (0, 0, 1280, 800) sebelum 300 ms. Di baris 307 sampai 309, B lolos sebagai kandidat normal. Saat frame penuh tiba, baris 279 memanggil `suspend_frame` sebelum mengganti mode. Baris 232 sampai 235 langsung memanggil `collect` dan menyalin B ke preferensi meski `life.normal` masih A. Sampel fullscreen berikutnya hanya menghapus kandidat.

**Dampak**
Keluar saat fullscreen menyimpan ukuran peralihan B. Pada wake atau saat keluar dari fullscreen, pemulihan juga memakai B sebagai posisi terakhir. Pengguna kehilangan ukuran normal A sesuai urutan AC-21 dan aturan geometri 0005.

**Perbaikan**
Saat terdeteksi fullscreen, pertahankan sampel normal stabil terakhir. Pisahkan perlakuan ini dari perpindahan terakhir sebelum minimize. Uji urutan A, A, B, fullscreen, keluar melalui jalur klasifikasi yang sama dengan `read_host`. Periksa dokumen pada proses kedua serta regresi pindah sebelum minimize. G06b dapat memeriksa urutan sintetis ini sekarang. S16 G00b tetap mengukur animasi fisik pada dua monitor.

### 🟠 Modal gagal simpan melewati pemulihan area kerja, `app/core/window.blood:267`

**Masalah**
Setelah minimize, Cmd+Q dan gagal simpan, ubah monitor selama `.AwaitChoice`. Misalkan host memberikan area baru (0, 0, 1280, 800) dengan origin lama (−1300, 80) dan ukuran 900 × 500. Baris 267 sampai 269 hanya menjalankan `sample_window` lalu kembali. Irisan kosong membuat `screen_valid` tetap salah. Jalur penempatan di baris 285 sampai 303 hanya aktif saat `.Running`. Reopen meminta tampil lagi pada posisi yang sama. Bila hanya sebagian kecil jendela beririsan, fokus bisa dianggap siap saat kedua tombol masih di luar area kerja.

**Dampak**
Selama host mempertahankan posisi tersebut, `modal_ready` memblokir keputusan atau fokus berada pada kontrol di luar layar. RC1 mensyaratkan pemulihan area kerja pada handle yang sama agar pengguna bisa menyelesaikan proses keluar.

**Perbaikan**
Saat menunggu keputusan, hitung penempatan aman untuk tampilan modal pada layar yang tersedia. Pertahankan snapshot preferensi yang sudah dibekukan. Aktifkan kedua pilihan setelah host mengonfirmasi geometri, visibilitas dan fokus. Di G06b, simulasikan layar terlepas saat menunggu keputusan, Reopen, konfirmasi posisi baru, lalu kedua cabang keyboard secara terpisah. Periksa handle tetap sama, isi snapshot tetap identik dan pelepasan terjadi sekali. Dock fisik dan cabut monitor pada host terintegrasi tetap milik S16 G00b.

## Kekuatan

* Perhitungan area kerja menggabungkan batas aman dan area terlihat dalam pt. Uji mencakup origin negatif, skala campuran dan layar di bawah minimum.
* Pembekuan snapshot sebelum retry dan pembandingan byte di proses terpisah memeriksa perlindungan preferensi saat pengguna melewati simpan.

## Cakupan pengujian

Laporan pengembangan mencatat 81/81 untuk R dan U, pengujian disk serta pengamatan keyboard di satu layar. Reviewer memeriksa sumber dan laporan. Tester menjalankan build dan regresi secara terpisah. Fixture fullscreen di `app/tests/restoration.sh:54` memasok mode transisi secara langsung sehingga melewati klasifikasi dan pengambilan kandidat oleh adapter. Fixture modal mengirim status layar valid setelah Reopen sehingga luput memeriksa pemulihan pada monitor yang berubah.

# Review, main, 2027-01-02 · S10-review02

**Reviewed by**: gpt-6.2-sol high (penulis gpt-6.3-astra, metadata dikonfirmasi Leader)
**Scope**: 9 berkas, main `a17cffef..16542b7a`, di luar keluaran Graphify
**Verdict**: Changes requested

## Ringkasan

Kedua reproduksi awal BUG-001 kini tertangani. Pasangan normal terakhir bertahan ketika sampel berikutnya langsung memasuki transisi atau fullscreen. Modal memulihkan posisi dan menunggu konfirmasi sebelum kedua pilihan aktif. Namun satu pembacaan metrik yang gagal di tengah urutan fullscreen masih mempromosikan sampel animasi ke dokumen.

## Major

### 🟠 Hilangnya metrik di tengah transisi menyimpan ukuran animasi, `app/core/window.blood:242`

**Masalah**

Gunakan urutan pada `app/tests/restoration_tests.blood:157` dengan satu panggilan `missing_display` sesudah B, sebelum fullscreen. Setelah A, A, B, nilai `life.normal` masih A dan `life.mode` masih Normal. Saat `window_display` gagal sekali, `missing_display` memanggil `suspend_frame`. Baris 232 sampai 235 mengambil B langsung ke `prefs.active.normalFrame` dan `restore.last` meski B belum terkonfirmasi. Kandidat kemudian kosong sehingga baris 276 melewatkan perlindungan ketika fullscreen tiba. Flush menulis B.

**Dampak**

Saat konfigurasi layar berubah di tengah animasi, pengguna dapat kehilangan posisi dan ukuran normal A pada peluncuran berikutnya. Ini melanggar aturan metrik hilang pada 0010 dan frame stabil AC-21 dari 0005. Urutannya dapat diuji di G06b dengan metrik terkendali.

**Perbaikan**

Untuk metrik hilang, ambil hanya pasangan normal terkonfirmasi bila tersedia dan pertahankan frame sah terakhir bila pasangan belum ada. Gunakan aturan yang sama dengan jalur transisi di baris 276. Pertahankan regresi perpindahan terakhir sebelum minimize. Sisipkan kegagalan metrik antara B dan fullscreen pada fixture proses, lalu periksa byte dokumen setelah keluar serta ukuran pada proses berikutnya. Periksa juga pasangan perpindahan stabil sebelum metrik hilang.

## Kekuatan

* Jalur `observe_choice` menahan keputusan pada irisan satu pt dan membuka kedua pilihan sesudah posisi terkonfirmasi pada handle yang sama. Snapshot tetap beku.
* Uji proses fullscreen kini menggunakan klasifikasi adapter yang sama dengan produk dan membandingkan byte di disk.

## Cakupan pengujian

Reviewer menelusuri sumber dan laporan pada revisi ini. Tester menjalankan build secara terpisah. Bukti mencatat 84/84 untuk R dan U serta dua pilihan keyboard setelah gangguan posisi pada satu layar. Kasus metrik hilang di `app/tests/restoration_tests.blood:68` memakai frame yang sudah stabil tanpa kandidat. Fixture di `app/tests/restoration.sh:66` menjalankan pelepasan layar dalam proses baru. Keduanya melewatkan kegagalan di tengah animasi. Dua monitor fisik dan wake alami tetap dijadwalkan di S16 G00b.

# Review, main, 2027-01-02 · S10-review03

**Reviewed by**: gpt-6.2-sol high (penulis gpt-6.3-astra, metadata dikonfirmasi Leader)
**Scope**: 10 berkas, main `a17cffef..7b00fc0c`, di luar keluaran Graphify
**Verdict**: Approve

## Ringkasan

Perbaikan BUG-001 dan BUG-002 memenuhi kontrak lokal G06b pada urutan yang dilaporkan. Saat metrik hilang di tengah pembesaran, `suspend_stable` mengambil pasangan normal terakhir atau menjaga nilai sebelumnya jika pasangan belum tersedia. Pada RC1, modal menunggu konfirmasi posisi dan fokus pada handle yang sama sebelum menerima keputusan.

## Kekuatan

* Interupsi kedua saat kandidat sudah kosong menjaga frame yang dipilih pada interupsi pertama. Jalur minimize masih mengambil perpindahan terakhir.
* Pemulihan modal menguji posisi tanpa irisan dan irisan satu pt. Kedua keputusan memakai snapshot yang dibekukan saat flush.

## Cakupan pengujian

Reviewer menelusuri sumber, fixture dan bukti pada revisi ini. Tester menjalankan build secara terpisah. Laporan pengembangan mencatat 85/85 pada R dan U, 13 kontrol negatif, sebelas proses pemulihan, regresi G06a dan kedua jalur keyboard setelah minimize. Uji `app/tests/restoration_tests.blood:221` mencakup dua interupsi dengan dan tanpa pasangan terkonfirmasi. Kasus `interrupted` membandingkan byte berkas sesudah keluar dan proses `detach` memeriksa frame yang dimuat kembali. Bukti dua layar fisik, animasi fullscreen, wake alami dan Dock terintegrasi masih menunggu S16 G00b. S15 mengulang AC-24 dengan sesi aktif.
