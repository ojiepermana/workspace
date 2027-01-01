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
