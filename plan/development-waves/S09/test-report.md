# S09 · Hasil awal pengujian preferensi lokal

**G06a tertahan sampai perbaikan duplikasi arsip dan verifikasi ulang.** Bukti berikut hanya berlaku untuk `main` pada `aa4f6eb3a85a690991efbc15adf71f305b523386`. Pengujian memakai salinan `git archive aa4f6eb3 app` pada Darwin arm64, Blood 0.0.23 d1b78d0b dan HOME sementara per skenario.

## Eksekusi mandiri

| Perintah | Exit | Hasil |
| --- | --- | --- |
| `sh app/check.sh` | 0 | R dan U masing-masing 75/75, peta sama 128 baris, 8 paket, 10 sisi dan 14 pustaka. Kontrol negatif graf, bundle, profil dan proses ditolak sesuai harapan, termasuk proses macet dengan kode 124. |
| `sh app/tests/preferences.sh` | 0 | Probe Blood memakai penulis produk dan proses terpisah untuk pemulihan, perlindungan versi, konflik antarpenulis serta isolasi profil. |

### RC3 dan AC-20

- Sebelum rename, kegagalan publikasi cadangan dan penggantian mempertahankan A. Setelah rename, dua kegagalan SyncDir satu proses dan dua kegagalan dengan peluncuran ulang di antaranya mempertahankan SHA-256 A `04509bdd8084d9b7806389f102caa702bfdb52ef5d6d0ad7e16eed2367b55612`. Proses pemulihan memeriksa nilai A, penanda, dirty dan pesan. Setelah simpan sukses penanda dan pesan hilang, proses baru memuat B. Kasus lintas proses juga lulus tanpa dokumen awal.
- Uji penghapusan penanda mempertahankan hash A. Kegagalan FinalSync memulihkan B ketika penanda hilang dan A jika penanda muncul lagi. Perubahan terbaru bertahan sesudah retry. Saat penulis lain memasang penanda baru, finalisasi lama ditolak dan dua pembacaan mempertahankan hash `80ea47dbe42ab4358d1d76c8237f33e961fd0d73bd8bbfd127135a11422c4004`. Konflik kunci baca dan tulis ikut diuji. Kesalahan I/O disimulasikan pada batas operasi.

### AC-09, AC-03 dan AC-25

- Arsip data rusak identik menurut `cmp`. Penanda rusak melindungi target valid. Versi −1, 18446744073709551616 dan 999 tetap utuh. Sesudah mode versi asing dan sementara, SHA-256 versi 999 tetap `a682b030fdcf4da8b64da38d68173c218bfdebdc4c0d539c1ca5e1bede5c0473` dan penanda tetap `a8dff014aa3276fa348aa346d7d96b7d38ca59f744f9f67ccdf3bbad8dc30d43`. Pemuat sementara kembali sebelum akses disk dan penulis melewati mode ini. Pengukuran waktu akses ada di [laporan pengembangan](development-report.md).
- R menyimpan bilah tersembunyi, U tetap menampilkan bilah di HOME yang sama dan R memulihkan pilihan semula.

## Pemeriksaan bukti native dari Leader

Saya memeriksa enam log case5 pada 2 Januari 2027, tanpa mengulang sesi grafis. Perbandingan `cmp` sumber staging, manifest dan lock terhadap salinan uji keluar 0. SHA-256 biner hasil pemeriksaan mandiri cocok dengan bundle Leader dan ketiga log tiap target.

| Target | PID toggle, restore, temp | SHA-256 biner |
| --- | --- | --- |
| R | 8251, 8306, 8382 | `bbd948ffe80a7c2f5270cd55b6da335c8f72e6221c1343a672934726cc289579` |
| U | 8412, 8444, 8471 | `e41e7e7dad87d7ac3608b15bb0fb6664426e3c9927ead706ac20b1bb411ed9e9` |

Pada 760 × 480 pt skala 2, kedua proses restore membuka Beranda tanpa bilah. U menampilkan “Perubahan belum tersimpan” dan “Coba Lagi” pada langkah 3 saat bilah tersembunyi. Pesan hilang pada langkah 4. Kedua proses temp menampilkan pemberitahuan default sementara. `shasum -a 256 -c R-sha` dan `shasum -a 256 -c U-sha` keluar 0 dengan hash preferensi `cba20259becd6df0299fd8fa4f974aa96c28e51e47cc8558e3fb68db8a69b72b`. Keenam pengamat berakhir dengan nol upaya jaringan terukur. Geometri dan keputusan keluar diuji di S10.

## Syarat pengujian ulang

[Reviewer](review-report.md) menemukan tiga arsip identik setelah tiga peluncuran tanpa perubahan. Pada revisi ini pemuat membuat nama baru untuk setiap pembacaan target rusak. Sesudah perbaikan, ulangi pembukaan tanpa perubahan, verifikasi satu arsip identik saat penggantian pertama dan pastikan kegagalan arsip menjaga target asli. Ulangi regresi dan pemeriksaan bukti native pada revisi baru sebelum menutup G06a.
