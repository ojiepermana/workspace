# S10 · Uji mandiri pemulihan jendela

**Lulus lokal untuk G06b.** Pada 2 Januari 2027 sesi S10-test01 menguji arsip Git direktori `app` dari `main` pada `7b00fc0cb778ea2750c03f74ded3e617de34b91d`. Pohon Git `app` bernilai `dd3ee6c5a698d53e7c76bf3e604fd2d31054720f`. Ketiga perintah berjalan di luar checkout dengan direktori kerja sementara terpisah pada Darwin arm64 dan Blood 0.0.23 (`d1b78d0b`, store `ce5d0f30`). Uji proses memakai HOME sementara.

| Perintah | Kode keluar | Hasil |
| --- | --- | --- |
| `sh app/check.sh` | 0 | R dan U masing masing 85/85, map 128, 8 paket, 10 sisi, 14 pustaka. Ketiga belas kontrol negatif ditolak dengan kode 1. Kontrol pengamat intact, missing, failed dan hung menghasilkan 0, 2, 7 dan 124 sesuai harapan. |
| `sh app/tests/restoration.sh` | 0 | Sebelas proses lulus. Urutannya burst, move, resize, fullscreen, interrupted, detach, check, temporary, skip, retry dan foreign. |
| `sh app/tests/preferences.sh` | 0 | RC3, konflik penulis, dua kegagalan SyncDir dengan restart, arsip, versi asing, mode sementara dan isolasi profil lulus. Hasil arsip `idle=0 retry=1 mismatch=protected`. |

SHA-256 cadangan RC3 saat penulis bergantian adalah `80ea47dbe42ab4358d1d76c8237f33e961fd0d73bd8bbfd127135a11422c4004`. Kasus double, sync dan remove menghasilkan cadangan yang sama dengan SHA-256 `04509bdd8084d9b7806389f102caa702bfdb52ef5d6d0ad7e16eed2367b55612`.

## Pemeriksaan terhadap [0010](../../../docs/specs/0010-window-restoration.md)

* **AC-03 dan AC-21.** Seratus gerakan menghasilkan satu simpan pada 300 ms setelah sampel terakhir. Proses berikut membaca posisi (−1200,40) pada ukuran 850 × 520 dengan bilah tersembunyi. Ukuran baru 960 × 640 bertahan saat fullscreen. Setelah Sleep, kehilangan metrik dan Wake, proses check membaca (160,100,960,640). Uji [Blood](../../../app/tests/restoration_tests.blood) juga memeriksa urutan monitor, skala 1× dan 2×, inset, area 620 × 360 dan metrik tidak sah.
* **[BUG-001](bugs/BUG-001.md).** Sampel animasi tunggal sesudah dua sampel stabil dibuang. Perpindahan terkonfirmasi dari x 40 ke 80 bertahan melewati transisi. Modal di luar layar atau beririsan 1 pt menunggu konfirmasi posisi aman pada handle 44. Kedua keputusan menjaga frame yang dibekukan.
* **[BUG-002](bugs/BUG-002.md).** Dua kehilangan metrik berturut turut sebelum fullscreen menjaga posisi terkonfirmasi atau posisi semula bila belum ada pasangan stabil. Pada [uji proses](../../../app/tests/restoration.sh), pemeriksaan `cmp` setelah fullscreen dan interrupted membuktikan berkas normal tetap identik.
* **AC-20, AC-22 dan AC-24.** Tiga pemicu keluar, permintaan ganda, minimize, Reopen dan dua kegagalan simpan per cabang menahan pelepasan sampai keputusan. Pada handle 77 posisi modal dikonfirmasi di (215,160). Lewati menyisakan pending tanpa target. Coba Lagi menghapus pending dan menyimpan (−1200,40,850,520) dengan bilah aktif. Versi 99 dan mode sementara tidak mengubah target. ContentHost kosong berhenti sekali, handle menjadi nol dan mount kosong. Pengulangan release tidak menghasilkan pekerjaan.

## Pencocokan rekaman native

Saya membandingkan SHA-256 hasil build mandiri dengan baris hash pada delapan log pengamat dari [verifikasi kedua](development-report.md#verifikasi-ulang-setelah-review-kedua). Semuanya cocok. Log mencatat mode offline dan nol upaya jaringan. Saya membaca rekaman yang tersedia tanpa membuka aplikasi native.

| Biner | SHA-256 | PID pengamat |
| --- | --- | --- |
| Workspace | `164078c8130bee20c56218e9a7c9200a11204a4f7f7191d0f799954b53d9a460` | 19628, 20495, 20643, 21650 |
| WorkspaceTest | `a663bceaea80cdd63996df03eea8133796cf99fd0a849b990648399f2ee132e2` | 20662, 20699, 21746, 21818 |

R berpindah tanpa resize ke (40,55,1100,700). Dua pembukaan berikut menunjukkan Beranda dengan bilah mati pada frame tersebut lalu (80,72,850,520). Kasus oversize pas dengan area (0,0,1710,1039). U kembali dari minimize dengan fokus Coba Lagi pada handle 42176 dan 42186. Kasus lewati memindahkan fokus ke pilihan kedua. Pada handle 42205 dan 42215, modal yang bergeser ke x −1060 dan −1099 kembali ke (0,80,1100,700) dengan fokus awal yang sama. Log memperlihatkan posisi dan fokus. Bukti tombol dan isi berkas native mengikuti laporan pembangunan.

## Batas bukti

S15 masih perlu mengukur jumlah pelepasan, fokus dan langganan dengan sesi aktif. S16 G00b memerlukan dua monitor fisik, drag, fullscreen, pelepasan layar, sleep dan wake alami, Dock, menu terintegrasi serta VoiceOver. Uji lokal memakai event terkendali untuk kondisi tersebut dan satu layar fisik pada rekaman. V5 tetap gagal pada pin ini.
