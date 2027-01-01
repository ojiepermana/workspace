# Pengembangan S07 · Beranda kosong dan Tambah Aplikasi

Basis main `0a764b928806ca19df1d424684b2cddaf719183d`, tree app `91952711f5d186adab7fd9e8e5cf28af9bbcc1e2`. [G03](../S05/final-report.md) dan [G04a](../S06/final-report.md) sudah lulus. Tugas home mengintegrasikan T1 sampai T3 dari [0007](../../../docs/specs/0007-empty-home.md). Leader mengerjakan develop, test dan check verify di utas utama. S07-dev01 memeriksa staging kedua profil dan S07-debug01 mereproduksi [BUG-001](bugs/BUG-001.md) di salinan. Ketiganya gpt-6.3-astra high terverifikasi melalui metadata host.

## Hasil implementasi dan pemeriksaan awal

| Kriteria | Pengamatan | Bukti |
| --- | --- | --- |
| T1 · AC-01, AC-04, AC-18 | Request dan Response lengkap revisi 1 mendahului presentasi awal. Loading, Empty, Ready dan Error memakai satu proyeksi. Jumlah 0 → 1 → 2 dan 2 → 1 → 0, tanpa sesi otomatis. Kegagalan pembaruan mempertahankan daftar dan pemberitahuan saat status tersembunyi | [Sumber dan konten](../../../app/core/home.blood) dan [tes](../../../app/tests/home_tests.blood) |
| T2 · AC-01, AC-25, AC-26 | Toolbar Workspace, status 0 aplikasi, rel 64 pt tanpa entri atau separator. Dua tema pada 1100 × 700, 760 × 480 dan 640 × 400. Pada minimum, konten mengisi 696 × 408 pt. Pengaturan dinonaktifkan sampai S08 | [Kamus](../../../app/core/controls.blood), [Runner](../../../app/core/window.blood) dan pengamatan native awal di bawah |
| T3 · AC-02, AC-17, AC-26 | Dua pemicu dikombinasikan dengan Esc dan Kembali di Runner Retina2x pada kedua profil. Satu pesan, fokus pada Kembali, kontrol Beranda tidak terjangkau, fokus kembali tepat dan daftar identik. Pengulangan +, event lama, hilangnya pemicu dan input nonaktif turut diuji | [Tes perjalanan terkendali](../../../app/tests/home_tests.blood). Bukti jaringan per PID diperlukan terpisah |

S07-dev01 menjalankan sh app/build.sh R --test dan U --test, 63/63 tiap profil tanpa skip atau penolakan. cmp 19 masukan bersama dan main.blood tiap profil dengan staging serta git diff --check keluar 0. Leader mengulang sh app/check.sh, exit 0 termasuk cek beku, peta identik 127 baris, delapan paket, sepuluh relasi, 14 pustaka, 13 kontrol penyimpangan ditolak dan pengamat simulasi 0, 2, 7, 124. Hanya dua kontrol negatif dan filter satu baris wajib pada pemeriksa bundle yang berubah dari G01b. Manifest, lock, profil dan daftar izin tetap utuh.

sh app/build.sh R dan U serta sh app/smoke.sh "$R" "$U" exit 0. Empat PID 7273, 7279, 7294 dan 7315 bergantian membuka satu jendela 1100 × 700, isolasi kedua profil lulus. Smoke menolak jaringan dan pembacaan checkout. SHA-256 executable R `ad1058434dbbbf6503008b81a9167db30717d2b6fca401d97786ed09a51cb574` dan U `5c330f3ffe06733439a5a3572bfbac9d360ba7c8f0c9ff0612f9e62352fdcf4e` identik dengan hasil sh app/check.sh.

## Observasi awal RC5

Mac16,11 arm64, RAM 24 GiB, macOS 27.3.1, CLT 27.3.0.0.1796019205, Blood 0.0.23 d1b78d0b, daya AC. LLDB 2103.0.37.1 berhenti sebelum kontrol tenang dimulai selama 62 detik. S07-dev01 menutup kedua proses kontrol miliknya, exit 143. Tidak ada perubahan izin. Leader memakai pengamat uji temporer khusus proses kontrol dan dua bundle milik proyek, diaktifkan saat peluncuran tanpa mengubah executable. Pengamatan mencatat nama API, PID dan waktu monoton. Pengendali membaca pohon AX milik jendela aplikasi sendiri dan hanya mengirim aksi di proses itu.

Kalibrasi awal mendapat timeout 60 untuk koneksi loopback dan galat 40 untuk sendmsg dengan iovec kosong. Kontrol menambahkan iovec satu byte dan memeriksa kegagalan koneksi lokal baik ditolak maupun timeout. Pengamatan send mengabaikan penerusan internal ke sendto agar tidak menghitung ganda. Kontrol tenang PID 5996 dan kontrol aktif PID 5997 masing-masing exit 0. Tiga resolusi termasuk localhost dan kegagalan, dua socket IP, koneksi gagal dan tiga pengiriman gagal tercatat pada PID yang benar. Tidak ada trafik kontrol dari R atau U.

R di luar checkout, profil baru luring, pada 760 × 480 pt skala 2× menampilkan Workspace, Belum ada aplikasi, penjelasan lengkap, dua tombol Tambah Aplikasi 44 × 44 dan 216 × 44, Pengaturan 44 × 44, serta 0 aplikasi. PID 6012, 6050, 6083 dan 6115 menunjukkan layar terkunci dan jendela tidak aktif pada percobaan awal. Aksi panel tidak diterima, pengamat keluar 72. Hasil ini tidak dihitung sebagai perjalanan RC5. G04b pada titik pemeriksaan ini menunggu delapan rekaman lengkap. Matriks fisik VoiceOver dan lintas host tetap di S16.
