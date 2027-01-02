# Pengembangan S08 · Navigasi, menu dan fokus

Branch main, basis [G04b](../S07/final-report.md) `923987ef0c3685f14abedcbe82d1d64febdba6b5`, tree app `27002f50eef0300669cd06caa666f35e21ba9282`. Tugas input, T1 sampai T4 [0008](../../../docs/specs/0008-navigation-input/index.md). Leader menjalankan develop, test dan check verify. S08-dev01 memeriksa paket dan salinan staging. Keduanya gpt-6.3-astra high, terverifikasi oleh host.

## Implementasi dan verifikasi

| Tahap | Hasil lokal | Bukti |
| --- | --- | --- |
| T1 · AC-02, AC-03, AC-17 | Roda gigi, Cmd+, dan item Pengaturan memakai intent yang sama. Coba dari +, roda gigi dan tombol konten, termasuk penggantian AddApps dari kedua pemicunya. Lima perjalanan Runner memverifikasi fokus pada sakelar, pengulangan idempoten dan satu Esc ke pemicu awal. Spasi menyembunyikan bilah, item Tampilan memulihkannya. Nilai awal aktif, tanpa penulisan preferensi | [Tampilan](../../../app/core/home.blood), [perjalanan](../../../app/tests/commands_tests.blood) dan [dua pemicu](../../../app/tests/home_tests.blood) |
| T2 · AC-05, AC-07, AC-13, AC-17, AC-28 | Tujuh baris §4.4 memakai Navigator S04, sesi terkendali dan shell kosong. Pergantian panel menjaga asal. Memilih B membuang asal, penghapusan melepas A, Beranda mempertahankan sesi A yang terdaftar. Klik dan tombol lama A setelah pendaftaran ulang ditolak di atas B dan Pengaturan. Perbandingan seluruh shell mencakup urutan, fokus, penanda, sesi dan hitungan. Binding baru menghasilkan Open, SessionId baru dan satu aktivasi | [Navigator](../../../app/tests/navigation_tests.blood), [sesi](../../../app/tests/sessions_tests.blood) dan [empat kombinasi RC2](../../../app/tests/commands_tests.blood) |
| T3 · AC-02, AC-19, AC-22, AC-26 | ui.Menu membentuk 5 kelompok, 14 aksi dan 11 pintasan. Adapter mengodekan ulang saat konteks berubah. Uji mendekode label, urutan, status centang dan enabled, membandingkan target dan state menu dengan pintasan, memeriksa Bantuan luring dan menolak ID tak dikenal. Lima aksi Edit dijalankan dua jalur pada ui.TextField nyata dengan ui.FakeShell. Spasi dan ketikan mengedit. Cmd+, menghasilkan satu pesan global di fixture field. Uji memeriksa seleksi, papan klip lokal, nilai, hak baca saja dan kepemilikan | [Perintah](../../../app/core/commands.blood), [kamus](../../../app/core/controls.blood) dan [field](../../../app/tests/edit_tests.blood) |
| T4 · AC-17, AC-19, AC-26, AC-28 | Menu dan keyboard memakai CommandEvent yang ditandai saat dikonsumsi. Target Edit diverifikasi ulang, lalu hanya satu input dikirim ke field. Saat modal, binding shell dan kontrol lama keluar dari pohon. Tab dan Shift+Tab berputar pada kontrol aktif. Pengujian membandingkan fokus scene dan Navigator, nama, pilihan, peran Switch, status centang serta hilangnya node tersembunyi. Sakelar dari panel lama ditolak | [Runner](../../../app/core/window.blood), [prioritas dan fokus](../../../app/tests/commands_tests.blood), [modal](../../../app/tests/lifecycle_tests.blood) dan [regresi fokus S04](../../../app/tests/sessions_tests.blood) |

Saat integrasi, blood check menolak referensi sebelum deklarasi state dan pesan lengkap, peminjaman sinyal fokus melewati closure, mutasi pola pinjaman dan penghitung tanpa tipe. State dan pesan dilengkapi, sinyal dipindahkan ke pemilik, event diambil dari nilai milik pemanggil dan penghitung diberi tipe i32. sh app/build.sh U --test kemudian lulus berturut-turut 63, 67 dan 69 uji. S08-dev01 mengonfirmasi 69/69 pada R dan U, 23 berkas identik per staging dan daftar 24 masukan tepat. Pemeriksaan lengkap pertama dan smoke lulus. Leader menghapus turunan Copy event dan memperkuat perbandingan keenam pintasan shell dengan mengeksekusi kedua jalur. Hasil akhir sh app/build.sh U --test 70/70, exit 0.

## Regresi native lokal dan batas V5

Mac16,11 arm64, macOS 27.3.1, CLT terpasang, Blood 0.0.23 d1b78d0b. sh app/build.sh R dan U lalu sh app/smoke.sh "$R" "$U" exit 0. Pada pengulangan terakhir, PID 66268, 66412, 66658 dan 66974 membuka satu jendela 1100 × 700 bergantian R/U/R/U dan profil terisolasi. SHA-256 executable identik pada kedua putaran.

| Profil | SHA-256 | Pengamatan native luring |
| --- | --- | --- |
| R | `22a1a963bccde9d48edc6a2b5a5efc15daf94737af8f8536a23b8d3d2aa54abd` | PID 59811, jendela 35076. Workspace, Edit, View, Window |
| U | `a2efc9f502578b1111c35e093f6f2bc431f23aea3697a7b55f941abbe15ab17d` | PID 59929, jendela 35077. Workspace Uji, Edit, View, Window |

Pengamat temporer dalam dua proses uji milik proyek membaca judul submenu NSApp.mainMenu dan pohon AX UiMetalView pada 760 × 480 pt, skala 2×. Kedua proses keluar 0. Masing-masing memiliki 15 node, tombol Tambah Aplikasi 44 × 44 dan 216 × 44, Pengaturan 44 × 44, judul Beranda kosong dan status 0 aplikasi. Saat observasi ini CGSession terkunci, active dan key bernilai 0 sehingga pengamat tidak mengirim input. Delapan [jejak RC5](../S07/network-traces.md) tetap milik revisi S07.

Pin G00a hanya menawarkan pembuat menu dan codec. MenuAdapter menyimpan snapshot lokal. build_native_menus di ui/mac/shell_mac.m baris 2249–2298 membuat empat menu tetap. Aksi sistem Hide, Minimize dan Fullscreen menghasilkan target host pada adapter. macOS tetap memilikinya. Shell mengikat Cmd+, serta jalur cadangan Cmd+W yang dikirim Blood UI. Ia tidak menggandakan shortcut Edit, Hide, Quit, Minimize atau Fullscreen. Jendela kosong belum memiliki field sehingga Edit lokal nonaktif. Pengiriman melalui wire, Bantuan dan Tampilan di menu kustom belum bisa dipasang pada host ini.

Usulan Blood UI untuk [S16 G00b](../../../docs/specs/0001-technical-feasibility/verify.md#g00b) adalah pemasangan snapshot bertanda revisi pada ui.app, pembaruan enabled dan checked saat fokus berubah, serta callback ID tunggal yang mengonsumsi event host sebelum fallback keyboard. V5 masih gagal. Ulangi pemasangan kelima kelompok, papan klip sistem, Edit, fokus fisik, VoiceOver dan V1 sampai V6 pada matriks S16. Penyimpanan preferensi dan bingkai milik S09–S10. Daftar dan field sesi produk menunggu S11–S12.

## Hasil akhir pemeriksaan lokal

sh app/check.sh dan git diff --check keluar 0. R dan U masing-masing 70/70 tanpa skip atau penolakan. Peta 128 baris per profil, delapan paket, sepuluh relasi dan 14 pustaka. Seluruh 13 kontrol negatif ditolak. Simulasi pengamat utuh, hilang, gagal dan menggantung mengembalikan 0, 2, 7 dan 124 sesuai harapan. Lock, pin, pemeriksa bundle dan daftar izin tetap. Identitas R io.github.ojiepermana.workspace dan U io.github.ojiepermana.workspace.test.

## Regresi interaktif setelah CGSession terbuka

Tanggal 2 Januari 2027, 00.06.16–00.06.22 UTC. Pengamat sementara dijalankan di dalam bundle uji yang sama hash executable-nya dengan hasil akhir. Peluncuran memakai HOME terpisah dan jaringan ditolak. Setiap langkah memeriksa satu jendela aplikasi dengan active dan key bernilai 1. Perintah AX dan NSEvent hanya ditujukan ke aplikasi pengujian sendiri.

| Profil | PID dan jendela | Urutan aktivasi dan pengembalian | Awal dan akhir monoton dalam ns | Exit |
| --- | --- | --- | --- | --- |
| R | 73022 · 35564 | Roda gigi → sakelar → Esc → Cmd+, → Esc | 535789776001000–535792817632000 | 0 |
| U | 73076 · 35573 | Roda gigi → sakelar → Kembali → Cmd+, → Esc | 535793032588000–535796067843000 | 0 |

Kedua proses mencatat enam sampel AX pada 760 × 480 pt skala 2×. Sakelar Tampilkan bilah status terbaca sebagai AXCheckBox berukuran 336 × 44 pt, fokus pada langkah 2, 3 dan 5. Nilai 1 menjadi 0 dan baris 0 aplikasi hilang. Saat kembali pada langkah 4 dan 6, roda gigi 44 × 44 mendapat fokus. Pengaturan yang dibuka ulang lewat Cmd+, tetap menunjukkan nilai 0. Pengamat mencatat nol panggilan jaringan terukur. Menu host tetap empat pada kedua sampel. Hasil AX ini belum mengukur ucapan VoiceOver.

Sebagai kontrol tambahan, kalibrasi ulang v2 lulus dengan kontrol tenang PID 73159 (0) dan kontrol aktif PID 73160 (12). Peluncur menunda pengulangan tambahan saat input pengguna aktif, exit 76 sebelum peluncuran berikut. R luring PID 73244 dari tombol konten lewat Esc lulus pada rentang 535831530015000–535833297802000 ns, tiga sampel AX dengan fokus kembali ke tombol 216 pt dan nol panggilan terukur. Ini satu sampel tambahan untuk S08. Matriks lengkap G04b tercatat terpisah di S07.

## Perbaikan setelah review01

[BUG-001](bugs/BUG-001.md) menutup temuan minor AC-19 pada dispatch Edit. S08-debug01 mereproduksi dua perubahan untuk satu Tempel melalui dua jalur di arsip revisi pertama. Dengan target sekali pakai, salinan terpisah itu lulus 70/70 pada R dan U. Pada checkout, Leader menguji negatif sebelum mengubah implementasi, 69/71 pada U. S08-dev02 membandingkan input staging dengan checkout lalu mengonfirmasi 71/71 per profil setelah perbaikan. Kedua worker gpt-6.3-astra high di sesi terpisah dengan verifikasi host.

Leader mengulangi sh app/check.sh, sh app/build.sh R dan U, sh app/smoke.sh "$R" "$U" dan git diff --check, semuanya exit 0. Hasil akhir 71/71 per profil, peta 128 baris, 8 paket, 10 relasi, 14 pustaka dan 13 kontrol negatif. Smoke PID 84524, 84682, 85059 dan 85608 lulus dengan satu jendela 1100 × 700 per proses. Kedua hash executable sama dengan tabel regresi native di atas. Field Edit masih dijalankan dalam fixture, sehingga perbaikan tidak mengubah bundle kosong.
