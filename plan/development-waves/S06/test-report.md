# S06 · Pengujian independen G04a

**Lulus tanpa layar.** R dan U masing masing lulus 58/58. Keenam kontrol negatif gagal tepat pada asersi yang dituju. NO_CHANGES untuk sumber dan tes permanen.

## Target dan lingkungan

S06-test01, gpt-6.3-astra medium terverifikasi oleh Leader. Branch `main`, basis `2d2a4a3c0460ac410a6bc5fdd4c90379657d7589`, HEAD `16ee4a171763f6ab65ea889d01499f97a52a65a5`. Tree app `91952711f5d186adab7fd9e8e5cf28af9bbcc1e2`, tree app/core `5ec84d9549cc0158c3f5f29d9aa37163788abde9`.

macOS 27.3.1 (26C91) arm64, `DEVELOPER_DIR=/Library/Developer/CommandLineTools`, Blood 0.0.23 d1b78d0b, store ce5d0f30. Skill test memakai rentang eksplisit dan tes Blood yang sudah ada sesuai mandat. Inventaris awal hanya menunjukkan perubahan laporan review di luar commit. Dari 14 berkas pada rentang, lima menyangkut aplikasi, yaitu kontrol, navigasi, jendela, daftar masukan dan [tes kontrol](../../../app/tests/controls_tests.blood).

## Hasil

1. `git diff --check 2d2a4a3c0460ac410a6bc5fdd4c90379657d7589..16ee4a171763f6ab65ea889d01499f97a52a65a5` keluar 0.
2. `sh app/check.sh` keluar 0. G01b lulus, termasuk tes beku tanpa cache vonis, build dan pemeriksaan bundle. Tiap profil mencatat 127 baris peta, 8 paket, 10 relasi dan 14 pustaka. Sebelas kontrol penyimpangan ditolak dengan kode 1. Simulasi pengamat menghasilkan 0, 2, 7 dan 124 sesuai skenario.
3. `git diff --exit-code 16ee4a171763f6ab65ea889d01499f97a52a65a5 -- app` keluar 0. `git status --short -- app` kosong.

| Profil | SHA-256 executable |
| --- | --- |
| R | `805aae8cae249e6cae4daffd9b5fe55555b19e3f6b5ad8d1194f1f39e049ec07` |
| U | `a979cc72f5695f5596a05eff36d6edb16eb1e6e1af8828da124a65576505ae2b` |

## Bukti kriteria lokal

* T1 · AC-02 dan AC-26. Tombol Tambah Aplikasi memiliki nama dan peran Button. Enter memicu aksi. Inisial É berada dalam sasaran tanpa node dekorasi tambahan. Nama aksesibel tetap Édisi.
* T2 · AC-08 dan AC-26. Saat fokus di + dan tema berganti, Pengaturan tetap terpilih. Matriks memeriksa garis pilihan 4 pt, gaya fokus 2 pt, Tab dua arah, Spasi, ikon 36 pt dalam sasaran 44 pt, klik pada 43,5 pt, tooltip dan penolakan klik nonaktif.
* T3 · AC-26 dan AC-28. Dua tema × dua skala (1× dan 2×) × dua ukuran (760 × 480 dan 640 × 400) mempertahankan batas konten. Rasio kontras teks utama minimal 4,5 dan fokus minimal 3. Gerak Instant saat preferensi aktif, mati atau belum diketahui. Runner Retina2x mempertahankan tujuan dan fokus Coba Lagi saat tema berganti. Node kesalahan ada dan judul Beranda tersembunyi dari pohon aksesibilitas.

## Kontrol negatif terisolasi

Tiga salinan dari `git archive 16ee4a171763f6ab65ea889d01499f97a52a65a5 app` di /private/tmp menerima satu perubahan per salinan pada core/controls.blood. Di tiap salinan, `sh app/build.sh R --test` dan `sh app/build.sh U --test` lolos blood check lalu keluar 1 dengan 57/58 dan tanpa tes yang dilewati atau ditolak.

| Perubahan | Asersi tunggal yang gagal pada R dan U |
| --- | --- |
| Hapus pemanggilan v.rect untuk bar | controls_tests.blood baris 51, kotak pilihan hilang |
| Ganti RING dari 2 menjadi 0 pt | Baris 110, lebar bingkai 0 alih alih 2 |
| Ganti MotionPref.Instant dengan Full | Baris 106, preferensi gerak tidak lagi instan |

## Batas bukti

[Spesifikasi 0006](../../../docs/specs/0006-visual-controls.md) diterapkan pada komponen yang tersedia. Empat jejak kembali ke pemicu mengikuti S07. Daftar dinamis dan integrasi ikon tak dikenal mengikuti konsumennya. Pengujian ini tidak membuka GUI. [Laporan pengembangan](development-report.md) merekam regresi native Leader pada inti yang sama. Tema sistem langsung, Reduce Motion fisik, keterbacaan Retina dan VoiceOver lengkap menunggu V5 dan V6 di S16 G00b.
