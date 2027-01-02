# S10 · Pembangunan dan verifikasi pemulihan jendela

Pada 2027-01-02, Leader Gelombang 04 dan sesi S10-dev01 (Astra high) memeriksa tugas `restore` dari main `a17cffef8330095d3d3328b7964811d2f3f6f350`. Kontrak [0010](../../../docs/specs/0010-window-restoration.md) memakai [0009](../../../docs/specs/0009-local-preferences/index.md) dan RC1 dari 0005.

## T1 dan T2 · Frame normal

- [restoration.blood](../../../app/core/restoration.blood) memilih irisan terbesar dan memusatkan frame tanpa irisan pada layar utama yang valid. Batas terlihat beririsan dengan area aman. Minimum efektif mengikuti setiap sumbu dalam pt, termasuk origin negatif dan skala campuran. Metrik hilang menunda pemulihan.
- [window.blood](../../../app/core/window.blood) mengambil sampel pada loop Runner yang sama. Blood UI 0.0.23 belum memberi notifikasi pindah tanpa resize. Sebagai mitigasi lokal, waktu tidur loop dibatasi 300 ms. Satu deadline Shell.at digeser sampai 300 ms sejak perubahan terakhir. Toggle atau keluar dapat mengambil kandidat lebih awal. Probe Standard headless membaca kembali origin (-205,389) dan satu tembakan setelah timer 120 ms digeser ke 300 ms, terukur 373 ms dalam empat putaran.
- Pada Standard, set_logical_size sendiri tidak memperbarui viewport. Adapter mengirim Resize ke scene yang sama dan memulihkan slot runner. Pengukuran native pada pin ini menunjukkan ukuran frame sama dengan ukuran konten. S10-dev01 menemukan risiko salah deteksi fullscreen pada frame dari layar lebih besar. Regresi memeriksa origin dan kedua dimensi dengan toleransi 0,5 pt, serta perpindahan sesaat sebelum minimize.

## T3 dan T4 · Keluar

Flush mengambil perubahan terakhir, membekukan penggabungan dan mematuhi izin 0009. RC1 menahan pelepasan selama dialog aktif. Keyboard memilih Coba Lagi atau Keluar Tanpa Menyimpan pada handle semula. Pemeriksaan terarah mencakup tiga pemicu, permintaan ganda, Reopen, fokus, dua kegagalan Replace, lalu sukses atau lewati. ContentHost kosong tetap hidup hingga keputusan akhir, berhenti sekali dan tidak menyisakan mount. AC-24 dengan sesi aktif masih milik S15.

## Pemeriksaan lokal

Semua perintah berikut keluar 0. Pengujian disk memakai HOME sementara terpisah. Driver proses hanya disusun di direktori sementara.

| Perintah | Hasil |
| --- | --- |
| `sh app/check.sh` | arm64 R dan U masing-masing 81/81, map 128, 8 paket, 10 edge, 14 pustaka, 13 kontrol negatif lulus |
| `sh app/tests/restoration.sh` | 10 proses. Seratus perpindahan, nol simpan hingga 299.999.999 ns setelah sampel terakhir dan satu commit pada 300 ms. Dua skala, resize sebelum keluar, fullscreen menjaga byte, cabut monitor dan wake memulihkan (160,100,960,640). Dua kegagalan per cabang. Versi 99 dan mode sementara utuh |
| `sh app/tests/preferences.sh` | Regresi G06a termasuk RC3, restart, konflik, arsip dan perlindungan profil lulus |
| `sh app/build.sh R` | SHA-256 69f074bf1dfe17471414d7d65c2cd9eddbb54e52a5f7456e531b82ef8bc472b9 |
| `sh app/build.sh U` | SHA-256 414017866fab4dbd9bc33176e47ef0607ba00ebf5cb1d1484c60ada54a3fa855 |
| `sh app/smoke.sh "$R" "$U"` | Sekali buka, satu jendela 1100 × 700. Isolasi R dan U lulus |

## Pengamatan native lokal

Harness sementara di proses uji sendiri pada satu layar 2×. Jaringan diblokir, nol upaya teramati, tanpa input global atau perubahan izin. Nilai berikut berasal dari log pengamat, pemeriksaan fokus dan pembandingan berkas. Skrip pengamatan lokal tidak masuk produk.

| Kasus | PID dan handle | Hasil |
| --- | --- | --- |
| R pindah | 90386 / 41932 | Pengaturan, bilah dimatikan, (305,254,1100,700) menjadi (40,55,1100,700) tanpa resize |
| R buka ulang pertama | 90522 / 41941 | Beranda, bilah mati, (40,55,1100,700), lalu ubah ke (80,72,850,520) |
| R buka ulang kedua | 91308 / 41950 | Beranda, bilah mati, (80,72,850,520) sama dengan JSON |
| R layar asal hilang | 94929 / 41988 | Frame awal (-4500,-600,2800,1600) menjadi (0,0,1710,1039), sama dengan area tersedia |
| U Coba Lagi | 91371 / 41959 | Minimize, Cmd+Q, gagal Replace, jendela yang sama kembali key dengan fokus Coba Lagi. Enter menyimpan A dan menghapus pending |
| U lewati | 91487 / 41969 | Setelah urutan sama, Tab memindahkan fokus ke Keluar Tanpa Menyimpan. Spasi mempertahankan target B serta pending A byte demi byte |

Skrip lokal `sh journey` dan `sh idle` keluar 0. Kasus U memakai pending A dengan bilah aktif, target B nonaktif dan WORKSPACE_FAIL_FIRST_FLUSH=1. Pada R diam, enam sampel berselang dua detik setelah pemanasan menunjukkan CPU 0,0%, waktu CPU 0,14 detik tetap, RSS 94.768 hingga 94.416 KiB, tanpa berkas preferensi. Durasi pendek ini belum memenuhi matriks idle S16.

## Tertahan untuk integrasi

S16 G00b memiliki V4 dua monitor fisik, drag, transisi fullscreen, lepas layar, sleep dan wake alami, input tersembunyi, Dock dan menu lengkap. Fixture menguji kontrak lokal. Pin hanya mengekspos layar jendela dan penunjuk sehingga pemilihan di luar keduanya belum terjamin. Deteksi fullscreen memakai geometri dan dapat melewatkan transisi. Usulan untuk Blood UI meliputi enumerasi layar, notifikasi move, wake dan fase fullscreen serta setter frame luar yang mengembalikan frame aktual dan menyelaraskan viewport. V5 tetap gagal di pin. Ulangi pada pin perbaikan sebelum G09c. S15 mengkalibrasi interval dan mengulang kedua pilihan dengan sesi nyata.

## Verifikasi ulang setelah review pertama

Hasil ini menggantikan hitungan awal di atas. [BUG-001](bugs/BUG-001.md) merinci reproduksi dan perbaikan kedua Major. Semua perintah pada tabel pemeriksaan diulang dengan exit 0. R dan U masing-masing 84/84, 13 kontrol negatif. RC3 mempertahankan hash A, arsip idle 0 dan retry 1, serta menolak byte berbeda. Smoke mengukur empat PID 3587, 3593, 3612, 3631 dengan satu jendela masing-masing. SHA-256 biner sesuai keluaran pemeriksaan.

| Profil | SHA-256 | Bukti native setelah perbaikan |
| --- | --- | --- |
| R | `a2574ca328b722f3ec5febf70f258b1212f4f284a39554e4e254fd576a98a3e3` | PID 4412, 4497, 5079 mengulang urutan pindah, ukuran dan Beranda yang sama. PID 5682 mengembalikan frame besar ke seluruh area 1710 × 1039 |
| U | `4a9c495c02760a91babbb5be5d5303a3d599c6d930514f433067c37a349f65d1` | PID 5297 dan 5448 memulihkan pilihan keyboard setelah minimize dan Cmd+Q. PID 5768 dan 6861 mengulang setelah posisi modal terganggu |

Pengamat native sementara menjalankan `sh journey`, `sh oversize`, varian `sh journey` untuk pergeseran modal dan `sh idle`, semua exit 0. Nol upaya jaringan terukur pada pengamat. PID 7805 saat diam, enam sampel, CPU 0,0%, waktu CPU 0,14 ke 0,15 detik, RSS 94.704 ke 94.496 KiB, tidak ada berkas preferensi. Keterbatasan S15 dan S16 di atas tetap berlaku.

## Verifikasi ulang setelah review kedua

[BUG-002](bugs/BUG-002.md) menambah interupsi metrik di tengah animasi. Perintah tabel dan empat pengamatan native sementara diulang, seluruhnya keluar 0. Hasil terbaru R dan U 85/85, 13 kontrol negatif, sebelas proses restoration termasuk interrupted dan regresi G06a lengkap. Smoke PID 19272, 19397, 19477, 19497 lulus isolasi.

- R SHA-256 `164078c8130bee20c56218e9a7c9200a11204a4f7f7191d0f799954b53d9a460`. PID 19628, 20495 dan 20643 memulihkan (40,55,1100,700) lalu (80,72,850,520) di Beranda dengan bilah tersembunyi. PID 21650 menyesuaikan ukuran ke 1710 × 1039.
- U SHA-256 `a663bceaea80cdd63996df03eea8133796cf99fd0a849b990648399f2ee132e2`. PID 20662 dan 20699 memulihkan handle 42176 dan 42186 dari minimize, lalu Enter atau Tab dan Spasi. PID 21746 dan 21818 memulihkan modal dari x −1060 dan −1099 ke x 0 pada handle 42205 dan 42215. Retry menghapus pending setelah menyimpan A, lewati mempertahankan kedua berkas. Nol upaya jaringan teramati.
- PID 22092 diam, enam sampel CPU 0,0%, waktu CPU 0,14 hingga 0,15 detik, RSS 94.592 hingga 94.384 KiB dan tanpa preferensi baru.
