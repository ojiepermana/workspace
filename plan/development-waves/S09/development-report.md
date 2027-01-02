# S09 · Preferensi lokal

Basis main `2f3a47f4ad238ed07ff776ed72ec8bd39c3e5ba7` (G05). [Desain 0009](../../../docs/specs/0009-local-preferences/index.md) tercentang. Leader menulis Blood dan tes di utas utama. S09-dev01, pendamping sesi Astra high yang dikonfirmasi melalui metadata Codex, menjalankan probe dan verifikasi pada salinan terpisah. Tidak ada perubahan worker. Seluruh HOME uji terisolasi. Pin Blood 0.0.23.

## T1 dan T4 · AC-03, AC-09 dan AC-25

[Bootstrap](../../../app/core/bootstrap.blood) memeriksa argumen sebelum load. [Preferences](../../../app/core/preferences.blood) hanya menyimpan schemaVersion, showStatusBar dan normalFrame opsional dalam pt. Versi asing diperiksa sebelum nilai. Tanpa pendahulu yang dikenal, tidak ada migrasi. Mode sementara melewati target dan penanda hingga keluar.

Untuk membuka proses baru dari Terminal, jalankan `"$R/Workspace.app/Contents/MacOS/Workspace" --temporary-defaults` dengan R dari baris awal `sh app/build.sh R`. Tutup sesi itu lalu jalankan perintah tanpa argumen untuk kembali ke profil. Opsi ini tidak mengaktifkan U. Buka Pengaturan untuk memeriksa nilai. Jika aplikasi melaporkan simpan yang belum pasti, periksa pilihan aktif sebelum Coba Lagi.

## T2 dan T3 · AC-09, AC-20, RC3

[Penulis](../../../app/core/preference_store.blood) memakai lock privat per profil, pemeriksaan snapshot, AtomicFile dan into_parts. Probe terpisah membuktikan commit_durable_staged(.Stable), link_os eksklusif, penolakan kedua dengan Exists dan mode 0600. Pemisahan tahap eksplisit memungkinkan injeksi sebelum rename dan sesudah rename sebelum SyncDir. Publikasi cadangan dan arsip memakai link atomik. Arsip byte rusak unik berada di Recovery. Penanda pending menyimpan byte terkonfirmasi atau tanda belum ada dokumen. Retry finalisasi tidak membuat transaksi baru sebelum penghapusan dan sinkronisasi terakhir selesai.

| Perintah atau skenario | Hasil aktual | Exit |
| --- | --- | --- |
| sh app/check.sh, juga salinan kedua | R dan U masing-masing 75/75, peta 128 baris, 8 paket, 10 sisi, 14 pustaka, kontrol negatif ditolak, smoke kontrol 0/2/7/124 | 0 |
| sh app/tests/preferences.sh | Dua kegagalan SyncDir satu proses dan dua proses, juga tanpa dokumen awal. Hash A tetap `04509bdd8084d9b7806389f102caa702bfdb52ef5d6d0ad7e16eed2367b55612`. Retry memulihkan B, pesan dan penanda hilang. Gagal Backup atau Replace mempertahankan A | 0 |
| Skrip yang sama, remove, final, newer | Setelah restart tanpa penanda pulih B. Jika muncul kembali pulih A. Nilai baru saat finalisasi akhirnya tersimpan. Probe tambahan mengulang Remove dan FinalSync dua kali, inode target tetap | 0 |
| Skrip yang sama, archive, foreign, temporary, protected | cmp arsip biner identik. SHA-256 versi 999 `a682b030fdcf4da8b64da38d68173c218bfdebdc4c0d539c1ca5e1bede5c0473`, penanda rusak `a8dff014aa3276fa348aa346d7d96b7d38ca59f744f9f67ccdf3bbad8dc30d43` tetap. Waktu akses target dan penanda tetap 946663200 dalam mode sementara, berubah pada kontrol normal | 0 |
| sh app/build.sh R dan U, sh app/smoke.sh "$R" "$U" | Empat proses 57444, 57451, 57495, 57554. Satu jendela per PID dan profil terisolasi | 0 |

Pemeriksaan awal menolak nama helper choose yang sudah ada (1). Nama diganti. Probe worker menemukan versi negatif dan lebih besar daripada u64 dapat tertimpa. Setelah koreksi keduanya masuk mode terlindung. Lock baru 0600. Probe dan pemeriksaan diulang pada salinan identik.

## Regresi native lokal

Pengamat sementara di dalam proses membaca AX pada 760 × 480 pt. Satu percobaan kehilangan fokus dan dihentikan. Pengulangan `sh native` pada HOME baru dengan jaringan ditolak keluar 0. R 60839 dan U 62361 menyembunyikan bilah. U dengan WORKSPACE_FAIL_SAVE=replace menampilkan Perubahan belum tersimpan 440 × 16 pt dan Coba Lagi 216 × 44 pt. AX menekan tombol dan pesan hilang. R 61530 dan U 62772 membuka Beranda tanpa bilah. R 62103 dan U 62976 menampilkan default sementara, perubahan saat keluar tetap menjaga hash. Keenam proses mencatat nol upaya jaringan terukur.

Batas injeksi berada di tahap operasi disk. Uji ini tidak memutus daya perangkat. V5 masih gagal pada pin. S10 memeriksa geometri dan pilihan saat keluar. S16 mengulang matriks fisik G00b. Jika regresi muncul, hentikan integrasi, pertahankan target, arsip dan penanda, lalu ulangi pada salinan profil uji dan bandingkan dengan G05.

## Perbaikan setelah review

[BUG-001](bugs/BUG-001.md) mencakup dua temuan Major. Lock sekarang memakai direktori profil. Penulis dan pembaca memeriksa pasangan target dan penanda pada bagian yang terlindung. Uji contention dan conflict masuk skrip lintas proses. Pada revisi awal, probe release terpisah 1.000 load berkas valid dari cache memakan 11.349.584 dan 11.500.708 ns, sekitar 11,4 µs per load. Ini pengukuran fungsi sebelum koreksi lock, bukan waktu startup produk.

## Arsip saat penyimpanan pertama

[BUG-002](bugs/BUG-002.md) menggantikan pengarsipan saat load. Data rusak tetap pada jalur asal sampai penulis memastikan salinan privat telah diverifikasi dan disinkronkan. Jika pengarsipan gagal, sesi memakai mode terlindung. Tidak ada penggantian target. Hasil sebelumnya pada aa4f6eb3 dipertahankan sebagai pembanding.
