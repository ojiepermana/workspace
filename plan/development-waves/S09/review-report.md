# Review, main, 2027-01-02 · S09-review01

**Reviewed by**: gpt-6.2-sol (penulis gpt-6.3-astra, sesuai penugasan Leader)
**Scope**: 12 berkas, main `2f3a47f4..d45a223`, di luar keluaran Graphify
**Verdict**: Changes requested

## Ringkasan

S09 menyimpan pilihan bilah status melalui satu transaksi per profil dan mempertahankan cadangan saat sinkronisasi direktori gagal. Pengujian berurutan lulus pada kedua target. Dua urutan operasi lintas proses dapat membuat aplikasi menyatakan transaksi selesai ketika peluncuran selanjutnya akan memulihkan pilihan berbeda.

## Major

### 🟠 Pembacaan target dan penanda dapat melintasi dua transaksi, `app/core/preference_store.blood:39`

**Masalah** — `load_disk` membaca target di baris 39 dan penanda di baris 51. Hanya penulis yang mengambil lock di baris 112–115. Mulai dengan A terkonfirmasi dan B kandidat sesudah kegagalan SyncDir. P2 membaca B lalu berhenti sebelum membaca penanda. P1 memilih A kembali dan sukses menyimpan A serta menghapus penanda. Saat dilanjutkan, P2 membaca penanda yang sudah hilang dan memilih B sebagai nilai terkonfirmasi di baris 46–47 dan 68.

**Dampak** — P2 menampilkan B tanpa peringatan meski A tersimpan. Pemeriksaan baris 117 baru terjadi saat menyimpan, sehingga percobaan ulang dengan snapshot lama terus gagal. Jalur ini melanggar RC3 butir 5.

**Perbaikan** — Baca target dan penanda dalam satu bagian yang terlindung dari penulis profil. Gunakan mekanisme yang memungkinkan pembacaan versi asing tanpa membuat berkas di profil. Uji dua proses dengan jeda terkontrol sesudah pembacaan target dan pastikan hasil pembaca selalu A pada urutan tersebut.

### 🟠 Retry FinalSync mengabaikan penanda transaksi baru, `app/core/preference_store.blood:139`

**Masalah** — Sesudah kegagalan FinalSync, lock dilepas. Saat retry, baris 117 memeriksa byte target. Baris 118 melewati pemeriksaan penanda untuk tahap FinalSync. Misalnya P1 menulis B, menghapus penanda lalu gagal pada FinalSync. P2 membuka B, berhasil menyimpan C, kemudian kembali menulis B dan gagal pada SyncDir. Target kembali identik dengan B dan penanda kini berisi C. Retry P1 lolos, menyinkronkan direktori dan menghapus status dirty di memori pada baris 141–146 meski penanda C tetap di disk.

**Dampak** — P1 melaporkan simpan berhasil. Peluncuran berikutnya memulihkan C sesuai RC3 butir 5. Pengguna kehilangan pilihan B yang baru dilaporkan sukses.

**Perbaikan** — Di bawah lock, pastikan penanda tetap hilang sebelum mengonfirmasi FinalSync. Jika penanda muncul dari transaksi lain, pertahankan berkas dan status belum tersimpan lalu tangani konflik. Tambahkan uji dua penulis pada urutan B → C → B yang membandingkan pesan, nilai aktif, byte cadangan dan hasil peluncuran berikut.

## Kekuatan

- Penulis memverifikasi byte cadangan dan mempublikasikannya secara eksklusif sebelum mengganti target. Uji dua kegagalan SyncDir memeriksa identitas byte A dengan dan tanpa peluncuran ulang.
- Mode sementara melewati pembacaan dokumen dan penanda di awal load. Pemeriksaan versi asing mendahului decode isi skema.

## Cakupan pengujian

- `sh app/check.sh` keluar 0. R dan U masing-masing 75/75, 8 paket, 10 sisi, 14 pustaka. Kontrol negatif ditolak dan kontrol smoke menghasilkan 0, 2, 7, 124.
- `sh app/tests/preferences.sh` keluar 0. Hash backup identik pada double, sync dan remove. Skrip memeriksa arsip, proteksi versi, mode sementara serta isolasi profil melalui HOME sementara.
- Kedua reproduksi di atas berasal dari penelusuran statis. Skrip menjalankan proses secara berurutan. Bukti AX native berasal dari laporan pengembangan S09.

# Review, main, 2027-01-02 · S09-review02

**Reviewed by**: gpt-6.2-sol (penulis gpt-6.3-astra)
**Scope**: 14 berkas, main `2f3a47f4..aa4f6eb3`, di luar keluaran Graphify
**Verdict**: Approve with nits

## Ringkasan

Kedua temuan Major pada BUG-001 sudah tertutup. Pembaca memegang kunci bersama sejak sebelum membaca target sampai selesai memeriksa penanda. Saat mengulang FinalSync, penulis memegang kunci eksklusif dan memeriksa kembali bahwa penanda masih hilang sebelum mengonfirmasi nilai. Satu temuan kecil menyangkut duplikasi arsip.

## Minor

### 🟡 Setiap peluncuran mengarsipkan ulang berkas rusak yang sama, `app/core/preference_store.blood:62`

**Masalah** — Tiga proses pada HOME uji yang sama memuat target berisi `broken` tanpa mengubah pilihan. Ketiganya memakai default dan menghasilkan tiga salinan identik di Recovery. Setiap pemuatan membuat nama baru, sedangkan target baru diganti sesudah pengguna mengubah pilihan.

**Dampak** — Pengguna yang terus memakai default menambah satu salinan penuh dan sinkronisasi disk setiap membuka aplikasi.

**Perbaikan** — Tunda pengarsipan sampai transaksi pertama akan mengganti target rusak. Verifikasi byte dan sinkronkan arsip sebelum rename. Bila gagal, pertahankan berkas asli dan tampilkan peringatan. Uji beberapa pembukaan tanpa perubahan, lalu pastikan penggantian pertama menyisakan satu arsip identik.

## Kekuatan

- Uji `contention` memeriksa pembaca saat penulis aktif dan penulis saat pembaca aktif. Uji `conflict` mempertahankan pesan dan nilai aktif ketika transaksi lain menambahkan penanda sebelum retry FinalSync. Proses berikutnya membaca cadangan sebelumnya.
- Mode sementara melewati pembacaan target dan penanda. Mode versi asing melindungi keduanya sebelum memeriksa isi skema.

## Cakupan pengujian

- Saya menjalankan ulang `sh app/tests/preferences.sh` pada HEAD `aa4f6eb3`. Exit 0. Hash cadangan sama pada double, sync dan remove. Kasus sync meluncurkan ulang proses di antara dua kegagalan. Skrip memeriksa pemulihan dengan dan tanpa dokumen awal, versi asing, mode sementara dan isolasi R serta U.
- Probe tambahan memakai pemuat produk dari skrip yang sama pada HOME sementara. Tiga pemanggilan `check-on` keluar 0 dan menghasilkan tiga arsip. Perbandingan byte dengan target lulus.
- AC-03 dan AC-25 mencakup persistensi pilihan, isolasi dan peluncuran ulang. AC-09 dan AC-20 mencakup default aman, pesan saat bilah tersembunyi, retry serta finalisasi. Bukti native dan `sh app/check.sh` berasal dari laporan pengembangan serta pengulangan Leader. Geometri dan keputusan saat keluar masuk S10.

# Review, main, 2027-01-02 · S09-review03

**Reviewed by**: gpt-6.2-sol (penulis gpt-6.3-astra)
**Scope**: 16 berkas, main `2f3a47f4..dd53d3de`, di luar keluaran Graphify
**Verdict**: Approve

## Ringkasan

BUG-002 tertutup. Saat membuka profil, pemuat hanya menandai dokumen rusak. Sebelum penggantian pertama, penulis memeriksa byte arsip dan target di bawah kunci eksklusif. Kedua koreksi RC3 pada BUG-001 tetap berlaku.

## Kekuatan

- `app/core/preference_store.blood:78` memakai kembali nama arsip dari inode dan waktu perubahan target. Penulis menyinkronkan direktori pemulihan lalu membandingkan kedua berkas dengan salinan awal. Jika salah satu berbeda atau operasi gagal, sesi beralih ke mode terlindung sebelum publikasi cadangan atau penggantian target.
- Pembaca mengunci direktori sebelum membaca pasangan target dan penanda. Penulis memeriksa kembali ketiadaan penanda ketika mengulang sinkronisasi akhir. Uji konflik mencakup target yang kembali identik ketika proses lain masih menyimpan cadangan berbeda.

## Cakupan pengujian

- AC-09 dan AC-20 tercakup oleh tiga pembukaan tanpa perubahan, penolakan tulis arsip, ketidakcocokan byte arsip, pemakaian ulang satu salinan, dua kegagalan SyncDir dengan peluncuran ulang, uji finalisasi serta pesan saat bilah tersembunyi. Skrip membandingkan byte target dan arsip serta hash penanda selama pemulihan.
- AC-03 dan AC-25 mencakup pemulihan pilihan di Beranda, pemisahan R dan U, serta jalur sementara yang melewati pembacaan dan penulisan preferensi. Bukti native terdahulu tercatat pada laporan pengembangan dan pengujian. Geometri dan pilihan saat keluar mengikuti S10.
- Saya meninjau kode dan skenario uji secara statis. `git diff --check` di luar Graphify keluar 0. Leader melaporkan `sh app/check.sh` dan `sh app/tests/preferences.sh` lulus pada revisi ini. Tester memverifikasi ulang secara terpisah.
