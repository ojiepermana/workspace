# Serah terima S08 · Navigasi, menu dan fokus

G05 lulus pada cakupan lokal [0008](../../../docs/specs/0008-navigation-input/index.md). Branch main. Basis [G04b](../S07/final-report.md) `923987ef0c3685f14abedcbe82d1d64febdba6b5`, revisi teruji `e976bc3fd59cf9489928a51f1331bac1548c78c3`, tree app `a61eb6bda2544004682eb7de83c1601f4281591d`. Keputusan instalasi host tetap terbuka di S16.

## Implementasi dan bukti G05

| Kriteria | Pengamatan |
| --- | --- |
| T1 · AC-02, AC-03, AC-17 | Pengaturan dapat dibuka dari roda gigi, Cmd+, dan item pada adapter. Kedua pemicu Tambah Aplikasi dapat beralih ke Pengaturan dan kembali ke pemicu awal. Sakelar mengubah bilah status seketika dan nilainya bertahan selama sesi. [Lima perjalanan Runner](../../../app/tests/commands_tests.blood) dan [regresi native R dan U](development-report.md#regresi-interaktif-setelah-cgsession-terbuka) |
| T2 · AC-05, AC-07, AC-13, AC-17, AC-28 | Tujuh urutan §4.4 memakai [Navigator](../../../app/tests/navigation_tests.blood) dan [sesi terkendali](../../../app/tests/sessions_tests.blood). RC2 menahan klik dan aktivasi keyboard A, menghapus dan mendaftarkan ulang A, lalu menolak keduanya di atas B dan Pengaturan. Identitas baru membuka sesi baru. Pemilihan B membuang asal. Penghapusan asal menyisakan Beranda di balik panel. Ulangi dengan data produk pada S11–S13 |
| T3 · AC-02, AC-19, AC-22, AC-26 | [Adapter Blood UI](../../../app/core/commands.blood) mendeklarasikan Workspace, Edit, Tampilan, Jendela dan Bantuan. Pengujian memeriksa 14 item dan 11 pintasan, termasuk lima aksi Edit pada [ui.TextField](../../../app/tests/edit_tests.blood), status aktif per aksi, bantuan luring, keputusan keluar dan penerusan perintah sistem. V5 terhalang pada pin |
| T4 · AC-17, AC-19, AC-26, AC-28 | Tab dan Shift+Tab mengikuti kontrol terlihat, termasuk rel dan panel. Esc menutup satu panel dan fokus kembali. Modal, pemilik lama, event ganda dan kontrol tersembunyi ditolak. [BUG-001](bugs/BUG-001.md) menambah perlindungan saat hasil Edit dikirim ulang atau target kehilangan fokus |

## Revisi dan pemeriksa

| Commit lokal | Tugas input |
| --- | --- |
| `56b311e9d5c1193ddd92311c13a8d381be9543e0` | feat(s08) · perintah, kontrol, jendela, fokus, daftar input, tes dan laporan pengembangan. 70/70 per profil |
| `e976bc3fd59cf9489928a51f1331bac1548c78c3` | fix(s08) · hasil Edit sekali pakai, tes pengiriman ulang, temuan review01 dan bukti reproduksi. 71/71 per profil |
| Penutupan | Laporan, checklist, matriks dan Graphify. Lihat git log -1 --format=%H -- plan/development-waves/S08/final-report.md |

Leader menulis kode Blood dan uji. S08-dev01 dan S08-dev02 memeriksa staging. S08-debug01 mereproduksi duplikasi di arsip terpisah. Seluruhnya gpt-6.3-astra high. [Review independen](review-report.md) oleh gpt-6.2-sol high dan [pengujian independen](test-report.md) oleh gpt-6.3-astra medium. Model setiap worker mode session terverifikasi dari metadata host. Review dan pengujian tidak mengubah kode. Graphify memperbarui lima artefak portabel per commit dengan ekstraksi semantik dan pemetaan deklarasi Blood.

## Hasil pemeriksaan

sh app/check.sh, sh app/build.sh R, sh app/build.sh U, sh app/smoke.sh "$R" "$U" dan git diff --check keluar 0. Setiap profil lulus 71/71 tanpa skip. Peta 128 baris, delapan paket, sepuluh relasi, 14 pustaka dan 13 kontrol negatif. Regresi S04 untuk fokus di balik panel tetap lulus. Smoke memastikan satu jendela per PID dan isolasi profil. Hash build ulang cocok dengan bukti native PID 73022 dan 73076, enam sampel AX per profil pada 760 × 480 pt skala 2×. Perbandingan hash serta hasil per profil ada di [laporan pengujian](test-report.md#verifikasi-bukti-native).

Review kedua menyetujui revisi setelah perbaikan. Dua kontrol mutasi pada arsip terpisah keluar 1 sesuai harapan. Mutasi BUG-001 meluluskan 69/71 dan mutasi RC2 meluluskan 68/71 per profil. Hasil tidak mengubah sumber aplikasi.

## Batas, pemilik dan pemulihan

- **V5 masih gagal.** Pengamat native R dan U menemukan empat menu bawaan di NSApp.mainMenu. Pin G00a tidak menyediakan pemasangan snapshot kustom. [Usulan Blood UI](development-report.md#regresi-native-lokal-dan-batas-v5) mencakup pemasangan per revisi, pembaruan enabled dan checked, serta satu callback per event. Pemilik S06 dan S08 mendukung [S16 T5](../../../docs/specs/0016-stability-accessibility.md#gerbang-host-g00b) untuk pemasangan kelima menu Indonesia, Edit dan papan klip sistem, pintasan fisik, ukuran serta drag.
- **G00b wajib pada S16.** Ulangi V1 sampai V6 termasuk V2 untuk input saat tersembunyi dan wake, V3 untuk keputusan saat gagal menyimpan, V4 untuk dua layar serta V6 untuk VoiceOver, tema langsung dan Reduce Motion. G00b menahan G09c serta S17. [Delapan jejak RC5](../S07/network-traces.md) tetap terkait S07. Pengulangan pada kandidat rilis tetap di S17.
- **Tindak lanjut produk.** S09 dan S10 menangani penyimpanan dan pemulihan, S11 sampai S13 memakai daftar serta sesi produk. Untuk regresi lokal, tahan integrasi, ulangi kasus pada tree app teruji di salinan terpisah dan bandingkan dengan G04b. Pertahankan pin G00a serta profil pengguna. Ulangi pemeriksaan dan review yang terdampak sebelum menerima perbaikan.

Urutan lokal Gelombang 03 adalah [G03](../S05/final-report.md), [G04a](../S06/final-report.md), [G04b](../S07/final-report.md), lalu G05. Serah terima hanya ke Parent untuk pemeriksaan rentang commit. Tanpa push, PR, merge atau pembukaan Gelombang 04.
