{\rtf1\ansi\ansicpg1252\cocoartf2909
\cocoatextscaling0\cocoaplatform0{\fonttbl\f0\fswiss\fcharset0 Helvetica;}
{\colortbl;\red255\green255\blue255;}
{\*\expandedcolortbl;;}
\paperw11900\paperh16840\margl1440\margr1440\vieww11520\viewh8400\viewkind0
\pard\tx720\tx1440\tx2160\tx2880\tx3600\tx4320\tx5040\tx5760\tx6480\tx7200\tx7920\tx8640\pardirnatural\partightenfactor0

\f0\fs24 \cf0 # PRD \'97 Blood Workspace Shell\
\
**Versi dokumen** 1.1 \'b7 **Target produk** Shell v1 \'b7 **Status** Usulan untuk implementasi \'b7 **Tanggal** 31 Desember 2026\
\
**Platform pertama** macOS Apple Silicon (arm64) \'b7 **Stack** Blood Programming Language dan Blood Native UI\
\
**Perubahan dari 1.0** \'97 Memperjelas tanggung jawab shell, siklus hidup sesi, pemulihan saat data bermasalah dan pengujian modularitas. Nomor SH-01 hingga SH-12 dan AC-01 hingga AC-10 dipertahankan. Revisi ini menambahkan tahap pembuktian teknis dan AC-11 hingga AC-28. Cakupan produk tetap shell.\
\
## 1. Tujuan produk\
\
Pengguna membuka satu jendela Workspace yang siap digunakan tanpa internet, akun, katalog, atau berkas plugin. Pada peluncuran pertama, MiniDock hanya berisi tombol tambah dan Pengaturan. Pengguna memahami mengapa daftar masih kosong, dapat mengubah preferensi, lalu kembali tanpa kehilangan konteks.\
\
Rilis pertama harus membuktikan dua hasil yang berbeda.\
\
1. **Bagi pengguna**, shell berjalan mandiri, dapat dioperasikan dengan keyboard, menyimpan preferensi lokal dan memulihkan jendela dengan benar.\
2. **Bagi pengembang**, satu binary uji dapat menerima ID baru setelah build, membuka tampilan generik untuk ID tersebut, mempertahankan nilainya saat berpindah, lalu melepas sesinya. MiniDock, Navigator dan ContentHost tetap sama. Bukti utama ada di AC-11.\
\
Kelak, setelah pengguna memasang aplikasi, ikon baru dapat muncul tanpa mengganggu pekerjaan yang sedang aktif. Pada v1 perubahan daftar hanya disimulasikan dalam pengujian.\
\
## 2. Batas rilis\
\
| Bagian | Build rilis | Khusus pengujian |\
|---|---|---|\
| Jendela dan antarmuka | Satu jendela, MiniDock, toolbar, Beranda, bilah status, Tambah Aplikasi dan Pengaturan | Komponen shell yang sama pada berbagai ukuran, tema dan konfigurasi layar |\
| Daftar | Sumber lokal langsung memberikan daftar kosong yang sah | Sumber dalam memori dapat mengubah daftar, revisi, urutan dan kondisi gagal |\
| Konten | Hanya tampilan milik shell | Satu penyedia generik dengan nilai yang dapat diedit, dua variasi tata letak dan penghitung peristiwa |\
| Penyimpanan | Preferensi dan diagnostik lokal shell | Profil terpisah, simulasi gagal baca, gagal tulis dan pemulihan |\
| Integrasi | Tidak ada mekanisme memasang atau menjalankan Mini App | Menambahkan dan menghapus entri berarti mengganti data uji di memori |\
\
**Di luar v1** \'97 Implementasi Tables, Notes, Remote Desktop atau Mini App lain, dokumen dan koneksi pengguna, kerja latar belakang aplikasi, katalog, pencarian, unduhan, installer, pembaruan, uninstaller, registry permanen, format paket, SDK publik, ABI plugin, pemuatan dylib, IPC, sandbox plugin, akun, sinkronisasi, lisensi, penandatanganan paket Mini App dan distribusi publik.\
\
**Batas build** \'97 Gunakan kode inti dan jalur navigasi yang sama pada kedua build. Perbedaan hanya pada penyedia yang dipasang saat build, identitas dan profil build, serta alat ukur pengujian. Build rilis tidak mengandung data contoh, penyedia uji, tombol Pasang, loader plugin, atau sakelar untuk mengaktifkan mode simulasi.\
\
## 3. Dasar keputusan dan pembuktian teknis\
\
PoC di `../BloodMiniApps/` menunjukkan dua library Blood arm64 dipanggil melalui jembatan C untuk memperbarui UI dalam satu jendela. Layout, pilihan aplikasi dan state bisnis masih berada di host. Bukti itu belum mencakup UI arbitrer dari paket, ABI stabil, atau isolasi crash native. Jangan menyalin loader, simbol FFI Mini App, cabang khusus aplikasi, atau state bisnis dari PoC.\
\
Gunakan Blood 0.0.23 sebagai acuan awal dan Blood Native UI untuk seluruh UI shell. Tidak menggunakan Rust, GPUI atau WebView. Catat versi yang benar-benar diuji. Kewajiban berjalan tanpa jaringan berlaku saat aplikasi digunakan. Dokumentasikan dependensi build secara terpisah agar build dapat direproduksi dari checkout bersih.\
\
### 3.1 Tahap 00 dan 09 \'97 bukti sebelum memilih implementasi jendela\
\
Keputusan pemilik produk, revisi build-first atas pasal 3.1. Bukti kelayakan memiliki dua gerbang. Kriteria penerimaan, batas produk dan kewajiban regresi untuk rilis tetap berlaku.\
\
G00a pada Gelombang 01 S01 membuka S02 sesudah desain, pengembangan, verifikasi, review independen dan pengujian. Buktikan pin Blood dan Blood Native UI, executable arm64, bundle luring V1 yang sudah diterima, satu jendela native dan penyelesaian keluar pada build F. Uji simpan normal serta gagal dengan tombol merah, Cmd+W dan Cmd+Q. RC1 menuntut permintaan berulang dari minimize, pemulihan dialog yang sama, Dock, fokus awal Coba Lagi, navigasi keyboard, kedua keputusan pada proses berbeda dan satu pelepasan. Batasi klaim ke versi yang diuji.\
\
Gelombang 02 sampai 05 boleh membangun secara bertahap dengan pengujian lokal dan regresi wajib di setiap scope. Pisahkan kebijakan shell dari adapter Blood UI. Dokumentasikan kontrak yang belum terbukti, pemilik, bukti lokal dan cara membatalkan pilihan. Bila kemampuan wajib gagal, tahan jalur terkait dan usulkan perbaikan di Blood UI. Hindari asumsi API tetap dan pertahankan data pengguna ketika mengembalikan versi adapter.\
\
G00b wajib di Gelombang 06 S16 sesudah S14 dan S15, sebelum G09c dan S17. Jalankan ulang V1 sampai V6 pada produk terintegrasi. Buktikan input tertahan saat tersembunyi, sleep dan wake sistem, RC1, geometri dua layar, menu lengkap, VoiceOver, tema serta Reduce Motion. Tuntaskan semua kekurangan native dan tetapkan API serta minimum macOS berdasarkan hasil. Kegagalan wajib atau bukti yang belum tersedia menahan G00b, G09c dan S17. Regresi rilis G10 tetap terpisah.\
\
Tabel berikut mencatat kewajiban kumulatif. Jendela minimal dipakai lebih dulu dan pengujian host dituntaskan pada shell terintegrasi.\
\
PoC memakai `ui.app.run`. Pada salinan paket UI di PoC, `ui.app.QuitPolicy` mencatat keterbatasan pembedaan permintaan tutup dan keluar pada Runner. `WindowInfo` berisi ukuran, skala dan fokus, sedangkan posisi tersedia melalui jalur terpisah seperti `Window.panel_origin`. Verifikasi perilaku pada Mac yang ditargetkan sebelum mengandalkan API tersebut.\
\
| Hal yang dibuktikan dengan jendela minimal | Bukti yang harus dicatat |\
|---|---|\
| Jendela tunggal | Hasil tombol merah, Cmd+W, Cmd+Q, minimize, sembunyikan dan klik Dock sesuai \'a74.3 |\
| Geometri | Posisi terbaca setelah dipindah tanpa resize, ukuran normal terpisah dari fullscreen, pemulihan saat monitor hilang |\
| Kontrol native | Ruang kontrol macOS, drag, ukuran minimum, Retina, pergantian fokus, menu dan shortcut |\
| Aksesibilitas dan tampilan | Fokus keyboard, nama dan peran kontrol di VoiceOver, perubahan tema sistem dan Reduce Motion |\
| Distribusi lokal | Bundle arm64 dapat dibuka dari luar direktori PoC dengan dependensi build yang terdokumentasi |\
\
Catat hasil tiap percobaan, jalur API yang dipilih, keterbatasan dan cara mengujinya kembali. Tetapkan versi minimum macOS berdasarkan hasil uji dan catat versi macOS tertua yang benar-benar diverifikasi. Jika ada perilaku wajib yang belum terbukti, selesaikan percobaan terkait atau tinjau kembali persyaratannya sebelum mengunci keputusan teknis tersebut. Jangan membuat Mini App untuk tahap ini.\
\
## 4. Pengalaman pengguna\
\
### 4.1 Peluncuran dan Beranda\
\
1. Workspace langsung menampilkan jendela utama tanpa dialog masuk atau onboarding wajib. Judul Beranda adalah \'93Workspace\'94.\
2. Saat kosong, tombol + berada di atas MiniDock dan roda gigi di bawah. Area di antaranya kosong. Tidak ada separator atau ikon contoh.\
3. Tombol \'93Tambah Aplikasi\'94 di konten dan + di MiniDock membuka panel yang sama. Panel menampilkan \'93Pemasangan aplikasi belum tersedia di versi ini.\'94 Pengguna memilih \'93Kembali\'94 atau menekan Esc. Tidak ada permintaan jaringan.\
4. Pengguna selalu dapat menuju Beranda melalui menu Tampilan \uc0\u8594  Beranda. Tidak ada aplikasi yang dipilih otomatis saat daftar berubah.\
\
| Kondisi Beranda | Kapan digunakan | Konten |\
|---|---|---|\
| `Loading` | Menunggu hasil pertama | \'93Sedang menyiapkan daftar aplikasi.\'94 Akhiri saat sumber berhasil atau melaporkan gagal. Lewati tampilan ini bila hasil lokal langsung tersedia. |\
| `Empty` | Daftar lengkap yang sah berisi nol entri | \'93Belum ada aplikasi\'94 dan \'93Aplikasi yang Anda pasang nanti akan muncul di MiniDock.\'94 Tampilkan tombol Tambah Aplikasi. |\
| `Ready` | Ada entri valid dan pengguna berada di Beranda | \'93Pilih aplikasi di MiniDock untuk memulai.\'94 Tampilkan jumlah yang sesuai. |\
| `Error` | Sumber gagal dan belum ada daftar tepercaya | \'93Daftar aplikasi tidak dapat dimuat.\'94 Tampilkan Coba Lagi. Pengaturan tetap dapat dibuka. |\
\
Bila sudah ada daftar tepercaya, kegagalan berikutnya mempertahankan daftar dan tujuan saat ini. Tampilkan pemberitahuan bahwa pembaruan gagal beserta Coba Lagi, termasuk ketika bilah status tersembunyi. Panel terbuka tetap berada di depan. Saat kembali ke Beranda, gunakan keadaan terbaru.\
\
### 4.2 Pengaturan dan sesi berikutnya\
\
Roda gigi, menu Workspace \uc0\u8594  Pengaturan dan Cmd+, membuka panel yang sama. Preferensi \'93Tampilkan bilah status\'94 aktif secara default. Perubahan langsung terlihat. Saat pengguna keluar dan membuka kembali Workspace, pulihkan preferensi yang berhasil disimpan serta geometri jendela normal. Mulai dari Beranda tanpa memulihkan panel sementara atau sesi uji.\
\
### 4.3 Perilaku jendela macOS\
\
| Tindakan | Hasil wajib untuk v1 |\
|---|---|\
| Buka lagi saat aplikasi berjalan atau klik ikon Dock | Fokuskan, tampilkan atau pulihkan jendela yang sama. Jangan membuat sesi atau jendela baru. |\
| Minimize atau Cmd+H | Pertahankan tujuan, nilai sesi dan fokus logis. Hentikan pengiriman input ke jendela yang tidak aktif. |\
| Sleep lalu wake | Pertahankan sesi, periksa kembali layar yang tersedia dan pulihkan fokus jika target masih ada. |\
| Masuk dan keluar fullscreen | Pertahankan geometri normal terakhir. Jangan menimpanya dengan ukuran fullscreen. |\
| Tombol merah, Cmd+W atau Cmd+Q | Untuk shell satu jendela v1, ketiganya mengakhiri aplikasi melalui satu prosedur keluar di \'a77.5. |\
| Buka setelah proses berakhir | Buat satu jendela baru dan jalankan alur \'a74.1. |\
\
Sediakan menu Workspace, Edit, Tampilan, Jendela dan Bantuan dengan label bahasa Indonesia. Hubungkan Pengaturan, Sembunyikan, Keluar, Beranda, visibilitas bilah status dan kontrol jendela ke aksi yang sama dengan UI. Aksi Edit mengikuti kontrol yang berfokus. Bantuan cukup menjelaskan fungsi shell dan batas pemasangan secara lokal. Jangan menampilkan aksi Mini App yang belum tersedia.\
\
### 4.4 Navigasi panel sementara\
\
Navigator menyimpan satu tujuan utama, maksimal satu panel sementara, serta tujuan dan fokus asal. Panel menggantikan konten utama selama terbuka. MiniDock tetap dapat digunakan. \'93Kembali\'94 dan Esc menutup satu panel dengan hasil yang sama.\
\
| Urutan tindakan | Hasil |\
|---|---|\
| Beranda \uc0\u8594  Tambah Aplikasi \u8594  Esc | Kembali ke pemicu asal, baik tombol di konten maupun + |\
| A \uc0\u8594  Pengaturan \u8594  Esc | A aktif kembali dengan nilai dan fokus sebelumnya |\
| A \uc0\u8594  Tambah Aplikasi \u8594  Pengaturan \u8594  Esc | Pengaturan mengganti panel sebelumnya. Satu Esc kembali ke A. |\
| Pengaturan \uc0\u8594  Pengaturan | Panel dan asal tetap sama, tanpa riwayat tambahan |\
| A \uc0\u8594  Pengaturan \u8594  pilih B | Tutup panel, buang tujuan kembali, buka B. Esc tidak membuka kembali A. |\
| A \uc0\u8594  Pengaturan \u8594  A dihapus secara sah | Panel tetap terbuka. Saat ditutup, kembali ke Beranda sesuai daftar terbaru. |\
| A \uc0\u8594  Tampilan \u8594  Beranda | Tampilkan Beranda dan pertahankan sesi A selama ID masih terdaftar. |\
\
A dan B di seluruh dokumen adalah entri uji. Bila pemicu asal hilang, pulihkan fokus ke kontrol utama tujuan yang masih valid, lalu ke + bila tidak ada kontrol lain. Membuka panel melalui shortcut menyimpan fokus yang sedang aktif.\
\
## 5. Kontrak antarmuka\
\
Acuan visual proyek berada di `../Workspace-Remote-Desktop.png` dan `../Workspace-Remote-Desktop-Sesi.png`. Ambil pola jendela, MiniDock, toolbar dan bilah status. Daftar perangkat, isi sesi, aksi koneksi dan jumlah ikon pada mockup berada di luar cakupan shell.\
\
### 5.1 Kepemilikan dan perubahan tata letak\
\
| Area | Tanggung jawab shell | Kontribusi penyedia uji |\
|---|---|---|\
| Jendela, menu dan kontrol macOS | Memiliki event loop, drag, resize, minimize, fullscreen dan ruang aman traffic lights | Tidak ada |\
| MiniDock | Mengatur urutan, scroll, fokus, status pilihan, + dan Pengaturan | Metadata entri dari AppSource |\
| Toolbar | Menempatkan judul tujuan aktif dan aksi yang tersedia. Hilangkan aksi kosong. | Judul dan aksi uji opsional |\
| Sidebar dan inspector | Menyediakan ruang hanya jika diminta. Kembalikan seluruh ruang saat tidak digunakan. | Blok uji sederhana di kiri atau kanan |\
| Area konten | Menempatkan satu tampilan aktif di sisa ruang dan mengatur penerimaan input | Kontrol uji generik dengan nilai sementara |\
| Bilah status | Mengatur visibilitas dan menampilkan jumlah entri valid, misalnya \'930 aplikasi\'94 | Teks kontekstual opsional |\
| Pengaturan global | Memiliki preferensi, navigasi utama dan pintasan global | Tidak ada pengaturan bisnis atau navigasi internal aplikasi pada v1 |\
\
Saat tujuan berubah, perbarui konten, judul, aksi, ruang samping, status, penanda aktif dan fokus sebagai satu perubahan. Lepaskan aksi serta referensi tampilan lama. Saat panel terbuka hanya panel menerima input konten dan kontrol panel ditandai. Saat kembali pulihkan susunan tujuan asal.\
\
Untuk AC-28, cukup gunakan dua konfigurasi dari penyedia uji yang sama. Konfigurasi pertama memakai seluruh area konten tanpa elemen opsional. Konfigurasi kedua meminta ruang samping, satu aksi dan teks status. Uji juga pelepasan masing-masing ruang. Tidak perlu membuat editor, panel bisnis, atau sistem ekstensi.\
\
### 5.2 MiniDock dan daftar panjang\
\
- Tempatkan rel vertikal di kiri. Gunakan biru muda pada tema terang, ikon persegi membulat, bidang kontras dan garis vertikal sebagai penanda pilihan. Bedakan fokus keyboard dari status aktif.\
- Daftar pendek menempatkan + setelah ikon terakhir. Separator hanya muncul bila ada entri. Saat daftar melampaui ruang yang tersedia, hanya daftar ikon yang bergulir. Pertahankan + tepat di bawah area scroll dan roda gigi di bagian bawah.\
- Tampilkan satu ikon per ID sesuai urutan sumber. Perubahan nama atau urutan mempertahankan pilihan dan fokus berdasarkan ID. Gulir seperlunya agar ikon yang menerima fokus keyboard terlihat.\
- Jika ikon yang berfokus dihapus, pindahkan fokus ke tetangga berikutnya, lalu sebelumnya, lalu +. Jangan mengaktifkan tetangga secara otomatis. Jika tujuan utama ikut hilang, aturan kembali ke Beranda berlaku.\
- Beri tooltip dan nama aksesibilitas pada setiap tombol ikon. Untuk nama sama, gunakan ID sebagai pembeda di tooltip dan nama aksesibilitas. Ikon yang hilang atau gagal dibaca memakai inisial nama.\
\
### 5.3 Token visual shell\
\
Pusatkan nilai visual pada token yang dipakai semua komponen shell. Angka berikut adalah usulan awal dalam point (pt). Catat penyesuaian setelah pengujian Retina, ukuran minimum dan keterbacaan.\
\
| Kelompok | Aturan awal |\
|---|---|\
| Ukuran | Jendela 1100 \'d7 700, minimum 760 \'d7 480, lebar MiniDock 64, ikon 36, target klik sekurangnya 44 \'d7 44, toolbar 48 dan bilah status 24 |\
| Warna | Warna semantik untuk latar, permukaan, garis, teks, aksen, fokus dan kesalahan. Ikuti tema terang atau gelap sistem, termasuk perubahannya saat berjalan. |\
| Tipografi dan bahasa | Font sistem untuk judul, isi, keterangan dan status. Pisahkan teks UI serta bentuk hitungan dari logika. Bahasa Indonesia adalah satu-satunya bahasa yang wajib di v1. |\
| Jarak dan bentuk | Skala jarak awal 4, 8, 12, 16 dan 24. Gunakan radius konsisten untuk ikon, tombol dan panel serta garis pemisah tipis. |\
| Interaksi dan fokus | Sediakan keadaan normal, hover, ditekan, dipilih, dinonaktifkan dan fokus terlihat. Indikator fokus awal 2 pt. Status aktif dapat dikenali tanpa warna. |\
| Ikon dan gerak | Gunakan simbol konsisten dan pengganti berupa inisial. Jika ada transisi, gunakan durasi bersama dan hilangkan gerak nonesensial saat Reduce Motion aktif. |\
\
### 5.4 Keyboard, fokus dan aksesibilitas\
\
Tangani input sesuai urutan prioritas berikut. Dahulukan perintah yang dicadangkan macOS, kemudian dialog modal shell jika ada, panel sementara, perintah global Workspace, kontrol berfokus, perintah tampilan aktif, lalu perilaku bawaan. Teruskan hanya event yang belum dikonsumsi. Satu event menghasilkan paling banyak satu aksi. Prioritas ini tidak mengharuskan pembuatan dialog baru.\
\
Tab dan Shift+Tab memindahkan fokus secara konsisten di antara kontrol terlihat yang dapat digunakan. Enter atau Spasi mengaktifkan tombol berfokus. Pertahankan pengetikan pada kolom teks. Cmd+, membuka Pengaturan. Esc menutup panel sementara teratas. Saat tidak ada panel, jangan mengubah tujuan utama hanya karena Esc ditekan.\
\
Saat tujuan berubah, simpan fokus logis lama dan pulihkan fokus yang masih valid atau pilih kontrol pertama yang sesuai. Tampilan tersembunyi dikeluarkan dari jalur input, urutan Tab dan pohon aksesibilitas. VoiceOver harus dapat membaca nama, peran, status terpilih dan pesan kesalahan yang relevan. Seluruh alur utama dapat diselesaikan tanpa mouse.\
\
## 6. Persyaratan fungsional\
\
Semua persyaratan berikut berlaku untuk shell v1. Kolom terakhir menunjukkan pemeriksaan utama. Skenario dengan entri aplikasi hanya dijalankan melalui penyedia uji.\
\
| ID | Hasil yang wajib dicapai | Verifikasi utama |\
|---|---|---|\
| SH-01 | Kelola satu jendela, pemulihan melalui Dock dan satu prosedur keluar sesuai \'a74.3. | AC-01, AC-22 |\
| SH-02 | Beranda membedakan menunggu, kosong, berisi dan gagal. Daftar kosong yang sah tidak memunculkan error. | AC-01, AC-04, AC-18 |\
| SH-03 | Bentuk MiniDock dari urutan ID unik. Hanya area daftar yang dapat bergulir. | AC-06, AC-08 |\
| SH-04 | Maksimal satu ikon aplikasi aktif. Pemilihan ulang tidak menggandakan tampilan, mereset nilai atau menambah riwayat. | AC-05, AC-11, AC-23 |\
| SH-05 | Kelola Beranda, Tambah Aplikasi, Pengaturan, tujuan kembali dan fokus asal sesuai \'a74.4. | AC-02, AC-07, AC-17 |\
| SH-06 | Pertahankan sesi ketika berpindah tujuan dan hentikan input ke tampilan tersembunyi. | AC-05, AC-19 |\
| SH-07 | Terapkan penambahan, perubahan label, pengurutan dan penghapusan yang sah tanpa restart. | AC-04, AC-06, AC-07 |\
| SH-08 | Gunakan ikon pengganti, validasi entri dan pulihkan kegagalan tampilan tanpa sesi setengah jadi. | AC-06, AC-09, AC-27 |\
| SH-09 | Simpan preferensi dan geometri normal secara lokal, atomik dan aman saat pemulihan gagal. | AC-03, AC-09, AC-20, AC-21 |\
| SH-10 | Dukung keyboard, fokus terlihat, pemulihan fokus dan VoiceOver. | AC-02, AC-08, AC-26 |\
| SH-11 | Bedakan gangguan sumber dari daftar kosong dan pertahankan daftar tepercaya terakhir. | AC-09, AC-14, AC-15 |\
| SH-12 | Build rilis mandiri, tanpa data uji, dependensi PoC, loader Mini App atau permintaan jaringan oleh shell. | AC-01, AC-10, AC-25 |\
| SH-13 | Buka ID yang baru ditentukan setelah build melalui inti shell yang sama. | AC-11 |\
| SH-14 | Buat sesi saat diperlukan, lepaskan tepat sekali, pisahkan sesi baru dari sesi lama. | AC-12, AC-13, AC-24 |\
| SH-15 | Tolak hasil kedaluwarsa dan bedakan revisi data, status sumber, identitas sesi dan pilihan pengguna. | AC-14, AC-15, AC-16 |\
| SH-16 | Ganti seluruh susunan tampilan secara konsisten tanpa meninggalkan ruang, aksi atau fokus lama. | AC-17, AC-28 |\
| SH-17 | Hentikan pekerjaan visual yang tidak terlihat dan jaga jumlah resource tetap terkendali. | AC-19, AC-23, AC-24, \'a78 |\
| SH-18 | Terapkan token visual, label terpusat, menu lokal, tema sistem dan Reduce Motion. | AC-02, AC-26, AC-28, \'a78 |\
| SH-19 | Pisahkan identitas build dan profil, batasi diagnostik serta sediakan jalur pemulihan preferensi. | AC-09, AC-20, AC-25, \'a78 |\
\
## 7. Arsitektur dan kontrak internal\
\
### 7.1 Batas tanggung jawab\
\
| Komponen | Tanggung jawab |\
|---|---|\
| Shell | Memiliki jendela, event loop, menu, tema, fokus, tata letak global dan prosedur keluar. |\
| Navigator | Menyimpan tujuan utama, panel, fokus asal dan urutan pilihan. Memvalidasi tujuan saat daftar berubah. |\
| MiniDock | Merender metadata dan mengirim tindakan pengguna berdasarkan ID. Tidak memilih tipe tampilan. |\
| AppSource | Menyediakan daftar lengkap, revisi dan hasil pembacaan. Sumber rilis selalu lokal dan kosong. |\
| ContentHost | Menempatkan tampilan aktif beserta elemen opsional, mengatur pergantian sesi dan meneruskan input. |\
| ViewProvider | Dalam pengujian, membuat tampilan generik dan memiliki nilai sementara sesi. Melaporkan sukses atau gagal. |\
| Preferences | Membaca, memvalidasi, memigrasikan bila didukung dan menyimpan preferensi shell. |\
\
Batas ini dapat diwujudkan sebagai modul atau fungsi dalam satu proses Blood. Tidak perlu membuat service, proses terpisah atau sistem plugin. MiniDock, Navigator dan ContentHost tidak boleh berisi daftar ID tertentu, cabang per nama aplikasi, tipe event bisnis atau field bisnis. Shell hanya menyimpan referensi sesi yang dikelola penyedia.\
\
### 7.2 Data dan identitas\
\
Nama berikut mendefinisikan perilaku internal. Sesuaikan sintaks dengan Blood. Perubahan makna data harus disertai pembaruan kontrak, pengujian penyedia dan catatan kompatibilitas. Kontrak ini belum menjadi ABI publik.\
\
| Data | Definisi |\
|---|---|\
| `AppId` | ID stabil dan unik dalam daftar. Untuk v1 gunakan huruf kecil ASCII, angka, titik atau tanda hubung, diawali huruf atau angka. Bandingkan persis, tolak ID kosong, spasi dan huruf besar tanpa normalisasi diam-diam. Misalnya `uji-17`. |\
| `AppDescriptor` | AppId, nama tampilan berisi teks setelah spasi tepi dihapus dan referensi ikon opsional. Ikon berupa kunci aset lokal yang dikenal shell. Tidak memuat URL, jalur executable atau alamat fungsi. |\
| `AppSnapshot` | Daftar lengkap descriptor berurutan dan revisi yang meningkat setiap kali isi berubah selama masa sumber berjalan. Hasil ulang data identik dapat memakai revisi yang sama. |\
| `Destination` | Tujuan utama `Home` atau `App(AppId)`, dengan panel sementara opsional `AddApps` atau `Settings`. Identitas panel terpisah dari AppId. |\
| `SessionId` | Identitas unik untuk satu masa hidup sesi. Maksimal satu sesi hidup per AppId. Buat identitas baru setelah sesi lama dilepas walaupun AppId digunakan lagi. |\
| `ViewId` | Identitas lokal opsional milik penyedia untuk membedakan tampilan dalam satu sesi. Tidak menjadi ikon, identitas dokumen, koneksi atau tujuan global. |\
| `Preferences` | Versi skema, visibilitas bilah status dan geometri normal terakhir dalam pt. Tidak memuat daftar aplikasi, panel atau sesi. |\
\
### 7.3 Konsistensi snapshot dan pemulihan sumber\
\
Pisahkan **revisi daftar terakhir yang diterapkan**, **status kesehatan sumber** dan **urutan permintaan**. Pada startup, baca preferensi, buka jendela, hubungkan sumber dan minta daftar awal. Jalankan perubahan UI secara berurutan di event loop shell. Sumber lokal boleh langsung memberikan hasil. Sumber uji yang menunda respons harus berakhir dengan hasil atau batas waktu yang dilaporkan sebagai kegagalan.\
\
1. Abaikan hasil permintaan yang sudah digantikan, termasuk kegagalan yang datang terlambat. Untuk v1 cukup satu permintaan aktif dengan penanda urutan. Abaikan revisi yang lebih lama dari revisi terpasang.\
2. Susun kandidat sebelum menyentuh UI. Lewati descriptor tidak valid saat menyusun kandidat. Untuk ID ganda gunakan kemunculan valid pertama. Duplikasi saja tidak membuat daftar dianggap rusak. Nama sama dengan ID berbeda diperbolehkan. Ikon hilang hanya memerlukan inisial.\
3. Jika sumber melaporkan data parsial, pembacaan gagal, atau descriptor wajib rusak sehingga keanggotaan daftar tidak dapat dipastikan, tolak seluruh kandidat. Pertahankan revisi, pilihan, sesi, fokus dan jumlah terakhir. Tanpa daftar tepercaya gunakan `Error`. Sediakan Coba Lagi. Data yang diperbaiki dapat dikirim ulang dengan revisi yang belum pernah diterapkan.\
4. Untuk hasil sah dengan revisi terpasang dan isi sama, pulihkan status sumber tanpa membuat ulang tampilan. Revisi sama dengan isi berbeda adalah kesalahan sumber. Pertahankan data lama dan minta pembacaan ulang.\
5. Untuk revisi baru yang lengkap dan tepercaya, hitung selisih berdasarkan AppId. Terapkan daftar, hitungan, pilihan, tujuan kembali, fokus dan susunan konten secara serentak. Hanya ketiadaan ID pada daftar lengkap tepercaya yang berarti penghapusan. Daftar kosong sah menghapus semua entri.\
\
| Perubahan yang diterima | Tindakan |\
|---|---|\
| ID baru | Tampilkan ikon sesuai urutan tanpa membuka sesi atau memindahkan pengguna. |\
| Nama, ikon atau urutan berubah | Perbarui metadata, termasuk judul aktif. Pertahankan SessionId, nilai dan fokus berdasarkan ID. |\
| ID aktif hilang | Lepaskan sesi dan fokusnya. Kembali ke Beranda `Ready` jika ada entri tersisa atau `Empty` jika tidak ada. |\
| ID asal di balik panel hilang | Lepaskan sesinya segera. Pertahankan panel dan ubah tujuan kembali ke Beranda. Penambahan ulang ID tidak memulihkan tujuan lama. |\
| ID tersembunyi lain hilang | Lepaskan sesinya tanpa mengubah tujuan aktif. |\
| Sumber gagal lalu pulih | Tampilkan atau hilangkan pesan sumber secara independen dari error tampilan dan kegagalan simpan. Jangan mereset sesi yang masih valid. |\
\
### 7.4 Siklus hidup sesi dan penggunaan resource\
\
| Keadaan | Perilaku dan transisi |\
|---|---|\
| `Registered` | ID terdapat dalam daftar, belum ada sesi. Pemilihan pertama menuju `Opening`. |\
| `Opening` | Minta penyedia membuat sesi satu kali. Hasil yang sah menuju `Active`, kegagalan menuju `Failed`. |\
| `Active` | Satu tampilan terlihat dan menerima input saat jendela aktif. Memilih ulang ID yang sama tidak membuat sesi atau riwayat baru. |\
| `Inactive` | Saat berganti tujuan atau membuka panel, pertahankan nilai dan fokus logis. Hentikan input, rendering reguler, animasi dan timer visual. Pemilihan kembali mengaktifkan sesi yang sama. |\
| `Failed` | Lepaskan resource yang baru dibuat sebagian. Tampilkan \'93Aplikasi tidak dapat dibuka\'94 dengan Coba Lagi dan Beranda. Ulangi hanya jika ID masih terdaftar. |\
| `Disposed` | Penghapusan sah atau keluar mengakhiri masa hidup entri. Batalkan pekerjaan tertunda, lepaskan sesi yang ada tepat sekali dan hapus referensi, fokus, aksi serta langganannya. |\
\
`Registered` dan `Failed` tidak menghitung sesi hidup. `Disposed` bersifat terminal untuk masa hidup lama. Jangan menahan tampilan tersembunyi di pohon aksesibilitas. Saat jendela disembunyikan atau diminimalkan, pertahankan tujuan tetapi hentikan kerja visual sampai terlihat kembali. Tidak ada penghapusan otomatis sesi hanya karena lama tidak dipilih.\
\
Gunakan penyedia tampilan **sinkron** yang sederhana untuk v1. Tandai setiap pilihan baru dengan urutan yang membatalkan pilihan sebelumnya. Hasil pembukaan hanya boleh mengubah tampilan jika tujuan, masa hidup entri dan urutan pilihan masih sesuai. Event sesi harus cocok dengan SessionId yang masih hidup. Buang hasil lama dan lepaskan resource sementara tanpa mengambil alih toolbar, fokus atau input. AC-16 cukup menyuntikkan event tertunda ke antrean uji. Tidak perlu membangun runtime asinkron.\
\
### 7.5 Preferensi, pemulihan dan keluar\
\
- Keputusan O02. Pemilik produk mengonfirmasi namespace GitHub ojiepermana. Gunakan bundle identifier permanen io.github.ojiepermana.workspace untuk rilis dan io.github.ojiepermana.workspace.test untuk uji. Pada tahap 01 periksa keunikan dan isolasi keduanya terhadap satu sama lain dan PoC. Gunakan identitas dan direktori profil berbeda untuk rilis, pengujian dan PoC. Simpan data shell di Application Support milik pengguna, terpisah dari bundle.\
- Terapkan perubahan bilah status segera dan coba simpan saat berubah. Gabungkan rentetan perpindahan atau resize menjadi satu penulisan setelah interaksi mereda. Catat perpindahan tanpa resize. Tulis melalui berkas sementara di direktori yang sama lalu ganti secara atomik.\
- Simpan posisi dan ukuran normal terakhir. Saat peluncuran, perubahan monitor atau wake, validasi ukuran, skala dan area kerja layar yang tersedia. Sesuaikan atau pusatkan ulang bila perlu agar bilah judul, kontrol macOS, + dan Pengaturan terjangkau. Utamakan area kerja yang tersedia jika ukurannya lebih kecil dari minimum usulan.\
- Jika data hilang, pakai default. Jika rusak, gunakan default yang aman dan pertahankan berkas asli untuk pemulihan sebelum menggantinya. Migrasikan hanya versi lama yang dikenali dan validasi hasil sebelum menulis. Untuk versi lebih baru atau tidak dikenal, gunakan default selama sesi, beri tahu pengguna dan jangan menimpa berkas.\
- Jika penulisan gagal, pertahankan perubahan di memori dan berkas valid terakhir. Tampilkan \'93Perubahan belum tersimpan\'94 di area yang tetap terlihat tanpa bilah status. Sediakan Coba Lagi. Bersihkan pesan hanya setelah simpan berhasil.\
- Sediakan cara peluncuran lokal terdokumentasi untuk membuka shell dengan preferensi default sementara, tanpa membaca atau menimpa preferensi asli. Mekanisme pemulihan ini tidak dapat mengaktifkan data uji.\
- Saat keluar, hentikan penerimaan pekerjaan baru, simpan perubahan tertunda yang boleh ditulis, hentikan langganan dan lepaskan seluruh sesi. Jika penulisan terakhir gagal, tawarkan Coba Lagi atau Keluar Tanpa Menyimpan sebelum melepaskan sesi dan mengakhiri proses. Jangan menjalankan prosedur pelepasan dua kali.\
\
### 7.6 Diagnostik dan batas fase berikutnya\
\
Bedakan kesalahan sumber, validasi descriptor, pembukaan tampilan, preferensi dan jendela. Pesan di UI menjelaskan dampak serta tindakan pemulihan. Log lokal cukup menyimpan waktu, kategori, kode, operasi dan hasil. Jangan merekam isi kontrol, ketikan, dokumen atau data pribadi. Batasi ukuran dan masa simpan log. Usulan awal 5 MB total per profil dan paling lama 7 hari, dengan pembersihan saat mulai atau rotasi. Kegagalan log tidak boleh menghentikan shell. Tidak ada pengiriman telemetri.\
\
Kelak, sumber instalasi hanya menerbitkan entri setelah pemasangan berhasil dan aplikasi siap dibuka. Keputusan tentang kompatibilitas paket, perolehan UI, izin, isolasi crash native, pekerjaan latar belakang dan banyak dokumen atau koneksi per aplikasi tetap ditunda. V1 hanya menangani kegagalan yang dilaporkan penyedia uji. Tidak ada jaminan pemulihan dokumen atau ketahanan terhadap crash library di proses yang sama.\
\
## 8. Target kualitas dan verifikasi\
\
### 8.1 Syarat wajib\
\
- **Kemandirian.** Periksa isi bundle, dependensi build dan hasil penautan untuk memastikan tidak ada loader atau dependensi PoC, termasuk yang tertaut langsung. Jalankan rilis tanpa checkout dan tanpa folder PoC. Amati upaya jaringan yang berasal dari shell selama startup, Beranda, Tambah Aplikasi, Pengaturan dan keluar. Hasil wajib nol upaya jaringan dan nol proses Mini App. Ulangi alur dengan jaringan mati.\
- **Sesi.** Untuk dua ID yang sudah dibuka, 1.000 perpindahan tidak membuat sesi ketiga atau terus membuat ulang sesi yang sama. Setelah semua ID dihapus, jumlah sesi hidup, langganan per sesi dan referensi fokus sesi harus nol. Bandingkan penghitung pembuatan dan pelepasan serta tren memori setelah pemanasan.\
- **Antarmuka.** Verifikasi pada Retina, ukuran minimum, fullscreen, perubahan monitor, sleep dan wake. Uji tema terang dan gelap beserta pergantian saat berjalan, Reduce Motion, menu, keyboard dan VoiceOver. Tidak boleh ada kontrol wajib terpotong atau fokus pada tampilan tersembunyi.\
- **Pemulihan.** Uji preferensi hilang, rusak, skema lebih baru, migrasi bila tersedia dan peluncuran dengan default sementara. Pastikan berkas yang dilindungi tetap identik. Verifikasi isolasi profil, rotasi dan batas retensi log menggunakan data uji.\
\
### 8.2 Sasaran ukur awal\
\
| Metrik | Usulan target | Cara mengukur |\
|---|---|---|\
| Startup | p95 \uc0\u8804  2 detik | 20 peluncuran proses rilis hingga Beranda tampil dan menerima input |\
| Pergantian tujuan | p95 \uc0\u8804  100 ms | 100 perpindahan antara dua tampilan uji yang sudah terbuka, dari aktivasi hingga frame tujuan terlihat dan siap menerima input |\
| CPU idle | Rata-rata \uc0\u8804  1% dari satu inti | Rilis kosong di Beranda, jendela terlihat, tanpa interaksi selama 5 menit setelah pemanasan |\
| Memori idle | \uc0\u8804  100 MB | Catat physical footprint proses pada periode idle yang sama dan laporkan puncak serta nilai akhir |\
| Ketahanan | 8 jam | Catat kondisi awal dan akhir, tren memori, jumlah sesi, respons input dan kegagalan selama shell tetap terbuka |\
\
Catat model Mac, RAM, versi macOS dan Blood, identitas build, alat ukur dan kondisi pengujian. Untuk p95, urutkan sampel dari kecil ke besar dan ambil sampel ke-19 dari 20 atau ke-95 dari 100. Pengukuran dan peninjauan penyimpangan wajib dilakukan. Angka pada tabel adalah sasaran awal, belum merupakan hasil benchmark. Penyimpangan harus dicatat bersama dampak dan keputusan tindak lanjut. Syarat wajib \'a78.1 tetap berlaku.\
\
## 9. Skenario penerimaan\
\
**R** berarti build rilis. **U** berarti build uji dengan inti shell yang sama. **R/U** dijalankan pada keduanya sesuai data yang tersedia. A dan B adalah sebutan untuk ID simulasi `uji-a` dan `uji-b`. C mewakili ID baru berawalan `uji-` dengan akhiran acak berupa huruf kecil dan angka yang dihasilkan setelah build. Seluruh pengujian bersifat lokal.\
\
### 9.1 Perilaku dasar\
\
| ID | Build | Langkah | Kriteria lulus |\
|---|---|---|---|\
| AC-01 | R | Buka profil baru dengan jaringan mati. | Satu jendela, Beranda kosong, nol ikon aplikasi. + dan roda gigi tersedia di MiniDock. |\
| AC-02 | R/U | Buka Tambah Aplikasi dari kedua pemicu. Ulangi dengan Esc dan Kembali. | Pesan sama, daftar tetap, fokus kembali ke pemicu yang benar. Tidak ada akses jaringan. |\
| AC-03 | R | Sembunyikan bilah status, pindahkan jendela tanpa resize, keluar dan buka ulang. Setelah memeriksa posisi, ubah ukuran, keluar dan buka ulang sekali lagi. | Pada pembukaan pertama, posisi baru dan pilihan bilah status pulih. Pada pembukaan kedua, ukuran normal baru juga pulih. Keduanya menampilkan Beranda tanpa panel lama. |\
| AC-04 | U | Tahan hasil awal, lalu kirim daftar kosong, A, kemudian A dan B. | Beranda berpindah dari menunggu ke kosong lalu berisi. Jumlah 0 \uc0\u8594  1 \u8594  2. Tidak ada sesi dibuka otomatis. |\
| AC-05 | U | Ubah nilai A, pilih A kembali, buka B, buka Pengaturan, kembali, lalu pilih A. | Pemilihan ulang tidak mereset nilai. B pulih setelah panel ditutup. Nilai A tetap, hanya A yang aktif pada akhir uji. |\
| AC-06 | U | Ubah label dan urutan, kirim ID ganda, nama sama, ikon hilang lalu revisi lama. | ID valid pertama menang, ikon memakai inisial bila perlu, nama sama dapat dibedakan. Pilihan dan nilai mengikuti ID, revisi lama diabaikan. |\
| AC-07 | U | Hapus ID aktif. Ulangi ketika Pengaturan menutupi tujuan tersebut. | Kasus pertama langsung ke Beranda. Kasus kedua mempertahankan panel sampai ditutup. Keduanya melepas sesi dan fokus lama. |\
| AC-08 | U | Uji 0, 1, 8, 30 dan 100 entri pada ukuran minimum. Fokuskan ikon di luar area awal, urutkan ulang lalu hapus ikon berfokus yang tidak aktif. | Semua entri terjangkau dengan keyboard. Fokus terlihat dan pindah sesuai \'a75.2 tanpa mengubah pilihan aktif. + dan roda gigi tetap tersedia. |\
| AC-09 | U | Simulasikan secara terpisah kegagalan sumber sebelum dan sesudah daftar valid, kegagalan tampilan dan preferensi rusak. | Tampil kondisi gagal atau daftar tepercaya sesuai \'a74.1. Coba Lagi dapat memulihkan sumber dan tampilan. Preferensi rusak memakai default. |\
| AC-10 | R | Periksa artefak, dependensi dan hasil penautan. Jalankan bundle di luar direktori pengembangan. | Tidak ada Tables, Notes, library atau loader PoC, penyedia uji, data uji maupun path absolut ke checkout. |\
\
### 9.2 Modularitas, konsistensi dan navigasi\
\
| ID | Build | Langkah | Kriteria lulus |\
|---|---|---|---|\
| AC-11 | U | Setelah build, jalankan A dan B, hasilkan ID C baru saat runtime, tambahkan C, buka dengan keyboard, edit nilainya, beralih ke A dan B, ubah nama dan urutan C, kembali ke C lalu hapus saat aktif. | Tanpa restart, rebuild atau perubahan inti, C mempertahankan nilai dan fokus logisnya sampai dihapus. Nilai A dan B tidak terpengaruh. Beranda kembali dengan A dan B. Catat ID C dan identitas binary sebagai bukti. |\
| AC-12 | U | Edit A, pilih B lalu hapus A saat tersembunyi tanpa panel. | B tetap aktif. Sesi A dilepas tepat sekali bersama fokus, aksi, timer dan langganannya. |\
| AC-13 | U | Tambahkan kembali AppId A, buka A, lalu kirim event dari sesi A lama. | SessionId baru, nilai awal bersih, event lama diabaikan. |\
| AC-14 | U | Edit A. Kirim daftar yang rusak sebagian sehingga A tidak terbaca, lalu daftar yang seluruhnya rusak. Pulihkan data dan terakhir kirim daftar kosong yang sah. | Dua hasil rusak tidak memajukan revisi atau membuang nilai A. Pemulihan berhasil. Hanya daftar kosong sah yang melepas A tepat sekali. |\
| AC-15 | U | Terapkan revisi 7, simulasikan gagal lalu Coba Lagi dengan revisi 7 identik. Terapkan revisi 8 diikuti kegagalan lama. | Pesan gagal hilang tanpa membuat ulang sesi. Kegagalan lama tidak menimpa keberhasilan revisi 8. |\
| AC-16 | U | Pilih A lalu B. Suntikkan hasil pembukaan A lama setelah B aktif. | Konten, judul, aksi, fokus dan input tetap milik B. Tidak ada sesi tambahan atau resource sementara tersisa. |\
| AC-17 | U | Jalankan seluruh urutan panel pada \'a74.4 termasuk Cmd+, berulang, mengganti panel, memilih B dan menghapus tujuan asal. | Satu panel, satu tujuan kembali, satu Esc. Fokus pulih atau menuju kontrol pengganti yang valid. |\
| AC-18 | U | Dari daftar A dan B, hapus A saat aktif, lalu hapus B. | Beranda pertama berstatus Ready, meminta pengguna memilih aplikasi dan menunjukkan jumlah 1 tanpa memilih B. Setelah B hilang muncul Beranda kosong. |\
| AC-19 | U | Fokuskan field A, pindah ke B atau panel, lalu ketik, klik, tekan Spasi dan gunakan shortcut. | Hanya tujuan terlihat yang merespons. Setiap event diproses satu kali. Nilai A tidak berubah dan penghitung kerja visual A tidak bertambah. |\
\
### 9.3 Pemulihan, aksesibilitas dan isolasi\
\
| ID | Build | Langkah | Kriteria lulus |\
|---|---|---|---|\
| AC-20 | U | Gagalkan penggantian berkas saat bilah status disembunyikan. Coba simpan ulang, buka kembali dan uji kegagalan terakhir saat keluar. | Perubahan sesi bertahan, pesan terlihat, berkas lama valid. Setelah berhasil, pesan hilang dan preferensi pulih. Jalur keluar mengikuti \'a77.5. |\
| AC-21 | R | Pindahkan jendela ke monitor kedua tanpa resize, masuk fullscreen, keluar dari aplikasi, lepaskan monitor lalu buka kembali. | Ukuran normal terakhir dipertahankan atau disesuaikan agar muat. Judul, kontrol macOS, + dan Pengaturan terjangkau. |\
| AC-22 | R/U | Uji buka berulang, minimize, Cmd+H, Dock, sleep dan wake. Ulangi terpisah untuk tombol merah, Cmd+W dan Cmd+Q. | Selama proses hidup hanya ada satu jendela dan konteks tetap ada. Setiap jalur keluar melepaskan sesi sekali. Peluncuran baru mulai dari Beranda. |\
| AC-23 | U | Lakukan 1.000 perpindahan antara dua tampilan yang sudah dibuka. | Total sesi yang dibuat tetap dua, masukan tetap responsif dan penghitung resource tidak terus bertambah. Laporkan tren memori. |\
| AC-24 | U | Buka beberapa entri, sisakan satu aktif, hapus seluruh daftar secara sah lalu keluar. | Nol sesi, referensi fokus sesi dan langganan per sesi. Jumlah pelepasan sama dengan jumlah sesi yang dibuat, tanpa pelepasan ganda saat keluar. |\
| AC-25 | R | Jalankan bundle di lingkungan tanpa checkout, direktori PoC atau profil pengembangan. Pantau seluruh alur \'a78.1 dan ulangi offline. | Shell mandiri, profil terpisah, nol upaya jaringan oleh shell dan nol proses Mini App. |\
| AC-26 | R/U | Gunakan keyboard dan VoiceOver untuk mengoperasikan Beranda, menu, panel, daftar dan tampilan uji jika tersedia. | Nama, peran, pilihan dan error terbaca. Fokus terlihat, urutan dua arah benar dan tampilan tersembunyi tidak terjangkau. |\
| AC-27 | U | Berikan descriptor valid yang sengaja tidak dilayani penyedia uji. Pilih ID, coba lagi lalu kembali ke Beranda. | \'93Aplikasi tidak dapat dibuka\'94 tampil dengan dua aksi yang berfungsi. Tidak ada sesi setengah jadi. Entri lain tetap dapat digunakan. |\
| AC-28 | U | Ganti dua konfigurasi layout \'a75.1, buka panel lalu kembali. Ulangi dengan bilah status disembunyikan dan pada ukuran minimum. | Tidak ada ruang kosong bekas sidebar atau inspector, aksi usang, teks status lama, atau fokus tersisa. Konteks yang dipulihkan benar. |\
\
## 10. Urutan implementasi dan definisi selesai\
\
Setiap tahap menyertakan pengujian bagian yang sudah tersedia dan regresi tahap sebelumnya. Kolom verifikasi menunjukkan kapan bukti lengkap dapat diperiksa. Hindari membangun navigasi sementara yang harus diganti setelah UI selesai.\
\
| Tahap | Hasil | Verifikasi |\
|---|---|---|\
| 00 \'b7 Kelayakan teknis | Jalur build sementara, bundle luring, jendela arm64 dan keluar aman | G00a pada S01 dengan V1 dan simpan normal serta gagal termasuk RC1 F. API dan batas macOS masih sementara |\
| 01 \'b7 Fondasi proyek | Proyek mandiri, bundle arm64, identitas rilis dan uji, profil terpisah, instruksi build | Periksa artefak awal dan peluncuran dari luar proyek |\
| 02 \'b7 Kontrak internal | Identitas, tujuan, snapshot, siklus hidup, aturan transisi dan batas penyedia | Uji aturan data serta transisi tanpa jendela |\
| 03 \'b7 Jendela | Satu jendela, fokus, tutup, keluar, reopen dan pembacaan geometri | Uji siklus jendela \'a74.3 tanpa bergantung pada MiniDock |\
| 04 \'b7 Tata letak | Token, MiniDock, toolbar, Beranda, bilah status, ContentHost dan sumber kosong | AC-01, pemeriksaan visual dan fokus dasar |\
| 05 \'b7 Navigasi | Navigator, dua panel, menu, input dan fokus kembali | AC-02 dan jalur tanpa entri pada \'a74.4 |\
| 06 \'b7 Preferensi | Simpan atomik, pemulihan geometri, skema, profil dan default sementara | AC-03, AC-21, uji skema preferensi dan peluncuran dengan default sementara |\
| 07 \'b7 AppSource | Sumber uji di memori, validasi, revisi, hitungan dan scroll | AC-04, jalur daftar AC-06 dan AC-08, uji keputusan sumber \'a77.3 |\
| 08 \'b7 ViewProvider | Penyedia generik, nilai uji, siklus hidup dan dua konfigurasi layout | AC-05 hingga AC-08, AC-11 hingga AC-13, AC-17 hingga AC-19, AC-22 hingga AC-24 dan AC-28 |\
| 09 \'b7 Ketahanan | Injeksi kegagalan, penolakan event lama, pemulihan dan diagnostik, validasi host terintegrasi dan keputusan API serta dukungan macOS final | AC-09, AC-14 hingga AC-16, AC-20, AC-27 serta verifikasi pemulihan dan log \'a78.1. S16 memerlukan G00b sebelum G09c dan S17 |\
| 10 \'b7 Validasi rilis | Build bersih, aksesibilitas, isolasi dan pengukuran | AC-10, AC-25, AC-26, regresi AC-01 hingga AC-28 dan seluruh \'a78 |\
\
### Definisi selesai\
\
- Seluruh SH-01 hingga SH-19 dan AC-01 hingga AC-28 terpenuhi pada build yang ditentukan. Catat hasil, lingkungan, bukti dan setiap kegagalan yang masih terbuka. Skenario yang belum dijalankan belum dianggap lulus.\
- Bukti AC-11 menunjukkan ID yang dibuat setelah build dapat dibuka, diedit dan dihapus. Periksa pula bahwa komponen inti tidak memiliki cabang khusus ID atau tipe aplikasi.\
- Syarat wajib \'a78.1 lulus. Hasil ukur \'a78.2 tersedia beserta keputusan atas setiap penyimpangan. Catat minimum macOS yang didukung dan versi toolchain yang diuji.\
- Tersedia instruksi build, pengujian, peluncuran dari checkout bersih dan pemulihan preferensi. Sertakan tangkapan layar Beranda kosong, Pengaturan dan dua konfigurasi tampilan uji. Tandai gambar simulasi dengan jelas.\
- Bundle rilis membuka Workspace kosong dan mandiri. Penerimaan shell tidak bergantung pada adanya Mini App, katalog, installer atau paket plugin.\
}