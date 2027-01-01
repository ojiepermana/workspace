# Verifikasi 0017

Syarat masuk S17 ialah [G00b](../0001-technical-feasibility/verify.md#g00b) pada S16 diikuti G09c. Ulangi V1 sampai V6 dan seluruh AC sesuai profil pada kandidat akhir. Setiap perubahan API, pin, OS atau sumber membatalkan bukti yang terpengaruh dan mewajibkan pengulangan sebelum G10.

[Kembali ke spesifikasi](index.md) · Skenario terencana, belum dijalankan.

## Lingkungan dan bukti

Satu rekaman per kombinasi Mac, RAM, versi macOS, versi Blood dan CLT, konfigurasi layar, sumber daya, profil, hash binary, alat ukur beserta versi, jam awal dan akhir, kondisi pemanasan serta proses lain. Pakai sumber waktu monoton untuk interval. Catat identitas proses beserta waktu peluncurannya untuk membedakan PID yang dipakai ulang. Pisahkan kontrol kalibrasi dari sampel produk.

<a id="rc5"></a>
## RC5 · Observasi jaringan AC-02

1. Sebelum memulai shell, kalibrasikan pengamat lokal dengan proses kontrol terpisah. Verifikasi atribusi PID pada upaya resolusi nama, koneksi dan pengiriman, termasuk upaya gagal atau diblokir. Periksa juga periode tanpa aktivitas. Jangan memicu trafik uji dari R atau U.
2. Aktifkan perekaman sebelum proses dimulai. Pada tiap profil R dan U, uji tombol Tambah Aplikasi di Beranda dan tombol + di MiniDock. Tutup dari masing-masing pemicu dengan Esc dan dengan Kembali dalam percobaan terpisah. Simpan empat jejak per profil, delapan seluruhnya, dari sebelum aktivasi sampai fokus kembali ke pemicu.
3. Untuk setiap jejak catat profil, PID, rentang waktu, pemicu, cara kembali, pesan, daftar sebelum dan sesudah, fokus akhir serta hitungan upaya. Syarat lulus mencakup nol upaya oleh shell, termasuk yang gagal. Jika kontrol gagal, rentang terputus atau PID tidak terpisah dari trafik sistem, tandai terhalang dan ulangi. Jejak kosong tanpa kontrol tidak cukup.

## Syarat wajib §8.1

1. Periksa seluruh isi bundle, dependensi langsung, transitif dan statis dari manifest, laporan linker, simbol, sumber inti serta path dan aset. Cocokkan dengan daftar izin host dari G00a dan keputusan akhir G00b. Pastikan tidak ada PoC, library bisnis, loader, penyedia atau data uji, tombol Pasang, sakelar simulasi atau path absolut proyek. Jangan mengandalkan satu pencarian teks.
2. Untuk AC-25 pada R, gunakan pengamat terkalibrasi yang sama. Di Mac tanpa checkout, direktori PoC atau profil pengembangan, mulai observasi sebelum proses. Gunakan pencatatan permintaan resolusi nama, koneksi, pengiriman dan proses anak yang dapat diatribusikan ke PID. Validasi kemampuan alat mendeteksi upaya gagal dengan kontrol terpisah. Jalankan startup → Beranda → Tambah Aplikasi → Pengaturan → keluar. Ulangi luring. Nol upaya jaringan oleh shell dan nol proses Mini App. Ketiadaan paket yang terkirim saja tidak membuktikan nol upaya.
3. Ulangi protokol [sesi](../0012-generic-sessions/index.md) dan [stabilitas serta perangkat](../0016-stability-accessibility.md) pada build akhir. Bandingkan create dan release, tren setelah pemanasan, kerja visual, kontrol dan fokus. Jalankan VoiceOver pada R dan U.
4. Gunakan profil terpisah dan data uji untuk berkas hilang, korup, versi baru atau asing, migrasi bila tersedia, gagal baca dan tulis, default sementara, isolasi, rotasi dan retensi. Simpan hash asli dan hasil akhir, catatan backup serta bukti retry dan dua keputusan keluar. Ulangi [RC1](../0005-window-lifecycle.md) dari keadaan minimize dan [RC3](../0009-local-preferences/index.md) dengan dua kegagalan SyncDir, peluncuran ulang dan kegagalan finalisasi.

<a id="rc6"></a>
## RC6 · Kalibrasi waktu dan respons

Lakukan kalibrasi awal di [S16](../0016-stability-accessibility.md) sebelum G09c. Ulangi pada pasangan akhir sebelum pengukuran G10 dan setelah perubahan kandidat, pin atau alat. Gunakan pengamat eksternal macOS dengan satu jam monoton. Selaraskan jejak proses dan input dengan waktu frame rekaman layar. Ukur selisih jam, resolusi, interval frame dan biaya pengamatan. R tetap menggunakan build normal tanpa probe internal atau mode uji.

| Waktu | Startup R | Perpindahan U |
|---|---|---|
| t0 | Kejadian proses R mulai pada jejak sistem | Pengiriman input aktivasi ke jendela U untuk tujuan berikut |
| tVisible | Frame pertama yang menampilkan Beranda dan pemicu Tambah Aplikasi | Frame pertama dengan judul dan konten tujuan yang dituju, dibedakan dari sesi sebelumnya |
| tAccepted | Perubahan fokus pertama yang terkonfirmasi akibat Tab pada Beranda | Konfirmasi penerimaan input uji non-destruktif oleh sesi tujuan aktif, terikat ke SessionId dan nomor percobaan |

1. Sebelum seri, tetapkan dan rekam interval pemeriksaan berdasarkan hasil kalibrasi G09c. Gunakan batas observasi yang melampaui sasaran, usulan 10 detik untuk startup dan 2 detik untuk perpindahan. Batas ini hanya membatasi waktu menunggu. Ambang §8.2 tetap berlaku.
2. Setelah t0 kirim satu input pemeriksa saat jendela target aktif dan PID cocok. Jika belum terkonfirmasi, tunggu frame tujuan terlihat lalu ulangi satu input per interval hingga ada respons atau batas observasi tercapai. Catat semua pengiriman, kondisi fokus sebelum dan sesudah, serta efeknya. Kontrol kalibrasi harus mencakup input awal yang diabaikan lalu input berikutnya yang diterima.
3. Hentikan pengiriman pada respons pertama yang terkonfirmasi dari tujuan yang benar. Gunakan waktu respons tersebut sebagai tAccepted. Input yang sekadar diantrekan, respons layar asal dan permintaan render tidak membuktikan kesiapan. Pertahankan t0 awal dan hitung satu sampel per peluncuran atau aktivasi, termasuk ketika perlu beberapa percobaan input. Jika batas terlewati, catat kegagalan dan tandai seri belum lengkap. Jangan mengganti sampel lambat dengan sampel pilihan.
4. Gunakan `max(tVisible, tAccepted) - t0` sebagai batas atas waktu respons yang teramati. Sertakan interval pemeriksaan dan keterlambatan pengamatan dalam ketidakpastian. Jika respons tertunda tidak bisa dibedakan dari perubahan fokus lain, ulangi pengukuran setelah memperbaiki atribusi.

Uji pada kontrol U terpisah dengan presentasi ditunda lalu dengan penerimaan input ditunda. Waktu akhir harus mengikuti kejadian yang lebih lambat pada kedua urutan. Kontrol tanpa input diterima atau tanpa frame tujuan tidak boleh menghasilkan sampel lengkap. Periksa juga bahwa pengamat membaca perubahan fokus nyata pada R. Simpan jejak mentah, PID, waktu, identitas tujuan, urutan dan hasil kontrol. Jika atribusi atau sinkronisasi gagal, tahan penilaian dan ulangi setelah koreksi. Jika ketidakpastian melintasi ambang, laporkan dan perbaiki pengukuran sebelum menyimpulkan. Kegagalan aplikasi menampilkan tujuan atau menerima input tetap dicatat sebagai kegagalan, jangan membuangnya dari laporan.

Untuk M03 dan M04 gunakan penghitung waktu CPU kumulatif serta physical footprint proses dari pengamat macOS pada PID R, dengan batas jendela dari jam monoton yang sama. Catat satuan dan konversi ke detik serta MB. Pisahkan pemeriksaan input dari jendela idle.

## Pengukuran §8.2

| Metrik dan profil | Percobaan | Perhitungan dan sasaran awal |
|---|---|---|
| Startup R | 20 proses baru, dari mulai proses sampai frame Home terlihat dan menerima input. Tutup proses antarsampel | Urutkan naik, sampel ke 19 ≤ 2 detik |
| Pergantian U | Dua sesi sudah terbuka. Ukur 100 aktivasi bergantian sampai frame tujuan terlihat dan responsif | Urutkan naik, sampel ke 95 ≤ 100 ms |
| CPU idle R | Pemanasan hingga stabil, rekam durasinya. Home kosong terlihat tanpa interaksi selama 300 detik | Selisih detik CPU proses dibagi waktu dinding dikali 100, rerata ≤ 1% satu inti |
| Memori idle R | Ambil physical footprint selama jendela idle yang sama, usulan interval 1 detik | Laporkan puncak dan akhir dalam MB, tinjau keduanya terhadap ≤ 100 MB |
| Ketahanan | Usulan U dengan dua sesi dan R kosong selama 8 jam bersamaan pada dua Mac bila tersedia. Baseline satu Mac memakai U selama 8 jam dan mencatat kondisi awal serta akhir. Jangan campur dengan idle | Catat tren footprint, jumlah sesi, uji respons berkala, gangguan dan kegagalan. Setelah akhir, lepaskan sesi dan periksa hitungan |

Untuk ketahanan baseline, rencanakan sampling pasif per menit dan pemeriksaan respons terjadwal dari alat uji lokal tiap jam. Pastikan Mac tetap terjaga dan catat gangguan. Interval terputus diulang. Pengujian R delapan jam tambahan bila dipilih memerlukan jendela observasi tersendiri pada satu Mac. Laporkan data mentah, pencilan, dampak dan keputusan. Perubahan hasil tidak menghapus kewajiban §8.1.
