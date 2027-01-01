# Uji independen S07 · 2 Januari 2027 WIB

**Lulus untuk G04b lokal.** S07-test01, gpt-6.3-astra medium sesuai verifikasi host oleh Leader. NO_CHANGES pada sumber. Saya mengulang tes tanpa layar dan memeriksa [rekaman RC5 milik Leader](network-traces.md).

## Sasaran dan lingkungan

Branch `main`, basis `0a764b928806ca19df1d424684b2cddaf719183d`, HEAD `093ef83a8bd1c2a596e6889ee0d196e0ac34a0e0`. Tree `app` pada HEAD dan commit build native `03c1637ee69e1a714f6ab5b095a876d382ae200d` sama, yaitu `27002f50eef0300669cd06caa666f35e21ba9282`. Saat mulai, hanya `review-report.md` S07 yang belum dilacak. Inventaris perubahan aplikasi mencakup `core/{controls,home,window}.blood`, `checks/{bundle.sh,inputs.txt}` dan `tests/{check_controls.sh,home_tests.blood}`.

macOS 27.3.1 (26C91), arm64, CLT 27.3.0.0.1796019205, `DEVELOPER_DIR=/Library/Developer/CommandLineTools`, Blood 0.0.23 d1b78d0b, store ce5d0f30. Runner sesuai `test-preferences.json`.

## Pemeriksaan dari akar repo

| Perintah | Exit | Hasil |
| --- | --- | --- |
| `git diff --check 0a764b928806ca19df1d424684b2cddaf719183d..093ef83a8bd1c2a596e6889ee0d196e0ac34a0e0` | 0 | Rentang bersih |
| `sh app/check.sh` | 0 | R dan U masing masing 63/63 lulus, 0 gagal, dilewati atau ditolak. Peta identik 127 baris, 8 paket, 10 relasi, 14 pustaka. Seluruh 13 kontrol penyimpangan ditolak. Pengamat simulasi memberi 0, 2, 7, 124 sesuai harapan |
| `python3 -` dengan pemeriksa sementara atas `network-traces.md` | 0 | 2 kontrol dan 8 perjalanan sah |
| `git diff --exit-code HEAD -- app` | 0 | Sumber tetap sama setelah pengujian |

Lima tes di [home_tests.blood](../../../app/tests/home_tests.blood) menguji [0007](../../../docs/specs/0007-empty-home.md). AC-01, AC-25 dan AC-26 mencakup frame pertama kosong lokal, rel, status dan ruang konten dalam dua tema pada 1100 × 700, 760 × 480 serta 640 × 400 pt. AC-04 dan AC-18 mencakup Loading, Empty, Ready, Error, jumlah 0 → 1 → 2 → 1 → 0, pelepasan sesi dan ketiadaan pemilihan otomatis. AC-02, AC-17 dan AC-26 mencakup kedua pemicu, Esc dan Kembali, fokus, pemicu yang hilang, input nonaktif, aksi lama serta Coba Lagi di balik panel.

## Kontrol mutasi independen

Dua salinan terpisah dari `app` memakai `tempfile.TemporaryDirectory` di `/private/tmp` dan `WORKSPACE_BUILD_ROOT` sementara. Kedua mutasi lolos `blood check` lalu gagal tepat pada tes perjalanan AC-02, AC-17, AC-26. Masing masing menjalankan 63 tes dengan 62 lulus dan 1 gagal sesuai harapan. Pemeriksa kontrol Python keluar 0.

1. Di salinan R, saya mengganti asal `.HomeAdd` menjadi `.Plus` di `navigate_home`. Perintah `sh build.sh R --test` keluar 1 pada pemeriksaan fokus di baris 97.
2. Di salinan U, saya memendekkan `ADD_DETAIL` menjadi “Pemasangan aplikasi.”. Perintah `sh build.sh U --test` keluar 1 pada pemeriksaan pesan di baris 85.

## Verifikasi rekaman RC5

Saya memeriksa blok teks rekaman terhadap matriks [RC5](../../../docs/specs/0017-release-validation/verify.md#rc5) dengan Python. Kontrol tenang PID 27837 menghasilkan nol upaya. PID 27838 mencatat 12 panggilan berurutan sesudah jeda tenang, meliputi lima resolusi, dua socket IP, dua koneksi dan tiga pengiriman. Kegagalan resolusi, koneksi dan pengiriman terlihat. Satu pengiriman lokal AF_UNIX terpisah dari hitungan.

| Profil | PID konten, Esc lalu Kembali | PID +, Esc lalu Kembali | SHA-256 build ulang identik dengan keempat rekaman |
| --- | --- | --- | --- |
| R | 27864, 27896 | 27928, 27960 | `ad1058434dbbbf6503008b81a9167db30717d2b6fca401d97786ed09a51cb574` |
| U | 27992, 29669 | 29752, 29800 | `5c330f3ffe06733439a5a3572bfbac9d360ba7c8f0c9ff0612f9e62352fdcf4e` |

Semua PID berbeda. Waktu monoton meningkat dari kontrol hingga akhir. Untuk setiap PID, identitas bundle, pemicu, cara kembali, waktu aktivasi dan pemulihan fokus cocok dengan tabel. Enam tahap pengamatan berurutan mencatat nol upaya tanpa baris panggilan jaringan. Empat jejak berlabel online masing masing merekam satu IPC AF_UNIX setelah fokus pulih.

Ketiga sampel AX per PID memuat 0 aplikasi. Panel memuat pesan lengkap sesuai 0007 dengan fokus pada Kembali. Tombol konten hilang saat panel terbuka. Beranda kembali kosong dan hanya pemicu asal yang memegang fokus, lebar 216 pt untuk konten atau 44 pt untuk +.

**Batas.** Saya memeriksa rekaman tersimpan tanpa membuka GUI atau mengulang pengukuran native. Kesimpulan jaringan terbatas pada API yang diamati RC5 v2. Mode koneksi mengikuti label rekaman. Matriks fisik dan VoiceOver berada di S16, pengujian distribusi pada Mac bersih di S17.
