# Serah terima S06 · Token visual dan kontrol dasar

G04a lulus pada kontrak lokal [0006](../../../docs/specs/0006-visual-controls.md), setelah [G02](../S04/final-report.md) dan [G03](../S05/final-report.md). Basis main `2d2a4a3c0460ac410a6bc5fdd4c90379657d7589`. Revisi teknis `16ee4a171763f6ab65ea889d01499f97a52a65a5`, tree app `91952711f5d186adab7fd9e8e5cf28af9bbcc1e2`. Hasil lokal diserahkan kepada Parent. Tanpa push, PR atau merge.

## Bukti kriteria

| Tugas | Hasil pada R dan U | Bukti |
| --- | --- | --- |
| T1 · AC-02, AC-26 | Nama Tambah Aplikasi, peran Button, satu aktivasi Enter. Inisial “É” terlihat di dalam tombol tanpa ikon. Nama aksesibel tetap “Édisi”. Format hitungan dan kamus Indonesia terpisah dari Navigator | [Kontrol](../../../app/core/controls.blood) dan [pengembangan](development-report.md) |
| T2 · AC-08, AC-26 | Fokus keyboard tetap terpisah dari pilihan, garis vertikal 4 pt, bidang kontras, border fokus 2 pt. Tab dua arah, Spasi, hover, klik dekat tepi dan tombol nonaktif. Sasaran 44 × 44 pt, ikon 36 pt | [Matriks Scene](../../../app/tests/controls_tests.blood) dan [review](review-report.md) |
| T3 · AC-26, AC-28 | Delapan kombinasi dua tema, 1× dan 2×, 760 × 480 dan 640 × 400 pt. Gerak Instant pada nilai aktif, nonaktif dan tidak diketahui. Runner Retina2x mempertahankan tujuan dan fokus pada pergantian tema terkendali. Beranda tidak dapat diakses di balik dialog gagal simpan | [Pengujian](test-report.md) dan [adapter](../../../app/core/window.blood) |

Leader menjalankan sh app/check.sh, sh app/build.sh R dan U, sh app/smoke.sh "$R" "$U" dan git diff --check, exit 0. G01b dan regresi G02 serta G03 tetap lulus. Pada revisi akhir masing-masing profil lulus 58/58 tanpa skip, peta 127 baris, delapan paket, sepuluh relasi, 14 pustaka. Sebelas kontrol negatif ditolak. Empat proses native bergantian masing-masing memiliki satu jendela 1100 × 700 pt. U pada HOME sementara dan jaringan ditolak mempertahankan satu jendela setelah dua permintaan keluar saat simulasi gagal simpan. Pengamat tidak memakai input global. Bukti native diambil pada tree app/core `5ec84d9549cc0158c3f5f29d9aa37163788abde9` yang sama di dua commit teknis. SHA-256 executable tidak berubah setelah penambahan tes.

## Revisi dan verifikasi

| Commit lokal main · controls | Hasil |
| --- | --- |
| `8a5cc1096349983b456e1cb874e2f97010125ec0` | feat(s06) · token dan kontrol di core/controls, navigation dan window, tes kontrol serta daftar input. Perbaikan [BUG-001](bugs/BUG-001.md) pada lebar tooltip dan [BUG-002](bugs/BUG-002.md) pada tipe tema. 57/57 |
| `16ee4a171763f6ab65ea889d01499f97a52a65a5` | test(s06) · tes inisial UTF-8 sesuai review01. 58/58. Mengganti huruf dengan X di salinan menghasilkan 57/58 per profil sesuai harapan |
| Penutupan | Review kedua, pengujian, serah terima, status dan matriks bukti. SHA melalui git log -1 --format=%H -- plan/development-waves/S06/final-report.md |

Mode session Codex dengan penulisan produk dan tes oleh Leader gpt-6.3-astra high. S06-dev01, dev02, debug01 dan debug02 menggunakan Astra high untuk verifikasi dan reproduksi. Dua reviewer independen gpt-6.2-sol high memeriksa rentang lengkap. Review02 menyetujui hasil setelah temuan minor review01 ditutup. S06-test01 menguji revisi yang disetujui dengan Astra medium. Model aktual diverifikasi dari host. Tester memeriksa enam mutasi terisolasi. Menghapus garis pilihan, meniadakan lebar fokus dan menyalakan animasi penuh masing-masing menggagalkan tepat satu tes pada R dan U. Graphify menyertakan lima berkas portabel di tiap commit dengan ekstraksi semantik dan pemetaan deklarasi untuk berkas Blood yang tidak dikenali detektor.

## Batas dan pemulihan

S07 menghubungkan rel ke Beranda dan mengukur perjalanan lengkap AC-02 termasuk jaringan. S08 dan S11 memeriksa daftar dinamis, fokus, aset yang tak dikenal dan pemilihan. S10 menyesuaikan frame pada area terbatas. Pin G00a menyediakan pengatur tema tanpa callback tema efektif dan Reduce Motion. Mode awal gelap mengikuti bawaan pin. S16 memegang pengukuran fisik Retina, tema dan gerak sistem, VoiceOver lengkap serta konfirmasi API di G00b. Usulan callback, keterbatasan PNG dan metrik ada di [laporan pengembangan](development-report.md#keputusan-dan-batas). Bila ada regresi, tahan jalur terdampak, bandingkan tree G03 di salinan terpisah, pertahankan lock dan profil aktif lalu ulangi G01b dan G04a. Tidak ada keputusan pengguna yang tertunda.
