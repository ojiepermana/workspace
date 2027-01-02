# G06b · Pemulihan jendela dan keluar aman

S10 lulus lokal pada main. [Spesifikasi 0010](../../../docs/specs/0010-window-restoration.md), [pembangunan dan observasi native](development-report.md), [review independen](review-report.md) dan [pengujian](test-report.md). Dependensi S05 dan S09 selesai. Basis [G06a](../S09/final-report.md) `a17cffef8330095d3d3328b7964811d2f3f6f350`. Tree app teruji `dd3ee6c5a698d53e7c76bf3e604fd2d31054720f`.

| Revisi lokal | Hasil |
| --- | --- |
| `9ae5aeec11c25f92f46757cc4a77bf30a348958f` | T1 hingga T4, geometri layar, timer tunggal, flush dan tes |
| `16542b7a696e5cf28a809c8cc30635fd1ef0c62f` | [BUG-001](bugs/BUG-001.md), frame stabil sebelum fullscreen dan keputusan keluar pada posisi terkonfirmasi |
| `7b00fc0cb778ea2750c03f74ded3e617de34b91d` | [BUG-002](bugs/BUG-002.md), kegagalan metrik di tengah animasi. Revisi uji independen |
| Dokumen penutupan | Rapikan progres, hitungan epic, matriks bukti, laporan dan Graphify. SHA melalui `git log -1 --format=%H -- plan/development-waves/S10/final-report.md` |

## Hasil lokal

- **AC-03.** Proses R 19628 mematikan bilah status dan mengubah origin tanpa resize. PID 20495 membuka Beranda dengan bilah tersembunyi pada (40,55,1100,700). Setelah resize, PID 20643 memulihkan (80,72,850,520) dan status yang sama. Tidak ada panel lama.
- **AC-21.** `sh app/tests/restoration.sh` keluar 0 dengan sebelas proses terisolasi. Seratus gerakan menimbulkan satu commit sesudah 300 ms. Dua skala, layar hilang, minimum efektif, wake, fullscreen dan metrik terputus diuji dengan event terkendali. Frame normal tetap identik di disk setelah keluar. Pada layar native 2×, (−4500,−600,2800,1600) masuk ke area 1710 × 1039 pt.
- **AC-20, AC-22 dan RC1.** Dua kegagalan Replace per cabang di fixture. Reopen dan konfirmasi geometri mendahului keputusan. Pengamatan U pada satu layar memeriksa minimize, Cmd+Q, gagal simpan, handle tetap dan fokus Coba Lagi. Enter menyimpan A dan membersihkan penanda. Tab lalu Spasi mempertahankan target B serta pending A. Keduanya berhasil lagi ketika modal digeser hingga sebagian besar keluar layar. `sh app/tests/preferences.sh` keluar 0 termasuk RC3, arsip, konflik, versi asing dan mode sementara.
- **AC-24.** Dalam pengujian ketiga pemicu, pelepasan sebelum keputusan ditolak. Setelah sukses atau lewati, host berhenti sekali dengan nol sesi dan tanpa mount maupun entri. S15 mengulangi dengan sesi aktif.
- **Verifikasi.** `sh app/check.sh` keluar 0, R dan U masing-masing 85/85, 13 kontrol negatif lulus. `sh app/build.sh R`, `sh app/build.sh U` dan `sh app/smoke.sh "$R" "$U"` keluar 0. Empat proses smoke masing-masing satu jendela. Build native dan tes disk memakai profil uji terpisah. Hash biner dan rekaman tiap proses ada di laporan.

Leader Astra high menulis implementasi dan tes dengan verifikasi sesi S10-dev01, dev02 dan dev03. Dua sesi Debugger mengonfirmasi reproduksi pada arsip revisi terkait. Ketiga sesi Reviewer Sol high memberi Changes requested, Changes requested lalu Approve. Tester Astra medium menjalankan perintah pada arsip Git terpisah. Metadata sesi dikonfirmasi dari host Codex. Commit lokal menyertakan Graphify dan trailer. Parent memeriksa rentang Gelombang 04 sebelum publikasi. Tanpa push, PR atau merge.

## Batas dan pemulihan

S15 mengkalibrasi interval 300 ms dan menguji pelepasan sesi hidup. S16 memiliki pengulangan G00b pada produk terintegrasi. V4 dua layar fisik, fullscreen, drag dan cabut monitor, wake alami, Dock, input tersembunyi, idle penuh, menu dan VoiceOver masih tertahan untuk matriks host. V5 tetap gagal pada pin. Blood UI 0.0.23 menyediakan layar jendela dan penunjuk. Adapter memakai geometri untuk mendeteksi fullscreen dan membaca origin pada loop yang sama dengan batas tidur 300 ms. Usulan perbaikan adapter tercatat di laporan pembangunan. Bila ada regresi, tahan integrasi, jalankan default sementara dan reproduksi pada salinan profil terisolasi. Bandingkan dengan G06a tanpa mengganti berkas pengguna.
