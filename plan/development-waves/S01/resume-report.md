# Pemulihan Gelombang 01 · S01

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

## Titik lanjut T2

Jalankan [headless](../../../experiments/s01/README.md#t2-tanpa-layar) untuk memeriksa sumber lalu lanjutkan [sesi native](../../../experiments/s01/native-session.md). PID pencocokan awal 3401 berasal dari proses F yang sudah ada sebelum DEV05. Verifikasi ulang PID, bundle, log dan hash sebelum tiap input. Jangan mulai profil kedua selagi proses itu aktif. Simpan rekaman T2 pada build yang sama dan scan ulang. V2 masih memerlukan status minimize host, Dock, aksi ketika tersembunyi, serta sleep dan wake alami. Tanpa pengamatan, V2 belum lulus dan T3 sampai T5 menunggu. Kontrol yang perlu diperiksa lagi pada F adalah fokus awal Coba Lagi, pemulihan ketika aktif kembali dan aksi keyboard sesudah Refocus. [DEV05](development-report.md) hanya mencakup pemeriksaan tanpa layar.
