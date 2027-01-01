# Verifikasi 0001

[Kembali ke spesifikasi](index.md) · [Bukti probe](../../../experiments/s01/README.md#bukti-native-f) · [Buku uji host](../../../experiments/s01/native-session.md)

Seluruh tabel tetap wajib pada G00b. Subset G00a dijelaskan sesudah tabel. Satu baris hasil per percobaan dan versi. Rekam model Mac, RAM, skala dan susunan layar, macOS, CLT, Blood, commit paket, identitas binary, konfigurasi, urutan tindakan, nilai aktual, harapan, berkas bukti, keterbatasan dan cara mengulang. Gunakan status Belum diuji, Lulus, Gagal atau Terhalang.

| Uji | Tindakan pada jendela minimal | Syarat dan bukti |
|---|---|---|
| V1 | Bangun dan buka bundle dari direktori terpisah tanpa checkout atau PoC, ulangi luring | Satu jendela arm64. Rekam dependensi build, daftar penautan dan hasil peluncuran |
| V2 | Buka kembali saat aktif, minimize, Cmd+H, Dock, sleep lalu wake | Rekam identitas proses dan jendela, jumlah open, fokus sebelumnya, tidak ada input saat tersembunyi dan kontrol kembali aktif |
| V3 | Pada proses terpisah coba tombol merah, Cmd+W dan Cmd+Q. Ulangi saat penulisan ditahan lalu gagal. RC1 mengulang Cmd+Q dari kondisi minimize, lalu klik Dock ketika keputusan tertunda. Uji Coba Lagi dan Keluar Tanpa Menyimpan di proses terpisah | Catat handle, jumlah jendela dan fokus modal yang dapat dijangkau lewat keyboard. Jejak permintaan sampai terminasi. Aksi berulang tidak melepaskan sumber daya sebelum keputusan akhir. Tepat satu pelepasan |
| V4 | Drag tanpa resize, ubah ukuran, lintasi Retina dan layar kedua, fullscreen, keluar, lepas monitor, buka kembali. Ulangi lepas saat hidup dan wake | Catat origin dan ukuran normal dalam pt, skala dan work area sebelum dan sesudah. Tidak ada geometri fullscreen tersimpan. Kontrol penting terlihat |
| V5 | Pakai ruang traffic lights, drag, resize minimum, lima menu Indonesia, Cmd+, Edit dan perpindahan fokus | Gambar batas kontrol dan rekaman satu aksi per input. Aksi menu mengarah ke pemilik yang tepat |
| V6 | Tab dua arah, Enter, Spasi, VoiceOver untuk nama, peran, terpilih dan error. Ganti tema dan Reduce Motion tanpa restart | Catatan keluaran, fokus terlihat, tema ikut berubah dan tidak ada gerak nonesensial |

## G00a

S01 T1 diadopsi dari V1 pada A dan B. Cocokkan toolchain, lock UI, target arm64 dan kemandirian bundle terhadap arsip. T2 memerlukan satu SHA F untuk tiga pemicu V3. Tombol merah, ⌘W serta ⌘Q masing-masing harus menghasilkan simpan normal satu byte 01 dan exit 0. Gunakan proses baru per pemicu dan hasil. Pada G00a, pengulangan permintaan lewat pemicu lain pada jendela yang sama sah bila tombol merah tertutup kontrol berbagi. Catat urutan aksi. Di G00b, ulangi pemicu asli dalam kondisi terintegrasi. Pada direktori absen periksa fokus awal Coba Lagi sebelum Tab, retry gagal lalu sukses di profil yang dipulihkan serta keputusan tanpa berkas di profil lain. Satu jendela per proses, satu keputusan, nol jendela dan handle nol saat dilepas. RC1 memakai permintaan berulang sejak minimize, laporan klik Dock pada dialog yang sama, fokus keyboard dan dua keputusan. Bedakan pengamatan operator dari sampel AX dan status host. Cocokkan log dengan tindakan dan byte ketika launcher berjalan. Periksa kemunduran menggunakan kontrol negatif dan uji tanpa layar.

Batalkan G00a jika pin atau identitas berbeda tanpa pembuktian, fokus awal hilang, keputusan menyimpang, pelepasan dini atau ganda, atau bukti wajib probe absen. Syarat S01 juga mencakup mitigasi adapter, rollback, review independen dan test pada revisi yang diverifikasi.

## G00b

[S16 T5](../0016-stability-accessibility.md#build-plan) memiliki seluruh baris tabel di atas pada shell R dan U sesuai profil. V1 serta V3 dan RC1 diulang di aplikasi terintegrasi. V2 wajib meliputi input tertuju saat tersembunyi tanpa aktivasi, bukti host untuk minimize, siklus sleep dan wake, Dock dan pulih sekali. V4 butuh dua layar. Perbaiki kegagalan menu V5 di host Blood UI, lalu uji menu dan Edit. V6 meliputi VoiceOver, tema dan Reduce Motion langsung. Bedakan gagal, tertahan dan belum diuji. Versi macOS minimum dan pilihan API akhir menunggu hasil di versi tertua dan target. G00b menahan G09c, S17 dan rilis sampai seluruh kewajiban ini lulus.

## Jejak dan perlakuan bukti

[Lock UI](../../../experiments/s01/package.lock) mengikat Blood UI, ui.app dan dependensi. Catat versi dari CLI dan hash lock. Bandingkan signature arsip saat peluncuran, identitas Mach-O dan seluruh SHA log F. Pastikan setiap profil memakai keputusan manual dan PID sendiri. Pakai `sh experiments/s01/headless.sh` dari root, kemudian [ulangi pembacaan jejak](../../../experiments/s01/README.md#bukti-native-f). Hentikan bila hasil ketat gagal atau byte aktual menyimpang. Untuk scope collect, baca tindakan dan fokus bersama log. Profil tertunda, tes tanpa layar dan keluaran collect saja tidak pernah memberi kelulusan native.
