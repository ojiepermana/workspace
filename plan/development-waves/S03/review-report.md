# Review, main, 2027-01-01

**Reviewed by**: Sol high (author on Astra high)

**Scope**: 17 files, main `04f75737348429a451f0706c7ac79f3d3fc3a7cb` vs `32c66483304a17ab7a1fa551509078cdd02e9fd0`, ditambah pemeriksaan konsistensi lima keluaran Graphify

**Verdict**: Changes requested

## Summary

Pemeriksaan lokal membangun dua target, memvalidasi graf terkunci dan memeriksa bundle arm64. Kedua artefak saat ini lulus. Dua celah dalam pemeriksaan dapat meloloskan pencampuran profil saat startup atau penanda yang seharusnya hanya ada pada U.

## Major

### 🟠 Uji profil melewati pemilihan profil saat startup, `app/check.sh:26`

**Problem**: Pengecekan startup hanya mencari potongan teks `profile_for(home, id)`. Uji Blood memanggil `profile_for("/user", BUNDLE_ID)` sendiri. Kontrol di `app/tests/check_controls.sh:44` hanya mengganti rumus dalam fungsi tersebut. Bila bootstrap juga menyiapkan profil R sebelum menyiapkan profil U, ketiga pemeriksaan tetap menerima jalur yang diuji. Pada contoh tambahan panggilan persiapan R di memori, grep startup mengembalikan 0. Saya menguji pencocokan teks saja untuk variasi ini.

**Why it matters**: U dapat menyentuh direktori R saat startup walaupun kedua identitas bundle benar. G01b mensyaratkan deteksi pencampuran profil sebelum UI dibuka.

**Suggested fix**: Pisahkan persiapan startup hingga sebelum pembukaan UI ke fungsi Blood yang dipakai jalur peluncuran dan tes. Jalankan fungsi itu dengan lingkungan dan sistem berkas memori untuk kedua target. Periksa satu direktori yang sesuai dengan ID target dan tambahkan kontrol yang mengubah pemilihan profil di bootstrap sambil mempertahankan rumus jalur.

### 🟠 Inspeksi R melewatkan penanda uji proyek, `app/checks/bundle.sh:69`

**Problem**: Pencocokan data uji menolak `TestProvider`, tetapi menerima `Workspace Uji` dari `app/test/main.blood` dan `profile_tests.blood` serta `ViewProvider` yang diperiksa dalam bukti S02. Saya menjalankan tiga ekspresi pemeriksaan string aktual dengan `grep -Eiq` pada setiap nilai. Ketiganya keluar 1 untuk masing masing penanda itu. Kontrol `TestProvider` cocok dan keluar 0.

**Why it matters**: Jalur masukan dan graf kedua target tetap sah jika data U turut tertanam dalam salah satu sumber bersama. Daftar isi bundle juga tetap sama bila data ikut masuk ke executable atau plist. G01b bisa melaporkan AC-10 lulus saat R membawa penanda khusus U.

**Suggested fix**: Gunakan daftar penanda khusus U yang sudah terbukti di S02, termasuk judul dan sumber tes aktual. Tambahkan kontrol negatif pada salinan R yang memakai penanda proyek, lalu periksa bahwa U tetap diterima. Ikuti kontrak S04 untuk membedakan penyedia simulasi dari nama tipe bersama ketika kontrak itu diterapkan.

## Strengths

* Setiap kontrol negatif memeriksa kode keluar dan diagnosis yang diharapkan. Salinan bundle untuk kontrol metadata ditandatangani kembali.
* Pemeriksa graf mencocokkan hash dengan lock, mewajibkan sisi transitif dan memeriksa kelengkapan peta. Staging kedua target dibandingkan dengan sumber inti yang sama.

## Test coverage

`DEVELOPER_DIR=/Library/Developer/CommandLineTools sh app/check.sh` selesai dengan exit 0 tanpa layar. R dan U masing masing lulus 4 dari 4 tes Blood, peta 125 baris, 8 paket, 10 sisi dan 14 pustaka host. Enam kontrol negatif ditolak pada pemeriksaan yang diharapkan. Kontrol pengamat menghasilkan 0, 2, 7 dan 124. `git diff --check HEAD^ HEAD` keluar 0. Untuk lokasi kedua saya membaca hasil per target di [laporan pengembangan](development-report.md). Bukti jaringan saat proses berjalan mengikuti tahap integrasi.

## Review 02, main, 2027-01-01

**Reviewed by** Sol high (author on Astra high)

**Scope** 26 files, main `32c6648` (G01a) sampai `9a2152c` (koreksi S03), termasuk lima keluaran graf.

**Verdict** Approve

### Summary

[BUG-001](bugs/BUG-001.md) dan [BUG-002](bugs/BUG-002.md) tertutup pada revisi ini. Peluncur dan uji Blood memakai operasi persiapan profil yang sama. Inspeksi R memeriksa penanda uji pada executable, metadata dan simbol. Tester independen dapat melanjutkan validasi G01b pada kedua lokasi.

### Strengths

* Uji startup mengamati isi direktori dukungan dari HOME sintetis sebelum UI dibuka. Untuk setiap target, uji mewajibkan satu entri dengan nama dan jalur sesuai ID serta dua subdirektori yang benar. Kontrol yang menyisipkan persiapan R ke startup U mempertahankan rumus jalur asli dan mengharuskan kegagalan `2 != 1`.
* Kontrol R memakai salinan bundle yang ditandatangani ulang dan mensyaratkan kode 1 disertai diagnosis AC-10 yang sesuai. Kedua target terlebih dahulu harus lulus pemeriksaan paket, graf dan inti yang sama.

### Test coverage

Saya menjalankan `git diff --check HEAD~2 HEAD` dan `sh -n` pada skrip aplikasi. Semua keluar 0. Saya menguji kedua pola khusus R lewat `grep -Eiq` dengan nilai dari kontrol. Empat penanda proyek `Workspace Uji`, `profile_tests.blood`, `profile_tests`, `ViewProvider` serta pembanding `TestProvider` masing-masing cocok dengan satu pola.

Saya menjalankan AWK dengan graf sintetis dari manifest dan lock di memori, dalam urutan asli dan terbalik. Kedua graf sah diterima dengan exit 0. Pada masing-masing urutan, tambahan sisi transitif ke penyedia uji dan penghapusan sisi akar ditolak dengan exit 1 dan diagnosis berbeda.

Hasil build berasal dari [bukti revisi terpadu](development-report.md). Pengembang mencatat `sh app/check.sh` berhasil dari dua lokasi dengan lima uji Blood lulus per target, peta R dan U identik, sebelas kontrol negatif terdeteksi dan empat kontrol proses sesuai harapan. Tester independen perlu mengulang rangkaian pada revisi ini dan menyimpan hasil per target sebelum G01b ditutup.
