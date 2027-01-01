# Pemulihan Gelombang 01 · S01

Leader lokal Codex, profil Sol, pada main. Basis lokal dan origin/main saat rekonsiliasi adalah `80845087cc18e22c12393c507ee6e92ea6b75467`. Lima dokumen rencana milik Parent disetujui untuk commit terpisah. Pemeriksaan ID sesi, status dan index cocok. Tidak ada lease terdahulu atau catatan S01 lain saat inisialisasi. State, jurnal dan lock berada di direktori ini dan dikecualikan secara lokal.

| Bukti | Pemeriksaan | Hasil |
|---|---|---|
| [Desain dan T1](../../../docs/scope/foundation.md#s01) | Baris 18 dan 20 tercentang, adopsi lewat workflow_state.py dengan exit 0 | V1 diadopsi berdasarkan [bundle A dan B](../../../experiments/s01/README.md) |
| Lima dokumen koordinasi | Tautan lokal, Graphify, diff index serta pemeriksaan spasi, exit 0 | `e1389eb6822de909b57f71b5887454dc1b5c621e` · docs(plan), lima dokumen dan lima keluaran graph |
| [T2 pada D](development-report.md) | RC1 pada probe lulus, V2 dan V3 masih parsial | DEVELOP menunggu pengujian berikutnya. T3 sampai T5 menunggu |
| [V3 simpan normal](../../../experiments/s01/README.md#v3-pada-target-tersedia) | Ketiga pemicu E exit 0 sesudah BUG-002. D dan E punya kegagalan berbeda | Uji ulang pada F. Bukti simpan normal perlu dipasangkan dengan bukti fokus pada sumber yang sama |

## Titik pemulihan

Cocokkan trailer Git dan rekaman S01, jalankan scan. Desain serta T1 tetap diadopsi. Prioritaskan [sesi Computer](../../../experiments/s01/README.md#sesi-computer-untuk-peluncuran-baru). Proses retry F diluncurkan dengan direktori missing absen. Mac terkunci sebelum input Computer pertama. Sebelum input, pastikan PID milik bundle S01 yang sama, satu jendela dan target serumah dengan profil sementara. Bila probe telah berhenti, periksa jejak dahulu. Untuk memeriksa identitas, cocokkan pgrep, jalur executable dari ps, SHA256 dan kontrol terakhir dari runner.log. Bila PID sudah berganti, hentikan pengiriman input dan periksa kepemilikan. Hindari duplikasi proses.

Setelah simpan gagal dan normal terverifikasi pada revisi yang sama, lanjutkan V2 saat Mac bangun secara alami. Bedakan buka bundle, klik Dock dan aksi minimize dari pengukuran fokus. V4 masih memerlukan layar tambahan. G00 menunggu seluruh bukti. Pertahankan seluruh perubahan lokal tanpa publikasi.
