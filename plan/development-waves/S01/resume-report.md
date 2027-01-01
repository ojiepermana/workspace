# Pemulihan Gelombang 01 · S01

**Mandat aktual DEV07.** Pengguna menyetujui build-first dan O02. Riwayat hingga DEV06 beserta status terhalang memakai batas lama. [G00a](../../../docs/specs/0001-technical-feasibility/verify.md#g00a) mengambil desain dan T1 yang diadopsi, T2 tentang keputusan simpan F dan batas adapter, verifikasi, review independen dan test. Build arm64, satu jendela dan V1 tetap wajib. S02 menunggu serah terima G00a. Seluruh bukti host V1 hingga V6 pada produk termasuk kegagalan menu pindah ke [S16 T5](../../../docs/specs/0016-stability-accessibility.md#gerbang-host-g00b) sebagai G00b sebelum G09c. Pertahankan PID F yang tertunda tanpa input. O02 menetapkan identitas di PRD dengan pemeriksaan terpisah di S02.

## Arsip sesi dengan mandat sebelumnya

Leader lokal Codex, profil Sol, pada main. Basis lokal dan origin/main saat rekonsiliasi adalah `80845087cc18e22c12393c507ee6e92ea6b75467`. Lima dokumen rencana milik Parent disetujui untuk commit terpisah. Pemeriksaan ID sesi, status dan index cocok. Tidak ada lease terdahulu atau catatan S01 lain saat inisialisasi. State, jurnal dan lock berada di direktori ini dan dikecualikan secara lokal.

| Bukti | Pemeriksaan | Hasil |
|---|---|---|
| [Desain dan T1](../../../docs/scope/foundation.md#s01) | Baris 18 dan 20 tercentang, adopsi lewat workflow_state.py dengan exit 0 | V1 diadopsi berdasarkan [bundle A dan B](../../../experiments/s01/README.md) |
| Lima dokumen koordinasi | Tautan lokal, Graphify, diff index serta pemeriksaan spasi, exit 0 | `e1389eb6822de909b57f71b5887454dc1b5c621e` · docs(plan), lima dokumen dan lima keluaran graph |
| [T2 pada D](development-report.md) | RC1 pada probe lulus, V2 dan V3 masih parsial | DEVELOP menunggu pengujian berikutnya. T3 sampai T5 menunggu |
| [V3 simpan normal](../../../experiments/s01/README.md#v3-pada-target-tersedia) | Ketiga pemicu E exit 0 sesudah BUG-002. D dan E punya kegagalan berbeda | Uji ulang pada F. Bukti simpan normal perlu dipasangkan dengan bukti fokus pada sumber yang sama |
| `85ee21ef5189ae02f26c0b9f279b28068c5ead04` | Fokus awal dan dua keputusan D. [BUG-001](bugs/BUG-001.md) | Diadopsi sebatas bukti probe D |
| `9cb6c5407ba89f77961a201720ab40ea75f84711` | [Simpan normal dan pemulihan fokus](bugs/BUG-002.md). Tiga jalur normal E, lima tes F | Pertahankan regresi headless. AX native F menunggu |

## Sesi T2 tanpa layar

Saat pemulihan, main memiliki empat commit lokal dengan trailer, index dan checkout bersih. Pemilik state sebelumnya dilepas dengan nol sesi aktif. Tidak ada takeover. Scan dan rekonsiliasi mempertahankan desain serta T1. BUG-002 punya bukti normal E. BUG-001 menunggu bukti native sesudah perbaikan lanjutan. Parent melaporkan jejak invalid diterima oleh checker awal. Gunakan kasus itu sebagai regresi tanpa mengubah bukti asli.

Mac tetap terkunci. PID 3401 milik peluncuran F masih hidup, input belum dikirim. Pada sesi ini pembacaan status pasif diizinkan. Pertahankan proses dan pengamat yang sudah ada. T2 tetap menjadi satu satunya task aktif. DEV05 menuntaskan pengujian tanpa layar. Setelah blood check, sepuluh uji frozen lulus tanpa cache. Bukti V2 dan V3 pada sesi native masih diperlukan.

## Titik lanjut T2 sebelum DEV06

Jalankan [headless](../../../experiments/s01/README.md#t2-tanpa-layar) untuk memeriksa sumber lalu lanjutkan [sesi native](../../../experiments/s01/native-session.md). PID pencocokan awal 3401 berasal dari proses F yang sudah ada sebelum DEV05. Verifikasi ulang PID, bundle, log dan hash sebelum tiap input. Jangan mulai profil kedua selagi proses itu aktif. Simpan rekaman T2 pada build yang sama dan scan ulang. V2 masih memerlukan status minimize host, Dock, aksi ketika tersembunyi, serta sleep dan wake alami. Tanpa pengamatan, V2 belum lulus dan T3 sampai T5 menunggu. Kontrol yang perlu diperiksa lagi pada F adalah fokus awal Coba Lagi, pemulihan ketika aktif kembali dan aksi keyboard sesudah Refocus. [DEV05](development-report.md) hanya mencakup pemeriksaan tanpa layar.

## DEV06 · Desktop terbuka

Pemilik Mac membuka sesi untuk T2. Scan pada main setelah DEV05 mempertahankan desain dan T1. Lima commit lokal dengan trailer teridentifikasi. HEAD awal `95480723da8bbf1d42ebdce167d7b5438763b3b0`, index dan worktree bersih, tanpa worker atau pemilik lama. Satu scope S01. BUG-003 memiliki bukti regresi validator. Jalur native F menjadi pemeriksaan berikutnya untuk BUG-001 dan BUG-002.

PID awal F dari DEV05 tidak ditemukan oleh pgrep. Inspect keluar 2. Di profil lama, operator.log memuat dua baris identitas, runner.log memuat kapabilitas dan dua sampel awal. Tidak ada keputusan akhir atau status keluar. Simpan profil sebagai percobaan terputus. Keputusan memulai profil baru mengikuti [preflight](../../../experiments/s01/native-session.md#1-preflight-melalui-terminal). Perintah headless kembali exit 0, 10 dari 10 dijalankan. Hash executable peluncuran baru harus sama dengan F dan identitas S01 diverifikasi kembali sebelum input.

Bukti baru ada di [DEV06](development-report.md#dev06--validasi-native-f-pada-desktop-terbuka). Simpan normal dan pemulihan fokus diuji pada executable identik. Tahan T3, T4 dan T5. Gunakan ulang hanya PID yang lolos inspect dan cek fokus S01 Runner. Amati sleep dan wake dari riwayat daya tersaring ke interval hidup PID. Sleep alami dan klik Dock masih perlu dibuktikan di F. Pertahankan batas izin dan desktop.

## Titik lanjut setelah DEV06 sebelum build-first

Tiga belas PID baru telah menutup Runner dengan exit 0. [Bukti F](../../../experiments/s01/README.md#bukti-native-f) memasangkan fokus, Dock menurut operator dan tiga jalur simpan. Sesi daya menunggu pada PID 14094 saat pengambilan [sampel awal](../../../experiments/s01/evidence/v2-f-dock-pending.log). Profil collect normal memakai Pengaturan 2. Komunikasi GUI hanya setelah perangkat terbuka dan kepemilikan diperiksa. Lakukan scan dan `sh experiments/s01/rc1.sh inspect`. Cek SHA F, PID, handle 4294967297, satu jendela, pending requests 0 dan kontrol settings. Cocokkan log daya dengan umur proses. Bila terdapat Sleep lalu Wake biasa, periksa fokus sebelum Spasi dan nilai 3 sesudahnya. Tutup lewat ⌘W terarah, periksa operator.log, byte 01, terminasi dan collect-trace. Jika proses terputus, simpan batas bukti, periksa log dan gunakan satu profil baru sesudah rekonsiliasi. Tahan T3. Riwayat terminal lama dapat hilang saat sesi berubah.

## Pemulihan G00a

Satu pemilik masuk lewat open pada S01 yang sama setelah checkpoint lokal dilepas. Indeks awal bersih, main memiliki enam commit terlacak. DEV06 menutup tiga belas proses dan menjaga satu PID. Scan setelah revisi dokumen membuka ARCHITECT. Cocokkan kembali desain dan T1 di foundation. T2 adalah satu satunya pekerjaan implementasi yang tersisa. Catatan lama T3 sampai T5 dibawa sebagai kewajiban terbuka S16 tanpa PASS. Tinjau [progres terkini](../../development-progress.md#resume-point), jejak F dan bukti gate sebelum tindakan baru. Tidak perlu menunggu sleep untuk G00a. S02 milik Leader berikutnya.

## DEV08 · Validasi jalur build

Leader lokal tetap memegang S01. Revisi dasar pemeriksaan `0e323fa32131e2708f754038138183aaf3fb96bd` di main memuat commit build-first. Kontrak G00a mengadopsi desain dan V1. Milestone T2 juga tercentang. Hanya bukti yang diperlukan untuk probe F digunakan untuk gerbang lokal. Satu masalah lama fokus di C dan E memiliki bukti gagal yang dapat diputar ulang, perbaikan F serta validasi ulang DEV07. Pertahankan riwayat tiga bug dan dua catatan validator di [review](review-report.md).

Jika terputus, buka kembali scope ini dan cocokkan hash dengan state resmi. [Serah terima](final-report.md) berlaku sesudah scan terakhir, pemeriksaan keluaran Graphify, bukti review dan pengujian serta commit penutupan berhasil. Keputusan host penuh, input tersembunyi, sleep alami, menu dan dua layar berada di S16 T5. Pemilik Gelombang 01 menjaga proses probe lama tetap pasif. Parent memeriksa dan menyerahkan ke sesi S02.
