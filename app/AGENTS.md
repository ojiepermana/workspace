# Bundle Workspace

## Bentuk paket

Dua titik masuk memilih identitas ketika dikompilasi. [R](release/main.blood) membuat Workspace dan [U](test/main.blood) membuat WorkspaceTest. Kedua target menyalin [inti](core/) yang sama. UI aplikasi menggunakan Blood Native UI dan satu loop aplikasi.

| Berkas | Tanggung jawab |
| --- | --- |
| [package.blood](package.blood) dan [package.lock](package.lock) | Manifest, pin Blood beserta izin host native |
| [core/bootstrap.blood](core/bootstrap.blood) | Urutan persiapan profil dan pembukaan jendela |
| [core/profile.blood](core/profile.blood) | Jalur dalam Application Support menurut identitas target |
| [core/window.blood](core/window.blood) | Komposisi jendela melalui ui.app dan ui.View |
| [tests](tests/) | Kasus Blood dengan akhiran `_tests.blood` dan kontrol pengamat host |
| [check.sh](check.sh) dan [checks](checks/) | Pemeriksaan dua target, peta dependensi serta bukti bundle dan host |

## Perintah dari akar repo

Untuk bukti lulus lokal pada kedua target, jalankan `sh app/check.sh` dari akar. Skrip mencetak hasil tiap target dan alasan kontrol yang ditolak. Proses ini berjalan tanpa layar. Kode keluar selain 0 menahan G01b. Di bawah ini perintah terpisah untuk memeriksa satu bagian dan menyiapkan bundle uji native.

Siapkan Mac arm64 dengan Command Line Tools dan versi compiler dari [build.sh](build.sh). Pin perlu tersedia di cache paket agar resolusi dapat berlangsung luring. Baris pertama keluaran tiap build memuat direktori temporer yang baru.

```sh
export DEVELOPER_DIR=/Library/Developer/CommandLineTools
sh app/build.sh R --test
sh app/build.sh U --test
sh app/tests/smoke_controls.sh
sh app/build.sh R
sh app/build.sh U
```

Masukkan direktori dua build terakhir ke R dan U. Saat host memiliki sesi grafis terbuka, `sh app/smoke.sh "$R" "$U"` membuka empat proses berurutan di luar checkout. Amati jendela tiap PID dan penanda dalam HOME sementara. Gunakan penanda hanya untuk tahap fondasi.

## Konvensi Blood

* Pakai namespace `workspace`. Tulis tipe dalam PascalCase, fungsi dan variabel dalam snake_case, konstanta dalam SCREAMING_SNAKE_CASE. Batasi deklarasi pembantu dengan `priv`.
* Tempatkan `pub fn main() -> u8` di akar target. Pasang host di sana. Pisahkan `needs` untuk efek sistem dan tampilan dari perhitungan murni. Gunakan satu akar per build dan arah dependensi menuju inti bersama.
* Jalankan `blood check` di staging dulu. Lanjutkan hanya jika lock cocok byte per byte. Jalankan `blood test --frozen` tanpa cache vonis di staging tes. Gunakan `blood build --frozen --release` dari staging terpisah yang hanya berisi input target.
* Gunakan `Option` bila masukan boleh ditolak. Teruskan galat I/O memakai `?` sampai batas operasi yang bisa mengambil keputusan. Jalur startup mengembalikan 1 saat profil gagal disiapkan dan meneruskan status host saat peluncuran. Kode proses 0 menandakan operasi selesai.
* Rekam perintah dan hasil uji aktual termasuk kasus yang gagal ke laporan scope. Tahan tahap jika bukti yang dibutuhkan hilang.

## Meninjau perubahan pin

1. Gunakan [bukti G00a](../experiments/s01/evidence/binaries.txt) untuk host. Simpan dua keluaran `otool -L` dari build terverifikasi. Sisihkan nama executable dan keterangan versi, urutkan jalur dengan `LC_ALL=C sort` lalu cocokkan seluruh hasil dengan [daftar tautan](checks/host-libraries.txt) serta pin paket di [lock](package.lock).
2. Ketika pin berubah, validasi ulang probe yang terdampak dan dokumentasikan alasan untuk tiap paket, sisi graf, callback atau library sistem yang baru. Sesuaikan pin compiler, manifest, revisi dan lock bersama [peta paket](checks/graph.awk). Bandingkan `blood map --deps --frozen --limit 10000` dari direktori source kedua target. Hubungkan hash lock ke nama paket, gabungkan submodul paket yang sama dan pertahankan seluruh sisi lintas paket.
3. Sesuaikan [daftar masukan](checks/inputs.txt) ketika berkas Blood berubah. Periksa asal dependensi transitif, kepemilikan sumber dan identitas O02. Jalankan ulang `sh app/check.sh` dari proyek dan salinan kedua. Pertahankan bukti kontrol negatif beserta temuan per target. Simpan pin tervalidasi sebelumnya sebagai jalur pemulihan.

## Rujukan

[Keputusan fondasi](../docs/specs/0002-project-foundation/index.md) · [Standar pemeriksaan](../docs/specs/0003-local-build-checks.md) · [Pin G00a](../experiments/s01/README.md#kontrak-sementara-g00a)

_Drafted by /audit from the repo, worth a quick human pass. Edit freely: once a line stops matching this draft, later runs treat it as curated and will flag rather than overwrite it._
