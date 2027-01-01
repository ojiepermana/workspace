# Serah terima S03 · Gelombang 02

**G01b lulus pada R dan U di host arm64 yang diuji.** Basis `32c66483304a17ab7a1fa551509078cdd02e9fd0` memuat [G01a](../S02/final-report.md). Implementasi final `9a2152c0f2f8aa681cfd77e8142542040ee94e64` menutup dua [temuan independen](review-report.md#review-02-main-2027-01-01). [Uji ulang](test-report.md) menjalankan rangkaian yang sama pada dua lokasi. Untuk SHA laporan penutupan, gunakan `git log -1 --format=%H -- plan/development-waves/S03/final-report.md`.

| Tugas | Kriteria | Bukti yang diterima |
| --- | --- | --- |
| T1 | AC-10 · aturan dapat dibaca dan perintah dapat diulang | [Audit aktual](audit-report.md), [konvensi aplikasi](../../../app/AGENTS.md) dan cara memeriksa pin terhadap G00a |
| T2 | AC-10, AC-25 · kegagalan graf, rilis dan profil memblokir paket | [Graf](../../../app/checks/graph.awk), [inspeksi](../../../app/checks/bundle.sh), [kontrol negatif](../../../app/tests/check_controls.sh), [lima tes profil](../../../app/tests/profile_tests.blood) |
| T3 | G01b · lokasi berbeda, acuan identik | [Tester terpisah](test-report.md) dan [bukti Developer](development-report.md). Loop headless di dua lokasi selesai dengan exit 0 |

## Pengujian diagnosis

Worker memeriksa 8 paket pada pin S01 serta 10 relasi lintas paket. Peta R dan U lengkap dan sama. Bukti tiap bundle mencakup arm64, identitas, input, 14 tautan sistem. Sebelas kontrol negatif gagal dengan diagnosis yang disyaratkan. Kontrol host memperoleh 0, 2, 7 dan 124 sebagaimana direncanakan.

S03-review01 menolak kasus kehilangan bukti terhadap [akses profil R saat startup U](bugs/BUG-001.md) dan [penanda uji yang masuk R](bugs/BUG-002.md). Leader membuka ulang tahap Develop. Debugger berhenti sebelum perbaikan pada setiap kasus. Uji terintegrasi memanggil bootstrap profil yang sama dengan host. Setelah perubahan bootstrap, Leader menjalankan `sh app/smoke.sh "$R" "$U"` dari salinan source di lokasi berbeda. Empat proses yang dimulai pengamat masing masing membuka satu jendela 960 × 640 dan keluar 0. SHA produk sama dengan hasil dua pemeriksaan tahap perbaikan. Seluruh pemeriksaan lainnya berjalan tanpa layar.

## Revisi dan kepemilikan

| SHA | Kelompok | Pemilik |
| --- | --- | --- |
| `04f75737348429a451f0706c7ac79f3d3fc3a7cb` | feat(s03), grafik, bukti host, audit dan kontrol awal | S03-dev01 menulis tooling serta tes, Leader menulis laporan dan panduan |
| `9a2152c0f2f8aa681cfd77e8142542040ee94e64` | fix(s03), satu revisi terintegrasi melindungi pemeriksa startup, bundle dan kontrol | S03-dev03 Astra high memegang penulisan produk, Leader memverifikasi dan menutup kedua temuan |
| Penutupan | Bukti review kedua dan penguji, scope dan keluaran Graphify | Leader memegang satu index pada main |

Codex mencatat mode session untuk setiap worker teknis. Leader Sol memegang instruksi utama audit dan verifikasi. Tugas implementasi dan pengujian menggunakan koordinasi terpisah dengan pembantu terdelegasi. S03-dev01 Astra high mengimplementasikan perangkat lokal. S03-dev02 Astra high memvalidasi input dan host setelah pembaruan konteks. S03-review01 dan S03-review02 berasal dari dua sesi Sol high baru. S03-debug01 serta S03-debug02 Astra high memeriksa reproduksi secara baca saja. S03-test01 Astra medium memeriksa revisi yang disetujui. Host memberikan identitas model dan effort melalui metadata utas Codex. Semua bukti berada pada scope S03 dan kode kejadian disimpan lokal. Seluruh keputusan implementasi teknis berada pada satu keluarga Astra.

## Lanjut

S04 dapat menambahkan berkas domain ke [daftar masukan](../../../app/checks/inputs.txt) dan tes Blood tanpa host grafis. Pertahankan setiap kontrol negatif. Tinjau ulang penanda nama uji sebelum menggunakan nama yang sama di kontrak bersama seperti di [catatan BUG-002](bugs/BUG-002.md). Sisa AC-10 dan AC-25 mencakup pengukuran runtime dan produk lengkap. Pemilik tahap kemudian mengikuti [matriks](../../requirements-traceability.md). G00b tetap mengikuti S16.

Jika CLT atau pin berubah, ikuti [pemulihan](../../../app/AGENTS.md#meninjau-perubahan-pin) dan uji kedua lokasi. Jika satu kontrol menerima data terlarang, tahan G01b, pulihkan resep dan pin terakhir yang lulus lalu buka temuan terpisah. Batas bukti jaringan dan perangkat dijelaskan dalam laporan pengembangan. Repository tetap lokal pada main. Parent memegang publikasi dan koordinasi gelombang berikutnya.
