# Pengujian independen S08

**G05 lokal lulus** pada 2 Januari 2027. S08-test01, gpt-6.3-astra medium menurut verifikasi host oleh Leader. Tidak ada temuan baru. Pemasangan menu native V5 tetap tertahan di S16 G00b.

## Target dan metode

Branch `main`. Basis G04b `923987ef0c3685f14abedcbe82d1d64febdba6b5`, tree app `27002f50eef0300669cd06caa666f35e21ba9282`. HEAD `e976bc3fd59cf9489928a51f1331bac1548c78c3`, tree app `a61eb6bda2544004682eb7de83c1601f4281591d`.

Inventaris awal `git status --short --branch` hanya mencatat tambahan [review02](review-report.md). Rentang dua commit memuat 17 berkas, termasuk empat sumber inti, empat berkas tes dan daftar input. Adaptasi skill test memakai rentang eksplisit, preferensi `blood test` dan suite yang sudah ada. Mandat membatasi penulisan di repo pada laporan ini. Tidak ada tes permanen baru. Kontrol mutasi memakai dua salinan sementara terpisah. Seluruh eksekusi tester berjalan tanpa layar.

Lingkungan macOS 27.3.1 (26C91) arm64, `DEVELOPER_DIR=/Library/Developer/CommandLineTools`, Blood 0.0.23 d1b78d0b, store ce5d0f30. Tahap tes menjalankan `blood check`, membandingkan lock lalu menjalankan `BLOOD_NO_VERDICT_CACHE=1 blood test --frozen`.

## Hasil eksekusi

| Perintah dari akar repo | Exit | Hasil |
| --- | --- | --- |
| `git diff --check 923987ef0c3685f14abedcbe82d1d64febdba6b5..e976bc3fd59cf9489928a51f1331bac1548c78c3` | 0 | Seluruh rentang bersih |
| `sh app/check.sh` | 0 | R 71/71 dan U 71/71, tanpa skip atau penolakan tes. G01b lulus. Peta identik 128 baris, 8 paket, 10 relasi, 14 pustaka. Seluruh 13 kontrol negatif ditolak. Simulasi pengamat utuh, hilang, gagal dan menggantung menghasilkan exit 0, 2, 7 dan 124 sesuai harapan |
| `sh app/build.sh R` dan `sh app/build.sh U` | 0 tiap profil | Bundle arm64 lulus pemeriksaan identitas dan tanda tangan. SHA-256 executable cocok dengan pemeriksaan lokal dan catatan native |
| `git diff --exit-code HEAD -- app` dan `git ls-files --others --exclude-standard app` | 0 | Tidak ada keluaran. Sumber tetap sama |

## Bukti per kriteria [0008](../../../docs/specs/0008-navigation-input/index.md)

| Tahap | Bukti lokal pada kedua profil |
| --- | --- |
| T1 · AC-02, AC-03, AC-17 | [Runner](../../../app/tests/commands_tests.blood) menguji lima perjalanan ke Pengaturan. Roda gigi, menu dan Cmd+, menuju satu panel. Penggantian dari dua pemicu Tambah Aplikasi mempertahankan asal. Esc sekali memulihkan fokus. Spasi menyembunyikan bilah status dan Tampilan mengembalikannya |
| T2 · AC-05, AC-07, AC-13, AC-17, AC-28 | [Navigator](../../../app/tests/navigation_tests.blood) dan [sesi](../../../app/tests/sessions_tests.blood) menguji pergantian, pilihan ulang, penghapusan asal dan pemulihan. RC2 membandingkan seluruh shell setelah klik atau tombol lama A tiba di B atau Pengaturan. Aktivasi baru membuka sesi baru satu kali |
| T3 · AC-02, AC-19, AC-22, AC-26 | [Perintah](../../../app/tests/commands_tests.blood) memeriksa lima kelompok, 14 aksi, enam pintasan shell, status aktif dan centang, Bantuan lokal serta penolakan ID asing. [Edit](../../../app/tests/edit_tests.blood) menjalankan lima perintah melalui menu dan pintasan pada TextField dengan papan klip lokal. Fokus berganti membatalkan Tempel. [Siklus jendela](../../../app/tests/lifecycle_tests.blood) menguji tutup dan keluar satu kali |
| T4 · AC-17, AC-19, AC-26, AC-28 | Tab dan Shift+Tab memutar fokus pada kontrol terlihat. Fokus Navigator dan scene sesuai. Node tersembunyi hilang, status pilihan dan peran terbaca. Modal memblokir input di belakangnya. Perintah usang dan pengiriman ulang ditolak |

## Kontrol mutasi mandiri

Dua arsip `git archive e976bc3f app` diekstrak terpisah di `/private/tmp`. Pada tiap salinan, `sh app/build.sh R --test` dan `sh app/build.sh U --test` lolos kompilasi lalu keluar 1 sesuai harapan. Seluruh 71 tes dieksekusi pada setiap putaran.

1. [BUG-001](bugs/BUG-001.md). Di `edit_input`, baca target langsung tanpa menggantinya dengan Rejected. Setiap profil meluluskan 69/71. Di `edit_tests.blood:81` penghitung mencapai 7 saat harapannya 6. Baris 116 juga menangkap pengiriman ulang setelah fokus pulih.
2. RC2. Hapus pemeriksaan `shell.registered(binding)` pada Select dengan tetap memeriksa visibilitas. Setiap profil meluluskan 68/71. Klik usang terdeteksi di `commands_tests.blood:117`, `sessions_tests.blood:48` dan `replay_tests.blood:114`.

## Verifikasi bukti native

Saya membaca `R-ok.log`, `U-ok.log` dan kondisi pengamat `trip.inc` dari direktori sementara `/private/tmp/workspace-s08.PDZkYrbp`. [Laporan pengembangan](development-report.md) mencatat exit 0 untuk kedua peluncuran. Saya memeriksa log secara terpisah tanpa meluncurkan GUI.

| Profil dan identitas | PID dan jendela | SHA-256 executable hasil build ulang |
| --- | --- | --- |
| R · io.github.ojiepermana.workspace | 73022 · 35564 | `22a1a963bccde9d48edc6a2b5a5efc15daf94737af8f8536a23b8d3d2aa54abd` |
| U · io.github.ojiepermana.workspace.test | 73076 · 35573 | `a2efc9f502578b1111c35e093f6f2bc431f23aea3697a7b55f941abbe15ab17d` |

Pemeriksaan otomatis kedua log keluar 0. Enam sampel AX tiap profil pada 760 × 480 pt skala 2×. Semua pembacaan active, key dan main bernilai 1. Langkah 2, 3 dan 5 memusatkan fokus pada AXCheckBox 336 × 44. Teks 0 aplikasi hanya muncul pada langkah 1 dan 2. Esc pada R dan Kembali pada U memulihkan fokus roda gigi pada langkah 4. Cmd+, membuka panel lagi dengan bilah tetap tersembunyi, lalu Esc memulihkan fokus pada langkah 6. Semua catatan upaya jaringan bernilai nol. Delapan jejak RC5 tetap terkait [revisi S07](../S07/network-traces.md).

**Tertahan untuk S16 G00b.** Kedua log hanya menunjukkan empat menu bawaan. Pemilik S16 perlu menguji pemasangan lima menu setelah koreksi Blood UI, callback tunggal, papan klip sistem, fokus fisik dan keluaran VoiceOver pada host terintegrasi. Bukti lokal terbatas pada adapter, fixture dan pengamatan AX tersebut. Pemulihan lintas peluncuran mengikuti S09 dan S10. Sesi produk serta kontribusi tampilan mengikuti S12 dan S13.
