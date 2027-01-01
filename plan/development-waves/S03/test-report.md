# Uji independen S03 · checks

**PASS G01b untuk jalur lokal [0003](../../../docs/specs/0003-local-build-checks.md).** S03-test01 menjalankan tugas pengujian terkoordinasi sebagai Tester independen dalam sesi Codex `/root/s03_test01` di bawah Leader `/root`. Rute yang diminta Astra medium. Desain, audit, implementasi dan [review kedua](review-report.md) diterima sebagai masukan.

| Repo | Cabang | Revisi dan subjek | Berkas | Tugas | Publikasi |
| --- | --- | --- | --- | --- | --- |
| workspace | main | `9a2152c0f2f8aa681cfd77e8142542040ee94e64` fix(s03) uji efek startup kedua profil dan tolak penanda target uji pada R | app | checks, BUG-001, BUG-002 | Parent |

Darwin arm64, Blood 0.0.23 (#d1b78d0b, store #ce5d0f30), CLT. Sebelum pengujian, `git status --short` hanya menunjukkan perubahan laporan review. Indeks kosong dari perubahan. `git diff --check HEAD~2 HEAD` dan `git diff --exit-code HEAD -- app` keluar 0. Pohon Git app `44d643dc3bc5303072f50cc875f5a181fc4d0883` sama dengan salinan hasil ekstraksi menurut `diff -qr` sebelum dan sesudah uji.

## Reproduksi

Kedua pemeriksaan berjalan paralel dengan direktori kerja terpisah. Perintah berikut dapat dijalankan berurutan dari akar pada revisi di atas.

```sh
export DEVELOPER_DIR=/Library/Developer/CommandLineTools
d=$(mktemp -d)
mkdir "$d/second copy"
git archive HEAD app > "$d/s.tar"
tar -xf "$d/s.tar" -C "$d/second copy"
sh app/check.sh
(cd "$d/second copy" && sh app/check.sh)
```

| Kriteria | Harapan | Teramati di setiap lokasi | Perintah atau inspeksi | Exit | Bukti | Hasil |
| --- | --- | --- | --- | --- | --- | --- |
| T1 AC-10 | Resep terdokumentasi dan dapat diulang | Pin, lock dan sumber staging cocok. Uji segar memakai BLOOD_NO_VERDICT_CACHE=1 | [Panduan](../../../app/AGENTS.md), sh app/check.sh | 0 | [Build](../../../app/build.sh) | PASS |
| T2 AC-10 | Kedua graf dan bundle sah | Peta dan inti identik. Struktur, pustaka, simbol, metadata, path dan tanda tangan lulus | sh app/check.sh | 0 | [Pemeriksa](../../../app/check.sh) dan tabel target | PASS |
| T2 AC-10 | Graf atau isi terlarang ditolak | 9 penolakan dengan alasan yang diharapkan | tests/check_controls.sh melalui pemeriksa | 1 tiap mutasi | [BUG-002](bugs/BUG-002.md) dan kontrol di bawah | PASS |
| T2 AC-25 | U tidak boleh memakai atau menyiapkan R | 2 penolakan MemFs dengan diagnosis berbeda | tests/check_controls.sh melalui pemeriksa | 1 tiap mutasi | [BUG-001](bugs/BUG-001.md) | PASS |
| T3 AC-10, AC-25 | Hasil dari arsip bersih sama | Seluruh hasil sama setelah mengabaikan lokasi tanda tangan sementara dan angka PID | sh app/check.sh di kedua lokasi, cmp keluaran tersaring | 0, 0, 0 | Tabel target dan kontrol | PASS |

## Hasil per target

| Target dan ID | Checkout | Arsip dengan spasi | SHA256 executable kedua lokasi |
| --- | --- | --- | --- |
| R io.github.ojiepermana.workspace | arm64, 5/5 tes, 125 baris, 8 paket, 10 sisi, 14 pustaka | Sama | `ac80d6c2324d4aab83da1c890cfc1610299d503e3cd0ce6cba1031da06f78b48` |
| U io.github.ojiepermana.workspace.test | arm64, 5/5 tes, 125 baris, 8 paket, 10 sisi, 14 pustaka | Sama | `ce969f4f30b33310df9f194a44190492b2178264f570ce4b6d4efb4cf16e1aa7` |

Pemeriksaan tambahan pada staging baru tanpa store menghasilkan exit 2 saat memanggil `blood map --deps --frozen --limit 10000` langsung. Setelah mengikuti urutan build dengan `blood check` lalu membandingkan lock, kedua pemetaan, validasi graph.awk dan cmp keluar 0. SHA256 peta R dan U `0275c960a3a6d928a2e13a3d35fda8f80c832c6c91328edb6b33b05c9a011818`. SHA256 lock `6d64c775894d3166baa8347ece9fbce0757e01801367459d4b907cd643880a75`.

## Kontrol, batas dan tindak lanjut

- [Kontrol AC-10](../../../app/tests/check_controls.sh) menolak sisi ui menuju penyedia uji karena paket di luar daftar izin dan graf tanpa akar karena sisi wajib hilang. Aset sample.json dan path checkout gagal masing-masing pada isi bundle dan pemeriksaan path.
- BUG-002 tertutup. Salinan R yang ditandatangani ulang untuk setiap nilai TestProvider, Workspace Uji, profile_tests.blood, profile_tests dan ViewProvider memicu diagnosis data atau penyedia uji. U asli lulus.
- BUG-001 tertutup. U dengan jalur R gagal pada perbandingan path. Tambahan persiapan R saat startup U gagal pada jumlah entri `2 != 1`.
- [Simulasi pengamat](../../../app/tests/smoke_controls.sh) menghasilkan utuh 0, penanda hilang 2, proses gagal 7 dan macet 124 setelah 5 detik pada tiap lokasi.

Semua kasus wajib S03 selesai. Tidak ada temuan terbuka. Inspeksi simbol serta uji MemFs tidak mengukur upaya jaringan atau proses Mini App pada aplikasi berjalan. Bukti runtime tetap di tahap integrasi S16 dan S17. Pengujian tanpa layar ini tidak menjalankan probe S01. Leader memegang integrasi laporan dan keputusan gerbang. Jika sumber berubah, ulangi dari revisi yang ditinjau.
