# Verifikasi 0017

[Kembali ke spesifikasi](index.md) · Skenario terencana, belum dijalankan.

## Lingkungan dan bukti

Satu rekaman per kombinasi Mac, RAM, versi macOS, versi Blood dan CLT, konfigurasi layar, sumber daya, profil, hash binary, alat ukur beserta versi, jam awal dan akhir, kondisi pemanasan serta proses lain. Pakai sumber waktu monoton untuk interval. Tentukan alat pengamatan lokal yang mampu merekam awal proses, presentasi frame dan penerimaan input. Kalibrasi dengan tindakan yang diketahui. Bila hanya ada waktu pembuatan tampilan, pengukuran belum sah.

## Syarat wajib §8.1

1. Periksa seluruh isi bundle, dependensi langsung, transitif dan statis dari manifest, laporan linker, simbol, sumber inti serta path dan aset. Cocokkan dengan daftar izin host dari G00. Pastikan tidak ada PoC, library bisnis, loader, penyedia atau data uji, tombol Pasang, sakelar simulasi atau path absolut proyek. Jangan mengandalkan satu pencarian teks.
2. Di Mac tanpa checkout, direktori PoC atau profil pengembangan, mulai observasi sebelum proses. Gunakan pencatatan permintaan resolusi nama, koneksi, pengiriman dan proses anak yang dapat diatribusikan ke PID. Validasi kemampuan alat mendeteksi upaya gagal dengan kontrol terpisah. Jalankan startup → Beranda → Tambah Aplikasi → Pengaturan → keluar. Ulangi luring. Nol upaya jaringan oleh shell dan nol proses Mini App. Ketiadaan paket yang terkirim saja tidak membuktikan nol upaya.
3. Ulangi protokol [sesi](../0012-generic-sessions/index.md) dan [stabilitas serta perangkat](../0016-stability-accessibility.md) pada build akhir. Bandingkan create dan release, tren setelah pemanasan, kerja visual, kontrol dan fokus. Jalankan VoiceOver pada R dan U.
4. Gunakan profil terpisah dan data uji untuk berkas hilang, korup, versi baru atau asing, migrasi bila tersedia, gagal baca dan tulis, default sementara, isolasi, rotasi dan retensi. Simpan hash asli dan hasil akhir, catatan backup serta bukti retry dan dua keputusan keluar.

## Pengukuran §8.2

| Metrik dan profil | Percobaan | Perhitungan dan sasaran awal |
|---|---|---|
| Startup R | 20 proses baru, dari mulai proses sampai frame Home terlihat dan menerima input. Tutup proses antarsampel | Urutkan naik, sampel ke 19 ≤ 2 detik |
| Pergantian U | Dua sesi sudah terbuka. Ukur 100 aktivasi bergantian sampai frame tujuan terlihat dan responsif | Urutkan naik, sampel ke 95 ≤ 100 ms |
| CPU idle R | Pemanasan hingga stabil, rekam durasinya. Home kosong terlihat tanpa interaksi selama 300 detik | Selisih detik CPU proses dibagi waktu dinding dikali 100, rata rata ≤ 1% satu inti |
| Memori idle R | Ambil physical footprint selama jendela idle yang sama, usulan interval 1 detik | Laporkan puncak dan akhir dalam MB, tinjau keduanya terhadap ≤ 100 MB |
| Ketahanan | Usulan U dengan dua sesi dan R kosong selama 8 jam bersamaan pada dua Mac bila tersedia. Baseline satu Mac memakai U selama 8 jam dan mencatat kondisi awal serta akhir. Jangan campur dengan idle | Catat tren footprint, jumlah sesi, uji respons berkala, gangguan dan kegagalan. Setelah akhir, lepaskan sesi dan periksa hitungan |

Untuk ketahanan baseline, rencanakan sampling pasif per menit dan pemeriksaan respons terjadwal dari alat uji lokal tiap jam. Pastikan Mac tetap terjaga dan catat gangguan. Interval terputus diulang. Pengujian R delapan jam tambahan bila dipilih memerlukan jendela observasi tersendiri pada satu Mac. Laporkan data mentah, pencilan, dampak dan keputusan. Perubahan hasil tidak menghapus kewajiban §8.1.
