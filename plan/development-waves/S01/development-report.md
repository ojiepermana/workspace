# Pengembangan S01 T2 · Terhalang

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
