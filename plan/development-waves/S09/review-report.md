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
