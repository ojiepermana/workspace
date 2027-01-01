# Serah terima S07 · Beranda kosong dan Tambah Aplikasi

G04b lulus untuk implementasi dan bukti [0007](../../../docs/specs/0007-empty-home.md) setelah [G03](../S05/final-report.md) dan [G04a](../S06/final-report.md). Branch main, basis `0a764b928806ca19df1d424684b2cddaf719183d`, revisi teruji `093ef83a8bd1c2a596e6889ee0d196e0ac34a0e0`. Kedua commit teknis memakai tree app `27002f50eef0300669cd06caa666f35e21ba9282`. Perubahan lokal untuk Parent. Tidak ada push, PR atau merge.

## Hasil G04b

| Kriteria | Bukti |
| --- | --- |
| T1 · AC-01, AC-04, AC-18 | Sumber lokal sinkron mengirim revisi 1 lengkap tanpa entri sebelum frame pertama. [Tes Beranda](../../../app/tests/home_tests.blood) menjalankan empat keadaan, jumlah 0 → 1 → 2 → 1 → 0, penghapusan aplikasi aktif dan kegagalan pembaruan. Tidak ada pemilihan otomatis |
| T2 · AC-01, AC-25, AC-26 | Satu jendela per PID, profil terpisah dan startup luring. Pada skala 2× ukuran minimum, AX memperlihatkan judul Workspace, Beranda kosong, status 0 aplikasi dan dua tombol bernama Tambah Aplikasi, lebar 216 dan 44 pt. MiniDock tanpa ikon aplikasi atau separator. [Pengembangan](development-report.md) mencatat regresi dua tema dan tiga ukuran |
| T3 · AC-02, AC-17, AC-26 | [Delapan jejak native](network-traces.md) mencakup konten atau + lalu Esc atau Kembali pada kedua profil. Pesan sama, Kembali mendapat fokus, daftar tetap kosong dan fokus kembali ke pemicu asal. Nol upaya jaringan terukur pada semua rentang. Uji terkendali menolak klik lama dan memulihkan fokus saat asal hilang |

Kontrol tenang PID 27837 mencatat nol panggilan. Kontrol aktif PID 27838 merekam dua belas panggilan termasuk kegagalan resolusi, koneksi serta pengiriman dan satu IPC lokal terpisah. PID R 27864, 27896, 27928 dan 27960. PID U 27992, 29669, 29752 dan 29800. Pada empat perjalanan dengan akses jaringan tersedia, komunikasi AF_UNIX saat keluar terjadi sesudah pemulihan fokus. Empat perjalanan lain memakai sandbox tanpa jaringan. Upaya awal yang kehilangan fokus atau klasifikasi alamat tidak lengkap ditolak, lalu diulang sesuai [protokol RC5](../../../docs/specs/0017-release-validation/verify.md#rc5).

## Riwayat dan pemeriksaan

| Commit lokal main · home | Hasil |
| --- | --- |
| `03c1637ee69e1a714f6ab5b095a876d382ae200d` | feat(s07) · core/home, window dan controls, tes serta daftar input. [BUG-001](bugs/BUG-001.md) membatasi pengecualian AC-10 pada satu kalimat wajib dari executable dan menambah dua kontrol negatif |
| `093ef83a8bd1c2a596e6889ee0d196e0ac34a0e0` | test(s07) · pengulangan RC5, catatan kalibrasi, rekaman per PID dan batas pengamat. Kode produk identik |
| Penutupan | Review, test, laporan, progres, checklist dan matriks bukti. SHA melalui git log -1 --format=%H -- plan/development-waves/S07/final-report.md |

Leader serta S07-dev01 dan debug01 menjalankan verifikasi pada gpt-6.3-astra high. Penulis Blood dan tes adalah Leader. [Reviewer independen](review-report.md) gpt-6.2-sol high menyetujui seluruh rentang. [Tester independen](test-report.md) gpt-6.3-astra medium mengulang build dan pemeriksaan bukti. Model terverifikasi dari metadata host Codex. Semua worker mode session. Graphify memperbarui lima artefak portabel tiap commit dengan AST skrip, pemetaan deklarasi Blood dan ekstraksi semantik.

sh app/check.sh lulus, 63/63 per profil, 127 baris peta, delapan paket, sepuluh relasi dan 14 pustaka. Mutasi fokus pada R dan pesan pada U masing-masing menggagalkan satu tes seperti diharapkan. Tiga belas kontrol penyimpangan ditolak sesuai harapan. sh app/build.sh R, sh app/build.sh U, sh app/smoke.sh "$R" "$U" serta git diff --check keluar 0. Pin, lock dan izin host tetap seperti G00a.

## Batas dan kelanjutan

S08 memasang Pengaturan, navigasi dan menu. S11 menyediakan data dinamis U. S16 memegang G00b termasuk VoiceOver lengkap dan API macOS. Cakupan pengamat v2 mengikuti daftar API di rekaman. S17 mengulang RC5 dengan kandidat akhir dan AC-25 pada Mac bersih. Jika jalur gagal, tahan gerbang, bandingkan tree G04a di salinan terpisah tanpa mengganti profil aktif, pertahankan lock dan ulangi G01b serta seluruh kombinasi RC5 yang terdampak.
