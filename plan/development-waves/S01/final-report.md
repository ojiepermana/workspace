# Serah terima S01 · Gelombang 01

**G00a lulus untuk probe arm64.** Pemilik lokal Leader Gelombang 01, sesi Codex Sol, main. Revisi implementasi dan protokol yang ditinjau `0e323fa32131e2708f754038138183aaf3fb96bd`. [V1 dan F](../../../experiments/s01/README.md#kontrak-sementara-g00a) mendukung pemakaian sementara Blood UI Runner. [S02](../../../docs/scope/foundation.md#s02) menunggu pemeriksaan seluruh rentang oleh Parent dan serah terima. Gelombang 01 hanya membuat commit lokal.

| Kriteria | Target G00a | Bukti dan hasil | Keputusan |
| --- | --- | --- | --- |
| AC-01, AC-10 | Bundle arm64, pin, luring dan satu jendela | [V1](../../../experiments/s01/evidence/binaries.txt) dan [adopsi](test-report.md). Dua bundle A dan B, tautan sistem dan satu jendela menurut AX. CLI dan lock cocok | Lulus pada probe |
| AC-20 | Satu tulis normal, gagal lalu pilih perbaikan atau keluar | [Hasil F](../../../experiments/s01/README.md#matriks-v3-pada-f). Sembilan proses dengan tiga pemicu, pisahkan hasil byte 01 dan target absen | Lulus pada F |
| AC-22, RC1 | Permintaan tertunda diproses sekali, satu pelepasan | [Jejak aksi](development-report.md). Tambahan tiga proses dengan pemulihan dari minimize. Fokus pertama di Coba Lagi. Dock menurut operator. Dua pilihan keyboard dan satu pelepasan per PID | Lulus pada F |
| Batas API | Jalur host dapat dibatalkan | Simpan dan keputusan di inti. Isolasi Runner serta pemulihan fokus di adapter. Bekukan lock. Bila kontrak gagal, tahan integrasi terkait dan pulihkan adapter serta pin terakhir yang teruji, lalu jalankan regresi tanpa menyentuh profil | Keputusan sementara |
| Review dan test | Pemeriksaan independen dan eksekusi terpisah | [Review](review-report.md) oleh Astra dan [tes](test-report.md) oleh Sol dalam sesi baru. Pemeriksaan tambahan seluruh sampel memberi hasil sesuai untuk dua keterbatasan validator | Lulus dengan dua catatan minor |

## Riwayat lokal

Repo tunggal di main, basis origin/main saat pembukaan. Leader memegang index. Jalur semua berkas setiap kelompok dapat diperiksa dengan `git show --name-status <SHA>`. Buka kembali tiap bug melalui [riwayat fokus](bugs/BUG-001.md), [simpan normal](bugs/BUG-002.md) dan [validator](bugs/BUG-003.md). Laporan sebelumnya memuat perintah serta hasil setiap perubahan. Commit penutupan mengandung laporan ini. Gunakan `git log -1 --format=%H -- plan/development-waves/S01/final-report.md` untuk identitasnya dari checkout.

| SHA | Perubahan | Pemilik dan bukti |
|---|---|---|
| `e1389eb6822de909b57f71b5887454dc1b5c621e` | docs(plan): susun tujuh gelombang dan protokol koordinasi Codex | Parent dan Leader, lima dokumen |
| `bb6d2f69226ad742da1e019dc7d5bb2faedd9059` | test(s01): ukur pembukaan ulang dan kedua keputusan setelah gagal simpan | T2 C dan rekaman awal |
| `85ee21ef5189ae02f26c0b9f279b28068c5ead04` | fix(s01): pulihkan fokus Coba Lagi saat simpan gagal dan uji keluar berulang | T2 D, BUG-001 |
| `9cb6c5407ba89f77961a201720ab40ea75f84711` | fix(s01): akhiri Runner setelah simpan berhasil dan pulihkan fokus sesudah render | T2 E dan F, BUG-002 |
| `95480723da8bbf1d42ebdce167d7b5438763b3b0` | test(s01): perketat validasi log dan uji keputusan keluar tanpa layar | T2 validator dan tes, BUG-003 |
| `3bd45a7b6f638b88702ce95cdd490abe100c3f15` | test(s01): rekam pemulihan fokus dan siklus jendela native pada build F | T2 rekaman F |
| `0e323fa32131e2708f754038138183aaf3fb96bd` | docs(plan): pisahkan kelayakan build dan validasi native | Keputusan pengguna dan Parent, revisi G00a |

## Batas dan pemilik lanjutan

Pemilik S02 menguji metadata, keunikan O02 dan isolasi profil R serta U di luar checkout. Bukti awal S01 belum menguji sesi atau persistensi produk. Gunakan V1 dan jalur simpan lokal setiap kali adapter berubah.

S16 T5 memegang [G00b](../../../docs/specs/0001-technical-feasibility/verify.md#g00b). V2 parsial, input tanpa aktivasi dan siklus tidur nyata perlu diukur. V4 perlu dua layar, V5 gagal pada susunan menu. Edit pada kontrol teks belum diuji. V6 parsial pada keyboard dan AX. VoiceOver, tema dan Reduce Motion belum diuji langsung. Ulangi seluruh V1 sampai V6 termasuk RC1 pada produk. Tangani usulan host di Blood UI, tetapkan API serta OS minimum sebelum G09c dan S17. Kendala validator minor dan mitigasinya ada di review. Probe lama dibiarkan pasif. G00a sudah memiliki catatan klik Dock dari operator. Tidak perlu tindakan tambahan.

[Progres](../../development-progress.md) dan [matriks](../../requirements-traceability.md) memisahkan bukti probe dari kriteria produk. Waktu aktif tidak diukur. Pesan akhir Leader membawa SHA penutupan kepada Parent untuk pemeriksaan dan publikasi sesuai mandat. Leader berikutnya harus memakai sesi baru sesuai [protokol](../../workflow-prompts.md).

## Identitas pemeriksaan

Leader `01a2cf35-6a5c-7343-9be7-94733b77bac4` mencatat rute host setiap worker di laporan masing masing. Verifikasi [DEV07](development-report.md#dev07--pemeriksaan-g00a) dan pemulihan [DEV08](resume-report.md#dev08--validasi-jalur-build) menjelaskan penempatan, batas adopsi desain serta T1, metode pengujian dan keputusan teknis mandiri. Dua reviewer dan dua tester memiliki sesi masing masing. Semua handoff berupa bukti lokal. Status publikasi berada pada Parent.
