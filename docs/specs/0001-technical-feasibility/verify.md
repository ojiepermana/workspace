# Verifikasi 0001

[Kembali ke spesifikasi](index.md) · Skenario terencana, belum dijalankan.

Satu baris hasil per percobaan dan versi. Rekam model Mac, RAM, skala dan susunan layar, macOS, CLT, Blood, commit paket, identitas binary, konfigurasi, urutan tindakan, nilai aktual, harapan, berkas bukti, keterbatasan dan cara mengulang. Gunakan status Belum diuji, Lulus, Gagal atau Terhalang.

| Uji | Tindakan pada jendela minimal | Syarat dan bukti |
|---|---|---|
| V1 | Bangun dan buka bundle dari direktori terpisah tanpa checkout atau PoC, ulangi luring | Satu jendela arm64. Rekam dependensi build, daftar penautan dan hasil peluncuran |
| V2 | Buka kembali saat aktif, minimize, Cmd+H, Dock, sleep lalu wake | Rekam identitas proses dan jendela, jumlah open, fokus sebelumnya, tidak ada input saat tersembunyi dan kontrol kembali aktif |
| V3 | Pada proses terpisah coba tombol merah, Cmd+W dan Cmd+Q. Ulangi saat penulisan ditahan lalu gagal. RC1 mengulang Cmd+Q dari kondisi minimize, lalu klik Dock ketika keputusan tertunda. Uji Coba Lagi dan Keluar Tanpa Menyimpan di proses terpisah | Catat handle, jumlah jendela dan fokus modal yang dapat dijangkau lewat keyboard. Jejak permintaan sampai terminasi. Aksi berulang tidak melepaskan sumber daya sebelum keputusan akhir. Tepat satu pelepasan |
| V4 | Drag tanpa resize, ubah ukuran, lintasi Retina dan layar kedua, fullscreen, keluar, lepas monitor, buka kembali. Ulangi lepas saat hidup dan wake | Catat origin dan ukuran normal dalam pt, skala dan work area sebelum dan sesudah. Tidak ada geometri fullscreen tersimpan. Kontrol penting terlihat |
| V5 | Pakai ruang traffic lights, drag, resize minimum, lima menu Indonesia, Cmd+, Edit dan perpindahan fokus | Gambar batas kontrol dan rekaman satu aksi per input. Aksi menu mengarah ke pemilik yang tepat |
| V6 | Tab dua arah, Enter, Spasi, VoiceOver untuk nama, peran, terpilih dan error. Ganti tema dan Reduce Motion tanpa restart | Catatan keluaran, fokus terlihat, tema ikut berubah dan tidak ada gerak nonesensial |

Rencana pengulangan menggunakan OS tertua yang tersedia dan OS target utama. Bila OS acuan belum diuji, batasi klaim pada versi yang lulus. Catat minimum yang dipilih terpisah dari versi tertua yang diuji. Kegagalan wajib menahan G00 sampai jalur alternatif dibuktikan atau pemilik produk memutuskan revisi syarat.
