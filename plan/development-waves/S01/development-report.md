# Pengembangan S01 T2 · Laporan teknis G00a

**Mandat aktual DEV07.** Pengguna menyetujui build-first dan O02. Riwayat hingga DEV06 beserta status terhalang memakai batas lama. [G00a](../../../docs/specs/0001-technical-feasibility/verify.md#g00a) mengambil desain dan T1 yang diadopsi, T2 tentang keputusan simpan F dan batas adapter, verifikasi, review independen dan test. Build arm64, satu jendela dan V1 tetap wajib. S02 menunggu serah terima G00a. Seluruh bukti host V1 hingga V6 pada produk termasuk kegagalan menu pindah ke [S16 T5](../../../docs/specs/0016-stability-accessibility.md#gerbang-host-g00b) sebagai G00b sebelum G09c. Pertahankan PID F yang tertunda tanpa input. O02 menetapkan identitas di PRD dengan pemeriksaan terpisah di S02.

## Arsip sesi dengan mandat sebelumnya

Gelombang 01, 1 Januari 2027. Leader Sol menulis probe Blood Native UI di main dari `e1389eb6822de909b57f71b5887454dc1b5c621e`. Sumber, konfigurasi C, langkah operator, PID, batas pengukuran serta empat log ada di [hasil C](../../../experiments/s01/README.md#s01-t2-pada-1-januari-2027). SHA binary C dapat dicocokkan dengan hasil build lokal sesi ini. Perubahan ini tercatat pada commit yang memuat laporan, melalui `git log -1 --format=%H -- plan/development-waves/S01/development-report.md` untuk revisi awal.

| Syarat | Harapan | Pengamatan | Pemeriksaan | Exit | Hasil |
|---|---|---|---|---|---|
| Build C | Runner Blood UI arm64 | Pemeriksaan tipe, build terkunci dan penandatanganan selesai | `sh experiments/s01/build.sh` | 0 | Lulus |
| Logika V3 | Tunda satu kali dan kunci keputusan akhir | Dua skenario lulus | `blood test` dari experiments/s01 | 0 | Lulus untuk logika |
| V2 | Satu proses dan satu jendela, fokus pulih | PID dan handle stabil pada sampel. Aktivasi dan fokus kontrol belum terbukti | open biasa dan latar, hide terarah | 0 untuk empat proses | Terhalang |
| V3 | Tulis gagal, putuskan, tutup sekali | Dua callback, retry menghasilkan 01. Skip membiarkan target absen. Runner melaporkan nol jendela dan handle nol sesudah close | Dua permintaan terminate per PID, pilihan lewat send | 0 untuk empat proses | Parsial |
| RC1 | Cmd+Q dari minimize, pulihkan lewat Dock, operasikan kedua pilihan dengan keyboard | UI elements enabled bernilai false pada host. Operator diperlukan untuk mengamati kondisi awal dan fokus | `osascript -e 'tell application "System Events" to get UI elements enabled'` | 0 | Terhalang |

Pada pemeriksaan awal `blood test --frozen` menolak checkout yang berubah (exit 2). `blood test` mengeksekusi dua kasus. Build binary memakai lock melalui `blood build --frozen`. Pada percobaan awal sebelum C, proses yang menunggu keputusan dihentikan lewat SIGTERM untuk membersihkan probe. Empat log C memakai proses baru dengan keputusan dan exit normal.

## Serah terima Developer

Worker S01-T2-dev01, sesi anak Codex, mode session, pendamping terdelegasi. Rute yang diminta Sol high. Host memberi READY, konfirmasi TASK dan hasil parsial, tanpa tanda terima model efektif terpisah. Worker berhenti setelah memeriksa jejak A dan B, API host, diff dan uji logika. Worker menandai risiko Coba Lagi mendahului pembuatan direktori. Leader memperbaikinya pada mode otomatis, membangun ulang dan menguji keempat proses C. Worker selesai sebelum log final dan koreksi terakhir. Review independen, Verify dan Test masih menunggu penyelesaian T2.

Risiko utama ialah menganggap pesan otomatis sebagai input keyboard atau menghitung penutupan Runner sebagai pelepasan sesi. Operator perlu menguji fokus, Dock, kedua keputusan dan penutupan aktual sesuai protokol. Ulangi dengan profil temporer baru dan tanpa S01_DECISION. Pada kegagalan, pertahankan log dan catat PID serta handle. Untuk membandingkan dengan B gunakan sumber di basis DEV01. Perubahan dibatasi pada eksperimen dan bukti. G00 tertahan. Tidak ada publikasi.

## DEV03 · Fokus awal RC1

Leader menulis perubahan T2 pada main di atas commit DEV02. Sesi S01-T2-dev03 meninjau pin Blood UI. Sesi S01-T2-debug01 memeriksa penyebab secara baca saja dan berhenti sebelum perubahan. Keduanya sesi anak Sol high sesuai rute yang diminta. Host tidak memberikan tanda terima model efektif untuk sesi anak. Leader mengendalikan hanya S01 lewat Computer. [BUG-001](bugs/BUG-001.md) memuat reproduksi dan batas perbaikan.

| Pemeriksaan | Harapan | Hasil | Exit | Bukti |
|---|---|---|---|---|
| Uji regresi dengan logika C | Reproduksi kontrol tanpa fokus | 2 uji sebelumnya hijau, uji fokus merah | 1 | [Log sebelum perbaikan](../../../experiments/s01/evidence/rc1-c-focus.log) |
| `blood test` di eksperimen | Fokus satu kali, permintaan tambahan dan pilihan final terjaga | 3 dari 3 lulus | 0 | [Uji siklus](../../../experiments/s01/lifecycle_tests.blood) |
| `sh experiments/s01/build.sh` | Probe D bertanda tangan lokal | Check dan build terkunci berhasil | 0 | [Sumber](../../../experiments/s01/main.blood) |
| Computer, proses Coba Lagi | Satu handle, fokus retry sebelum Tab, dua penulisan ulang, satu penutupan | 4 permintaan, satu jendela, byte 01 dan exit normal | 0 | [Jejak Coba Lagi](../../../experiments/s01/evidence/rc1-d-retry.log) |
| Computer, proses keluar | Fokus Coba Lagi, batalkan simpan lewat keyboard | 4 permintaan, aktivasi Dock dikonfirmasi operator, Tab dua arah, target absen dan exit 0 | 0 | [Jejak keluar](../../../experiments/s01/evidence/rc1-d-skip.log) |
| Computer, input pada peluncuran langsung | Profil baru untuk tiap keputusan | Dua exit aplikasi 0. Retry menghasilkan 01. Skip tanpa target | 0 | [Retry](../../../experiments/s01/evidence/rc1-d-live-retry.log) dan [Skip](../../../experiments/s01/evidence/rc1-d-live-skip.log) |
| Reopen, ⌘H, ⌘M, tombol merah dan ⌘W | Satu jendela dan pilihan aman | PID dan handle stabil, tombol merah memicu penyimpanan, ⌘W berulang tidak menutup sebelum keputusan | 0 | [Matriks D](../../../experiments/s01/README.md#hasil-rc1-d) |
| `sh experiments/s01/rc1.sh check` | Periksa ulang enam rekaman ⌘Q | Enam jejak diterima. Kontrol negatif retry sebagai skip ditolak | 0 dan 1 sesuai harapan | [Pemeriksa](../../../experiments/s01/rc1.sh) |

**RC1 lulus dalam batas probe S01.** Kriteria V3 pada 0001 dan fokus awal pada 0005 menentukan keputusan. Bukti operator mengonfirmasi klik Dock pada dialog tertunda dan fokus visual langsung di Coba Lagi. Computer memeriksa AX sebelum Tab. Jejak aktivasi mentah melewati `control=none` pada satu sampel sebelum pemulihan. Lihat [batas observasi](../../../experiments/s01/README.md#cara-membaca-pemulihan). Klik kontrol kuning native tercatat sebagai input Computer. Status AXMinimized belum direkam terpisah. Sleep dan wake sistem belum diuji.

Pemeriksa pertama menganggap baris exit harus memiliki waktu. Proses retry telah keluar 0 dan pemeriksa keluar 1. Percobaan tombol kuning berikutnya mendeteksi syarat kontrol Pengaturan yang terlalu sempit. Pemeriksa kini mengecek perubahan fokus jendela dan urutan permintaan secara terpisah dari bukti tombol. Seluruh log asli tetap tersedia. Enam log keputusan ⌘Q lolos pemeriksaan ulang. Pengujian input dan replay dilaporkan terpisah.

Keputusan mengikuti PRD dan skenario RC1. Fokus hanya diminta pada pergantian keadaan atau aktivasi tanpa fokus agar timer tidak membatalkan pilihan. Selama V2 dan V3 parsial, tidak ada penetapan minimum OS, promosi scope, review atau penerimaan profil produk. Proses S01 sudah tertutup. Tombol merah pada host terkadang digantikan menu berbagi jendela. Computer memakai kontrol close button AX pada peluncuran baru tanpa mengubah pengaturan.

## DEV04 · V3 tulis normal

Pemilik perubahan adalah Leader. S01-T2-debug02 dalam sesi anak mode session menelusuri guard eksperimen. S01-T2-debug03 memeriksa pin Runner dan mekanisme pemulihan fokus setelah regresi. Keduanya selesai baca saja dengan rute yang diminta Sol high dan Sol xhigh. Bukti model efektif terpisah belum tersedia.

| Percobaan | Harapan | Hasil | Exit | Bukti |
|---|---|---|---|---|
| Profil valid D | Commit tunggal dan terminasi normal | Byte `01` tetapi proses keluar dini | 4 | [BUG-002](bugs/BUG-002.md) |
| E, tiga profil valid | Satu commit tiap proses tanpa modal | Tiga berkas berisi 01. Jumlah permintaan masing masing 1, 2, 2. Masing masing satu keputusan dan satu penutupan | 0, 0, 0 | [Matriks normal](../../../experiments/s01/README.md#v3-pada-target-tersedia) |
| E, direktori absen | Fokus awal di Coba Lagi | AX berfokus di jendela sampai Tab. Simpan ulang memperbaiki target | 0 proses, fokus gagal | [Regresi E](../../../experiments/s01/evidence/v3-e-before-focus.log) |
| F, `BLOOD_NO_VERDICT_CACHE=1 blood test` | Satu hasil penulisan dan fokus sesudah kontrol tersedia | 5 lulus, 0 cache | 0 | [Regresi Runner](../../../experiments/s01/lifecycle_tests.blood) |
| `sh experiments/s01/rc1.sh check` | 3 jejak normal E dan 6 jejak gagal D | 9 lulus, kontrol D dengan exit 4 ditolak | 0 dan 1 sesuai harapan | [Replay](../../../experiments/s01/rc1.sh) |

Uji D dan E mengisolasi dua perubahan. Selama uji ulang native F belum selesai, status lulus D hanya berlaku pada build D. Bukti tidak dipindahkan ke revisi baru. [Protokol Computer](../../../experiments/s01/README.md#sesi-computer-untuk-peluncuran-baru) mencantumkan identitas target dan urutan tombol.

Guard kontrol D dengan profil valid memiliki target tulis yang dapat dibuat pada saat percobaan walau label peluncuran menyatakan profil kosong. Tiga tes E aktif memeriksa byte target dan dua proses menerima permintaan ulang ketika penulisan ditahan. Setiap pengujian ditujukan pada PID baru. Mode normal tersedia di harness. Untuk pengukuran berikut, ulangi matriks baru per jalur. Uji tidur memerlukan kejadian sistem nyata. Filter log daya selama eksperimen D sampai sesi ini menemukan nol transisi sleep atau wake.

Saat Computer mendeteksi kunci layar, tidak ada pengiriman pintasan dan pemulihan otomatis sistem dijeda. Unit test dan Runner headless dapat dijalankan di CLI. Host tetap perlu dibuka oleh pemilik untuk aksi keyboard native. Belum ada perubahan izin, kebijakan tidur atau sesi lain.

## DEV05 · Pemeriksaan T2 saat desktop terkunci

Checkout utama pada main dengan commit awal DEV04. Mandat Parent adalah menyelesaikan bagian headless tanpa memulai T3. Leader menulis kode uji dan harness inline. S01-T2-dev04 merupakan sesi delegated helper Codex. Tugasnya meninjau pin lokal Runner, Scene, keyboard dan MemFs. Worker berhenti sesudah inspeksi dan mengirim hasil baca saja. Sol medium adalah rute permintaan. Model efektif anak tidak terverifikasi. Perintah eksekusi datang dari Leader. Desain dan T1 diadopsi. Jalur GUI ditahan.

| Syarat | Harapan dan pengamatan | Pemeriksaan | Exit | Bukti |
|---|---|---|---|---|
| T2 logika | Tahan satu kali. Terima hasil simpan normal dan abaikan pilihan basi. Gagal ulang memulihkan pilihan. Skip tidak menulis. MemFs mempertahankan satu byte 01 setelah pulih | Blood test frozen dengan cache putusan mati | 0 | [Tes Blood](../../../experiments/s01/lifecycle_tests.blood) |
| T2 UI | Scene nyata mengarahkan Tab dan Shift+Tab, Enter ke retry, Spasi ke skip, menahan aksi tersembunyi dan menjaga satu slot setelah permintaan ganda | Runner headless dengan batas putaran | 0 | [Hasil gabungan](../../../experiments/s01/evidence/t2-headless.log), 10 kasus dieksekusi dan 10 lulus |
| T2 replay | Normal ×3, retry ×3, skip ×3. Awal simpan sampai pelepasan dan status akhir cocok | `sh experiments/s01/rc1.sh check` | 0 | [Mesin urutan](../../../experiments/s01/trace.awk) |
| T2 negatif | Checker lama menerima keputusan awal, exit kedua dan sampel tanpa handle di 9 dari 9 percobaan. Checker baru menolak kesembilan mutasi dan memeriksa rusaknya aksi di lokasi asli | `sh experiments/s01/trace_tests.sh` | 0 suite. 48 mutasi exit 1 dan satu kontrol riwayat exit 1 | [Reproduksi BUG-003](bugs/BUG-003.md) |
| Build | Periksa, uji beku tanpa cache, build beku dan catat hash. Uji beku standar pulih setelah check | `sh experiments/s01/headless.sh` | 0 | [Log pin dan SHA](../../../experiments/s01/evidence/t2-headless.log) |
| Native | Probe F ditinggalkan seperti ditemukan. PID tetap dan tidak ada permintaan baru. Tidak ada perubahan izin, sleep, Dock, menu, desktop atau sesi pengguna | Pemeriksaan PID dan log host secara pasif | Belum dijalankan untuk UI | [Urutan satu sesi](../../../experiments/s01/native-session.md) |

Perangkat, build host, satu layar, skala dan pin mengikuti [lingkungan S01](../../../experiments/s01/README.md#lingkungan). Launcher F menyimpan log mentah di profil sementara. Cocokkan header dengan runner.log dan susun operator.log sesudah proses keluar. Catat tindakan operator terpisah dari log. Pemeriksaan in memory meminjam format F melalui header dan transformasi salinan arsip. Susunan awal `pid`, `sha256`, `runner caps`, status dan keluar diuji dengan prefix waktu maupun tanpa prefix.

Masih perlu bukti satu build GUI yang sama untuk simpan normal, gagal ulang, kedua keputusan RC1 dan aktivasi. Catatan D serta E tetap riwayat. Kekurangan sleep alami dan observasi lintas perangkat tidak dapat dipenuhi lewat replay. Panduan baru menyiapkan urutan V2 sampai V6 tanpa mengeksekusi T3 dan T4. G00 masih tertahan dan status T2 parsial. Sesi headless ini bukan review atau verifikasi penerimaan.

Perintah test dengan kombinasi flag `--frozen --engine native` sempat ditolak dengan exit 2. Setelah `blood check`, perintah `BLOOD_NO_VERDICT_CACHE=1 blood test --frozen` berhasil. Sepuluh kasus dipilih dan dijalankan, tanpa skip atau cache. Build frozen exit 0. Jalur build dan tes luring tersedia tanpa perubahan otorisasi host. Mode collect-trace menerima dua kontrol observasi yang ditolak pemeriksaan RC1. Keduanya memerlukan keputusan pengamat. Mode collect native tetap memeriksa berkas, keputusan, PID, handle dan exit pada akhir percobaan. Pemeriksaan `inspect` memakai hash dan PID aktual secara pasif.

## DEV06 · Validasi native F pada desktop terbuka

Mandat pengguna untuk Computer mencakup S01. Sesi delegated helper S01-T2-dev05 menemukan adaptor resmi, lalu berhenti. Leader mengirim input khusus probe lewat Computer. Model yang diminta untuk helper adalah Sol medium. Tidak ada pengesahan runtime efektif. T2 saja. Bukti lama terputus disimpan terpisah. Lihat [matriks peluncuran F](../../../experiments/s01/README.md#bukti-native-f) dan [titik lanjut](resume-report.md#dev06--desktop-terbuka).

| Kriteria | Bukti dan hasil | Validasi |
|---|---|---|
| Pemulihan | main bersih sebelum perubahan, scan mempertahankan desain dan T1. Inspect profil lama keluar 2 dan pgrep 1. Headless exit 0, 10 dijalankan dan lulus. | DEV05 diulang pada checkout awal DEV06 |
| RC1 | Coba Lagi berfokus di AX sebelum Tab. Tiga permintaan pada retry, empat pada skip. Permintaan keempat mempertahankan pilihan kedua. Satu handle dan satu pelepasan tiap PID. | Dua launcher ketat exit 0. Simpan 01 atau absen. Bukti pemulihan Dock terpisah |
| V3 | Tombol merah AX, ⌘W dan ⌘Q dari depan, masing masing normal, retry dan skip. Enam observasi fokus awal AX sesuai log pertama. Normal menulis 01. Retry gagal lalu sukses. Skip tidak menghasilkan berkas. | Tiga launcher ketat dan enam collect exit 0. Mode collect ditinjau berdasarkan aksi Computer dan log per keputusan |
| V2 | Reopen saat aktif, sesudah ⌘H dan sesudah ⌘M dengan satu PID, satu handle dan nilai Pengaturan 1 sampai 4 | collect normal exit 0. Tiga pemeriksaan fokus dan input. Perlu Dock dan tidur alami |

Uraian pilihan pemicu ulang, data minimize dan cakupan pengamatan host terdapat di README. V2 dan V3 tetap parsial bila aksi host belum terbukti. Tahan T3 sampai bukti T2 lengkap. Jam aktif belum diukur.

### Keputusan DEV06

Tiga belas proses selesai dengan satu executable. Enam replay ketat dan tujuh collect-trace exit 0. Inspeksi seluruh log mengonfirmasi 13 PID berbeda, satu SHA, satu keputusan dan satu pelepasan per PID. Lima retry mencatat gagal kemudian sukses, empat skip mempertahankan target kosong dan empat normal berhasil. Klik Dock pada dua dialog dilaporkan oleh pemilik perangkat. Detail tambahan [keputusan keempat](../../../experiments/s01/evidence/rc1-f-hold.log) memperlihatkan pilihan kedua dipertahankan. RC1 lulus pada F dalam batas eksperimen. V3 mencakup tiga pemicu dan satu keputusan akhir. Mode collect tetap memerlukan pembandingan dengan tindakan host. Klik merah berulang saat berbagi jendela diganti dengan ⌘W dan dicatat sebagai kombinasi.

[Jejak V2 Dock](../../../experiments/s01/evidence/v2-f-dock-pending.log) berhenti pada hitungan 2 tanpa keputusan keluar. Proses dipertahankan. Sebelum interaksi AX saat pemulihan, CoreGraphics menunjukkan dua permukaan pada layer 0, turun ke nol lalu dua lagi setelah bantuan operator. Nilai perubahan satu dan fokus cocok dengan aksi. Kebijakan pasif mengikuti [V2](../../../experiments/s01/native-session.md#3-s16-t5-v2--jendela-dan-konteks). Sleep 0 dan layar padam 10 menit. Pemilik Mac hanya melihat layar padam. Riwayat daya tersaring belum memuat pasangan Sleep dan Wake. Tidak ada perubahan izin, konfigurasi atau perintah sleep. Tahap DEVELOP T2 belum lulus. T3 sampai T5 ditahan.

Pengukuran host sebelum aktivasi menggunakan visibilitas layer 0 milik PID yang sama. [Ringkasan host](../../../experiments/s01/evidence/v2-f-host.log) memperlihatkan 2 → 0 → 2 permukaan. Jumlah jendela Runner tetap satu. Tidak ada input uji selama tersembunyi. Pengujian negatif input terarah yang tidak membangunkan target masih terbatas. AXMinimized belum tersedia secara pasif. Log daya dari awal PID sampai batas sampel menghasilkan 0 sleep, 0 darkwake dan 0 wake. Waktu padam layar tidak dapat dipakai untuk meluluskan V2.

## DEV07 · Pemeriksaan G00a

Pengguna menyetujui dua gerbang dan model build-first. Gate G00a mengikuti [kriteria baru](../../../docs/specs/0001-technical-feasibility/verify.md#g00a). Bukti berlaku sesuai konteks pengujian. Prosedur menggunakan [Blood README](../../../experiments/s01/README.md) dan [laporan](../../../plan/development-progress.md).

**Verifikasi G00a pada 0e323fa32131e2708f754038138183aaf3fb96bd.** Gelombang 01, repo utama, main. Pengarang perubahan probe T2 adalah Leader Sol, dikonfirmasi oleh riwayat DEV02 sampai DEV06 dan metadata Codex gpt-6.2-sol. Desain dan T1 diadopsi. Kedua milestone Build tercentang di [S01](../../../docs/scope/foundation.md#s01). Sesi anak Codex mode session bekerja baca saja. Leader mengelola verifikasi runtime dengan rekaman aplikasi F dan uji luring. Sumber Blood, lock dan build sama dengan DEV04 menurut git diff. Tidak ada input ke proses yang ditahan.

| Kriteria | Hasil aktual | Perintah atau bukti |
| --- | --- | --- |
| AC-01, AC-10 | V1 adopsi A dan B, satu jendela arm64, delapan paket terkunci. Lihat [lingkungan](../../../experiments/s01/README.md#lingkungan). | [Bundle](../../../experiments/s01/evidence/binaries.txt) dan [jejak luring](../../../experiments/s01/evidence/offline.log) |
| AC-20 | Tiga pemicu. Tiga simpan normal, lima pemulihan dan empat keputusan keluar tanpa berkas. Byte 01 dan target absen sesuai pengamatan launcher. | [Matriks F](../../../experiments/s01/README.md#matriks-v3-pada-f). Enam collect dicocokkan dengan aksi Computer dan hasil native |
| AC-22 dan RC1 | 12 PID berbeda memakai F yang sama. Satu handle per PID sampai keputusan, satu pelepasan dengan nol jendela dan handle 0, exit 0. Sembilan dialog berfokus retry sebelum navigasi. Keputusan kedua tetap saat permintaan keempat. | sh experiments/s01/rc1.sh trace dan collect-trace menurut mode tiap log v3-f dan rc1-f, exit 0. Enam validasi ketat. Dock menurut operator. Pemicu merah diulang lewat ⌘W saat tertutup |
| BUG-001 | Validator menolak C dan E pada baris 23 dan 21 karena fokus pertama. F retry, skip dan hold lulus dengan 3, 4 dan 4 permintaan. Refocus sesudah draw mengatasi kontrol yang belum terdaftar. | [Regresi](bugs/BUG-001.md). Replay Leader mengonfirmasi kontrol negatif exit 1 dan tiga log RC1 F exit 0 |
| Regresi lokal | Blood check dan test frozen tanpa cache 10/10, 9 replay historis, 48 mutasi ditolak, guard lama dan batas collect sah. Build arm64 di direktori sementara berhasil. SHA build ulang berbeda dari arsip executable F. | sh experiments/s01/headless.sh exit 0. Pengujian lokal terpisah dari arsip native F |
| Risiko | Peran Runner sementara, isolasi logika keputusan dan adapter Blood UI. Bila kontrak gagal, tahan integrasi, pulihkan adapter dan pin terakhir beserta bukti tanpa mengubah profil. | [Batas dan mitigasi](../../../experiments/s01/README.md#kontrak-sementara-g00a). S16 T5 memiliki pengulangan native penuh, API dan OS minimum |

Leader memeriksa metadata host melalui read_thread untuk /root/dev07 `01a2d0f3-0ed8-7972-9f05-90a61c269d10` gpt-6.2-sol medium dan /root/debug04 `01a2d0f3-8df7-7010-b67f-f4d80c3ad69a` gpt-6.3-astra high. Model dan upaya sesuai rute. Pendamping DEV07 memeriksa urutan 12 jejak. Debug04 memeriksa bukti baru setelah percobaan kedua berhenti saat desktop terkunci. Percobaan ketiga sebatas diagnosis regresi yang telah diperbaiki di F. Kedua sesi selesai tanpa mengubah sumber. G00b tetap wajib.
