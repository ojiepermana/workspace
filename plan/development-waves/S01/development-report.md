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
