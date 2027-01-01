# Verifikasi pengembangan S06 · Token dan kontrol

Basis main `2d2a4a3c0460ac410a6bc5fdd4c90379657d7589`, tree app `8a13ebf951e32c53a9566245d695199a2819ccaa`. [G03](../S05/final-report.md) dan G02 sudah lulus. Satu tugas controls menyatukan T1, T2 dan T3 dari [0006](../../../docs/specs/0006-visual-controls.md). Leader menerapkan develop dan test di utas utama serta check verify. S06-dev01 memeriksa cache pin dan staging di sesi Codex, S06-debug01 memeriksa geometri di salinan terpisah. Ketiganya gpt-6.3-astra high terverifikasi host. macOS arm64, CLT terpasang, Blood 0.0.23 d1b78d0b dan lock G00a.

## Keputusan dan batas

ui.kit.icon_button menyediakan 26, 32 dan 40 pt. Kebutuhan 44 pt memakai button_box dengan lapisan dekoratif system_symbol 36 pt dan tooltip_with dari kit. Glyph + dan gearshape memakai simbol sistem lokal. Aset yang tidak dikenali harus dipetakan ke None oleh konsumen agar inisial Unicode tampil. Pemilihan memakai bidang dan garis 4 pt. Fokus keyboard memakai border 2 pt di samping cincin native Blood UI. Semua jalur menggunakan Instant, termasuk saat Reduce Motion belum diketahui. Dialog gagal simpan langsung menggunakan token dan kamus bersama. Navigator memperoleh judul panel dari kamus. Integrasi rel ke Beranda mengikuti S07.

WindowSpec.Standard menyisihkan chrome sistem. Ukuran awal 1100 × 700, minimum 760 × 480. Setelah handle terpasang, visible_rect membatasi minimum per sumbu. Pemindahan dan penyesuaian frame awal di layar lebih kecil tetap pekerjaan S10. Spasi 4, 8, 12, 16 dan 24 pt menggantikan padding sementara 28 pt. Status 24 pt, toolbar 48 pt, rel 64 pt. Pengukuran lokal belum memberi alasan mengubah dimensi usulan.

WindowInfo hanya memuat ukuran, skala, fokus. Pin menyediakan pengatur tema, tanpa callback perubahan penampilan sistem atau nilai Reduce Motion yang dapat dipakai. Mode awal gelap mengikuti bawaan pin. WindowMsg.Style menguji perubahan terkontrol melalui satu Runner. Usulan Blood UI untuk S16 berupa nilai awal serta notifikasi tema efektif dan Reduce Motion pada on_change. Gunakan keduanya di adapter, pertahankan gerak instan dan uji ulang kedua tema tanpa kehilangan tujuan atau fokus. Bukti fisik perubahan sistem, Retina, VoiceOver dan keluaran error masih tertahan untuk G00b. Tidak ada perubahan preferensi mesin atau izin aksesibilitas. Kedua PNG referensi belum tersedia. Pertahankan tindak lanjut spesifikasi.

## Uji pengembangan

| Kriteria | Pengamatan lokal | Bukti |
| --- | --- | --- |
| T1 · AC-02 dan AC-26 | Satu node Button bernama Tambah Aplikasi, activation Enter tepat sekali. Judul dan hitungan Indonesia. Inisial Unicode dan hitungan 0, 100 serta tanpa data | [Kontrol](../../../app/core/controls.blood) dan [tes](../../../app/tests/controls_tests.blood) |
| T2 · AC-08 dan AC-26 | Tab, Shift+Tab, Enter, Spasi, hover, tekan, ujung 43,5 pt dan kontrol nonaktif. Aksi gear terpilih dengan garis terpisah ketika fokus di +. Kriteria daftar panjang menyusul pada konsumen | Scene, FakeShell dan OutlineText. [BUG-001](bugs/BUG-001.md) mencatat kegagalan geometri dan pengulangan |
| T3 · AC-26 dan AC-28 | Delapan kombinasi tema awal terang atau gelap, skala 1× atau 2×, ukuran 760 × 480 atau 640 × 400. Luas konten tepat 696 × 408 atau 576 × 328. Rasio kontras teks teruji ≥ 4,5 dan indikator fokus ≥ 3 | Runner Retina2x dua putaran dengan dialog gagal simpan, tema berubah ke terang. Fokus Coba Lagi tetap terlihat, tujuan tetap, error hadir, Beranda tidak terjangkau. Slot lama dan kontribusi mengikuti regresi G02 |

Probe sementara S06-dev01 di luar checkout memperlihatkan stack sebagai root memenuhi viewport. Pembungkus rel memberi 44 × 44. Kompilasi pertama matriks membutuhkan literal 1.0f32 untuk menentukan tipe. Pada iterasi sebelum koreksi graf, R dan U terpisah lulus 57/57. Smoke empat peluncuran menghasilkan satu jendela per PID 54040, 54732, 54956 dan 55060. G01b saat itu gagal karena satu sisi dependensi di luar izin. [BUG-002](bugs/BUG-002.md) menjelaskan koreksi tanpa perubahan pin atau daftar izin.

## Pengulangan akhir

S06-dev01 mengulangi sh app/build.sh R --test dan U --test, membandingkan seluruh sumber staging, manifest, lock, tes dan main tiap profil. Keduanya 57/57 tanpa skip, cmp dan git diff --check keluar 0. Leader mengulang sh app/check.sh, exit 0, R dan U 57/57 serta peta identik 127 baris, delapan paket, sepuluh relasi, 14 pustaka tiap profil. Baris baru milik submodul kit dalam paket UI yang sudah diizinkan. Kesebelas kontrol penyimpangan ditolak. Pengamat simulasi memberi 0, 2, 7 dan 124 sesuai harapan.

sh app/build.sh R, sh app/build.sh U dan sh app/smoke.sh "$R" "$U" keluar 0. PID 62046, 62756, 63017 dan 63097 bergantian, satu jendela 1100 × 700 tiap proses, isolasi profil lulus. U baru di HOME sementara dan sandbox tanpa jaringan dengan WORKSPACE_FAIL_FIRST_FLUSH=1 mempertahankan jendela 34815 milik PID 63153 sesudah dua permintaan terminate terarah. Pengamat CGWindowList dan NSRunningApplication dari [prosedur S05](../S05/final-report.md) keluar 0 lalu membersihkan proses itu. Bukti terbatas pada keberadaan jendela. Uji fokus, penyelesaian keputusan dan keluaran AX dijalankan terpisah melalui Runner terkendali.

## Tindak lanjut review01

Reviewer memberi Approve with nits untuk `8a5cc1096349983b456e1cb874e2f97010125ec0`. Temuan minor pada pemeriksaan inisial diselesaikan sebelum pengujian akhir. Regresi permanen di [tes kontrol](../../../app/tests/controls_tests.blood) menjalankan kontrol aktif tanpa simbol pada dua tema. Rect huruf harus positif dan seluruhnya berada dalam tombol. Periksa byte UTF-8 dari deklarasi teks “É” dan name_bytes untuk “Édisi”, satu node Button, dekorasi tanpa node AX dan satu aktivasi Enter. Dua pemeriksaan kompilasi awal memperjelas propagasi galat UTF-8 dan pemakaian accessor publik. Leader mengulang U dengan 58/58, exit 0. Kode produk identik dengan tree app/core `5ec84d9549cc0158c3f5f29d9aa37163788abde9`. Bukti native empat proses dan simulasi gagal simpan di atas tetap berlaku.

S06-dev02, Astra high terverifikasi, mengulang sh app/build.sh R --test dan U --test, masing-masing 58/58 exit 0. Mutasi tunggal pengganti huruf menjadi “X” pada salinan menghasilkan 57/58, exit 1 per profil. Hanya regresi baru gagal, tepat di asersi teks. Leader mengulang sh app/check.sh, exit 0, 58/58 untuk R dan U, G01b lulus dan kedua SHA-256 executable sama dengan pengulangan sebelumnya. S11 perlu menguji pemetaan kunci aset tidak dikenal menjadi None.
