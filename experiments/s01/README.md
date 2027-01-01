# S01 · Bukti kelayakan native

**Build-first.** V1 diadopsi untuk G00a. Gunakan [bukti F](#bukti-native-f) dan [protokol dua gerbang](../../docs/specs/0001-technical-feasibility/verify.md). V5 menu gagal. S16 tetap bertanggung jawab atas matriks native, keputusan API akhir dan minimum macOS di G00b sebelum G09c serta S17.

[Satu perintah tanpa layar](#t2-tanpa-layar) · [Protokol satu sesi native](native-session.md)

## Lingkungan

Mac16,11, M4 Pro arm64, RAM 24 GiB. macOS 27.3.1 (26C91) adalah satu satunya versi yang diuji. Satu layar utama Uncord, 3420 × 2138 px, 1710 × 1069 pt, 60 Hz, skala 2. Area kerja (0, 0, 1710, 1039) pt. Tidak ada layar kedua yang terdeteksi.

Acuan paket macOS 15+ dan CLT 16.3+. CLT terpasang 27.3.0.0.1796019205, SDK 27.3. Kedua Mach O memuat minos 15.0. macOS 15 belum diuji. Blood terpasang dan diuji 0.0.23 (#d1b78d0b, store #ce5d0f30). [Lock](package.lock) mengunci delapan dependensi, termasuk ui dan ui.app 0.1.0 dari tag v0.0.23, commit f3fc22cb0beab5bef698feaf274a7d472deb61af. Build memerlukan cache paket atau akses sumber Git, compiler Blood, CLT dan codesign lokal.

[Identitas, tanda tangan dan seluruh tautan](evidence/binaries.txt) berurutan A (SHA256 3f966cb2…, Runner awal dengan kegagalan simulasi) dan B (53dbe4ef…, versi sebelum percobaan C, dengan uji tulis dan pembanding Window). Keduanya build default lokal. Tidak ada artefak R atau U. Nomor handle dapat dipakai ulang di proses lain.

## Hasil A dan B pada 31 Desember 2026 menurut versi Blood 0.0.23

| Uji | Status | Harapan dan hasil teramati |
|---|---|---|
| V1 | Lulus | Satu jendela arm64 dari direktori terpisah. A melalui open, B melalui executable bundle dengan jaringan dan pembacaan checkout ditolak. AX menampilkan satu standard window S01 Runner dengan dua tombol. [Log luring](evidence/offline.log) mencatat fokus aktif, aksi dan keluar 0 menurut shell. Tautan sistem saja, nol kecocokan path checkout pada strings B. |
| V2 | Terhalang | Harapan satu proses dan fokus pulih. [A](evidence/runner.log) PID 72222, handle 4294967297. Cmd+H mengubah fokus menjadi false. open pada bundle yang sama mengembalikan true, PID dan handle tetap. Aksi 1 dan Pengaturan 2 bertahan. Tab dan Enter menaikkan aksi menjadi 2. Fokus logis lama, input tersembunyi, Dock dan sleep lalu wake belum terbukti. Akses Dock berakhir dengan sesi alat kedaluwarsa. |
| V3 | Terhalang | Ketiga pemicu mencapai pilihan setelah gagal tulis. [PID dan exit](evidence/runs.log) serta rincian di bawah. RC1 belum lengkap karena aktivasi alat dapat memulihkan fokus sebelum Cmd+Q. Klik Dock saat keputusan tertunda dan kedua keputusan setelah klik itu masih perlu pengamatan langsung. |
| V4 | Terhalang | [A](evidence/runner.log) mencatat origin frame (595,554), konten 520 × 300, fullscreen (0,0) 1710 × 1069 lalu kembali tepat ke awal. Resize minimum menghasilkan (595,634) 360 × 220. Drag menghasilkan peringatan Window move completed without beginning tanpa perubahan posisi yang terukur. [B langsung](evidence/poll.log) memindahkan origin ke (180,240) tanpa perintah resize. Belum membuktikan drag, penyimpanan frame normal, perubahan skala, lepas layar, wake atau pemulihan pada peluncuran baru. |
| V5 | Gagal | Harapan lima menu Indonesia. AX A dan B hanya memuat S01, Edit, View, Window. Cmd+, menaikkan Pengaturan sekali dari 1 ke 2. Edit pada kontrol teks belum diuji. Gambar ukur di bawah. |
| V6 | Terhalang | Tab, Enter, Tab, Spasi menghasilkan Aksi 1 dan Pengaturan 1. Shift+Tab kembali ke Uji aksi. Cincin putih terlihat. AX membaca kedua peran button dan text Perubahan belum tersimpan. Kontrol lama hilang saat pesan tampil. Belum ada transkrip VoiceOver, status terpilih atau perubahan pengaturan sistem saat hidup. Kedua loop melaporkan capabilities 32767 tanpa bit 65536. |

## Jejak keluar B

Runner memakai Standard, ClosePolicy.Ask, QuitPolicy.Ask dan satu jalur keputusan. Permintaan pertama menahan simpan selama 12 tick nominal 250 ms. Setelah itu write_atomic ke subdirektori yang tidak ada menghasilkan false. set_visible mengembalikan 1. Tombol Coba Lagi menulis satu byte di akar profil. Ini uji respons pilihan setelah kegagalan terkendali. Belum mengulang penulisan ke target identik. Setiap log berikut memuat satu penanda release=1 setelah keputusan. Penanda ini menunjukkan jalur keluar sebelum defer close, bukan pengukuran pelepasan sesi produk.

| Proses | Tindakan | Hasil |
|---|---|---|
| [Luring](evidence/offline.log) | Tombol merah, Cmd+W saat pilihan tampil, Tab, Enter | Dua permintaan, retry_write=true, berkas satu byte |
| [79259](evidence/cmdw.log) | Cmd+W dua kali, Tab dua kali, Spasi | Dua permintaan, lewati simpan, exit 0 |
| [79273](evidence/cmdq.log) | Tombol minimize, Cmd+Q, Tab dua kali, Enter | Fokus sempat false, satu permintaan, lewati simpan, exit 0 |
| [79310](evidence/rc1.log) | open saat proses aktif, Cmd+Q dua kali, Tab, Enter | Dua permintaan, retry_write=true, exit 0 |

Nama berkas mengikuti urutan peluncuran yang direncanakan. Alat sempat membuka proses lain saat berganti aplikasi. Tabel memakai urutan aktual berdasarkan PID, waktu perubahan log dan hasil pilihan. Percobaan tambahan tanpa log dikeluarkan dari hitungan.

## Batas kontrol dan keputusan API

Sketsa hasil tangkapan A pada 2×, koordinat lokal dalam pt dari kiri atas. Pusat kontrol berwarna diukur sekitar (16,16), (39,16), (62,16). Saat berbagi jendela, tombol berbagi dapat menggantikan ketiganya. Teks mulai sekitar y 30. Pada ukuran minimum, margin bawah tombol terakhir 56 pt.

```text
┌────────────── 360 pt ──────────────┐
│ ● ● ●                              │
│ Aksi 1   Pengaturan 2              │
│  ┌──────── Uji aksi ────────────┐  │  y 64..108
│  └──────────────────────────────┘  │
│  ┌──────── Pengaturan ──────────┐  │  y 120..164
│  └──────────────────────────────┘  │
└────────────────────────────────────┘  y 220
   x 20                        x 340
```

1. Runner.next tetap kandidat. Runner.window_handle memberi akses ke WindowHost.panel_origin dan window_display tanpa mengambil kepemilikan jendela. Gunakan pasangan PID dan handle saat membandingkan. Sampling 250 ms hanya instrumen percobaan. Usulan Blood UI berupa notifikasi move, perubahan layar, fullscreen, wake dan pemulihan fokus yang dapat diamati.
2. Window.open dan Window.poll menguji host yang sama. set_theme Light dan Dark mengembalikan true. Ini belum membuktikan tema mengikuti sistem. Pembanding singkat tidak merender kontrol, menguji idle atau menggantikan Runner. Belum ada alasan mengunci opsi 2.
3. Pada pin ini belum ditemukan pemasangan menu aplikasi melalui WindowHost. Builder ui/menu.blood dan menu bawaan ui/mac/shell_mac.m perlu jalur pemasangan, lokalisasi dan pengiriman Edit ke kontrol aktif. Usulkan juga notifikasi perubahan tampilan dan dukungan CAP_REDUCE_MOTION yang sesuai host. Pertahankan motion Instant pada probe. Ulangi V5 dan V6 setelah dukungan tersedia.

## Reproduksi dari akar repositori

```sh
root="$PWD"
dir=$(sh experiments/s01/build.sh | tail -1)
cd "$dir" || exit 1
bin=S01.app/Contents/MacOS/S01
file "$bin"
otool -L "$bin"
vtool -show-build "$bin"
shasum -a 256 "$bin"
codesign --verify --strict --verbose S01.app
S01_POLL=1 "$bin" 2>poll.log
S01_PROFILE=$(mktemp -d "$dir/profile.XXXXXXXX") sandbox-exec \
  -p "(version 1)(allow default)(deny network*)(deny file-read* (subpath \"$root\"))" \
  "$bin" 2>offline.log
```

Pada A dan B, tiap proses memakai profil kosong baru. Untuk C, ikuti langkah T2 di bawah. Tanpa S01_PROFILE, kegagalan hanya simulasi. Untuk V2, open S01.app saat PID masih hidup. Untuk V3, tiap baris memakai satu peluncuran baru. Untuk V4 sampai V6, ulangi tindakan pada tabel dan protokol dengan operator, layar kedua dan VoiceOver. Simpan log per PID serta hasil sebelum dan sesudah. Aturan lama menahan S02 hingga seluruh matriks lulus. Penerus kini memakai G00a.

## S01 T2 pada 1 Januari 2027

**Status saat C.** V2, V3 dan RC1 terhalang. Percobaan C menguji pembukaan ulang dan dua keputusan setelah gagal tulis. Operator masih perlu menguji keyboard, Dock dan pemulihan dari minimize. Layar serta versi OS dan toolchain mengikuti [lingkungan di atas](#lingkungan). Binary C adalah Mach O arm64 dengan SHA256 `5398fa7b24bb4d340460908ba626c8a9809db00183255ac9c9e68646bd2724a7`.

Setiap proses membuka satu jendela. Handle `4294967297` tetap sama selama proses hidup. Dua permintaan keluar melalui `NSRunningApplication.terminate` menghasilkan `requests=2`, `quit_callbacks=0`. Runner mengirim dua pesan Close. Penghitung mengukur callback yang diterima probe. Untuk uji manual, operator mencatat tombol atau pintasan yang dipakai.

| Bukti | Tindakan dan harapan | Hasil |
|---|---|---|
| [V2 dan V3, PID 91282](evidence/t2-retry.log) | Buka ulang dua kali di latar. Setelah simpan gagal, pilih Coba Lagi pada target yang sama | PID tetap, satu jendela. Tulis pertama gagal. Setelah direktori tersedia, berkas berisi satu byte `01`. Exit 0 |
| [V2 dan V3, PID 91294](evidence/t2-skip.log) | Proses baru dan dua pembukaan ulang di latar. Keluar tanpa menyimpan setelah gagal | PID tetap, satu jendela. Berkas absen dan tidak ada tulis ulang. Exit 0 |
| [V2, PID 91349](evidence/t2-hide-skip.log) | Minta hide, lalu dua kali `open -g` dan pilih keluar tanpa menyimpan | Respons hide false, pengamatan hidden true sebelum dan sesudah kedua open. PID tetap. Exit 0 |
| [V2, PID 91377](evidence/t2-foreground-skip.log) | Buka bundle, minta hide, ulangi open biasa dua kali, lalu keluar tanpa menyimpan | Aplikasi belum aktif pada sampel awal. Respons hide false. Sesudah hide dan setiap open, hidden true dan active false pada sampel 700 ms. PID tetap. Exit 0 |

Dalam empat proses, probe mencatat `focused=false` dan `control=none` hingga hitungan nol. Sesudah `write=false` dan `show=1`, probe mengirim pilihan langsung lewat `Runner.send`. Tiap proses mencatat satu `decision_complete` dan satu `runner_closed remaining=0 handle=0` setelah penutupan. Pengukuran ini mencakup jendela Runner. Fokus modal, pemulihan melalui Dock dan jumlah pelepasan sesi produk masih perlu bukti.

### Mengulang C

Jalankan `blood test` di direktori eksperimen lalu gunakan [perintah build](#reproduksi-dari-akar-repositori). Dalam subshell zsh di direktori hasil build gunakan profil temporer kosong yang berbeda tiap kali. Pastikan variabel mode poll kosong dan tidak diekspor. Ubah nilai `S01_DECISION` menjadi `skip` pada proses kedua. Simpan log dan periksa hasil sebelum membuang profil uji.

```sh
profile=$(mktemp -d "$dir/profile.XXXXXXXX") || exit 1
S01_PROFILE="$profile" S01_DECISION=retry "$bin" 2>"$profile/probe.log" &
pid=$!
wait_log() {
  for n in {1..160}; do
    grep -Fq "$1" "$profile/probe.log" && return 0
    kill -0 "$pid" || return 1
    sleep 0.05
  done
  return 1
}
wait_log 'windows=1' || exit 1
for n in 1 2; do
  open -g S01.app
  sleep 0.35
  ps -p "$pid" -o pid=,comm=
done
for n in 1 2; do
  osascript -l JavaScript -e "ObjC.import('AppKit'); $.NSRunningApplication.runningApplicationWithProcessIdentifier($pid).terminate"
  wait_log "requests: $n," || exit 1
done
wait "$pid"
od -An -tx1 "$profile/missing/state"
```

Catat PID setelah tiap open. Pada proses skip, periksa `test ! -e "$profile/missing/state"` sebagai pengganti `od`. Untuk dua variasi hide, gunakan objek `app` dari `$.NSRunningApplication.runningApplicationWithProcessIdentifier($pid)` untuk membaca `app.hidden` dan `app.active` sesudah `app.hide` serta sesudah open. Percobaan keempat memakai `open S01.app` sebelum hide dan dua kali lagi setelahnya. Log probe hanya merekam perubahan state. Pengamatan PID dan status host di tabel berasal dari proses pengamat.

### Protokol operator untuk RC1

1. Jalankan C dengan profil kosong baru dan hanya `S01_PROFILE`. Pilih Pengaturan lewat Tab. Catat kontrol, fokus, PID, handle dan jumlah jendela. Ulangi open saat aktif, minimize, Cmd+H dan Dock. Periksa aksi tetap sama selama tersembunyi, lalu uji kontrol yang sebelumnya mendapat fokus. Amati sleep dan wake alami saat operator tersedia.
2. Gunakan proses baru per pemicu dan keputusan. Coba tombol merah, Cmd+W dan Cmd+Q. Ulangi aksi saat hitungan masih positif dan saat keputusan tertunda. Untuk RC1, minimize dahulu, jalankan Cmd+Q tanpa mengangkat jendela lewat alat uji. Klik Dock saat keputusan tertunda. Catat kondisi minimize, PID, handle, jumlah jendela, fokus keyboard dan urutan tindakan dengan waktu.
3. Setelah `write=false`, periksa kesalahan terlihat dan fokus kedua arah terbatas pada dua pilihan. Uji Coba Lagi sekali saat direktori masih absen. Sesudah `retry_write=false`, buat `mkdir "$profile/missing"` dari terminal pengamat. Kembalikan fokus lewat Dock dan ulangi dengan keyboard. Cocokkan byte `01`. Pada proses lain pilih Keluar Tanpa Menyimpan dan periksa berkas tetap absen.
4. Cocokkan setiap pilihan dengan satu penutupan setelah keputusan dan exit 0. Rekam perubahan fokus yang disebabkan alat pengamat. Bila jendela sudah aktif sebelum Cmd+Q, ulangi RC1.

## RC1 pada 1 Januari 2027

[RC1](../../docs/specs/0005-window-lifecycle.md) meminta jendela yang sama kembali dari minimize dan fokus langsung di Coba Lagi setelah simpan gagal. [Protokol V3](../../docs/specs/0001-technical-feasibility/verify.md) menguji dua keputusan di proses terpisah.

### Fokus awal dan permintaan berulang

Computer menargetkan S01 lewat keyboard pada profil kosong berbeda per proses. Hanya `S01_PROFILE` yang diisi. Saat menguji dari kontrol Pengaturan, tekan Tab dua kali lalu ⌘M dan tunggu `focused: false`. Kirim ⌘Q dari kondisi itu. Ulangi ⌘Q selama Menunggu simpan dan saat kedua keputusan tampil. Periksa pohon aksesibilitas sebelum menekan Tab lagi. Catat handle dalam tiap proses karena angka dapat dipakai ulang antarproses.

| Bukti | Hasil |
|---|---|
| [C sebelum perbaikan](evidence/rc1-c-focus.log) | Sesudah tiga permintaan, jendela aktif dengan `control=none`. Fokus aksesibilitas berada di jendela. Tab pertama baru mencapai Coba Lagi. |
| [D, Coba Lagi](evidence/rc1-d-retry.log) | Empat permintaan, satu hitungan mundur. Kontrol pertama setelah `show=1` adalah `retry`. Tab dan Shift+Tab berputar pada dua pilihan. ⌘, tidak mengubah Pengaturan. Enter gagal saat target masih tertutup. Setelah pengamat membuat direktori, Spasi pada Coba Lagi menyimpan byte `01` di target semula. |

Binary D memakai [lingkungan S01](#lingkungan) dan profil sementara per peluncuran. SHA256 ada di baris kedua log D. Untuk mengulang, jalankan `blood test` dari direktori eksperimen dan `sh experiments/s01/build.sh` dari akar repo. Jalankan executable dengan `S01_PROFILE` berisi direktori kosong baru. Pastikan `S01_DECISION` dan `S01_POLL` absen. Ikuti [langkah operator](#protokol-operator-untuk-rc1) dan catat kapan Dock diklik. Probe mencatat permintaan dari Runner. Pada pin ini, ⌘Q menghasilkan callback Close. Penghitung `quit_callbacks` menghitung callback Quit secara khusus. Catatan tindakan Computer melengkapi pemicu yang diterima host.

[BUG-001](../../plan/development-waves/S01/bugs/BUG-001.md) menjelaskan pemulihan fokus saat pilihan pertama kali muncul. Cek `control` pada sampel aktif sesudah `show=1` sebelum Tab, lalu cocokkan dengan fokus aksesibilitas. Nilai `show=1` sendiri hanya mencatat penerimaan perintah oleh host.

## Hasil RC1 D

**RC1 lulus untuk keputusan keluar pada probe S01 di lingkungan tercatat.** Setelah gagal simpan, Coba Lagi mendapat fokus sebelum Tab pertama. Selama keputusan tertunda, permintaan keluar berulang mempertahankan jendela dan pilihan. Satu proses menyimpan ulang dan satu proses lain keluar tanpa berkas. Masing masing mencatat satu keputusan akhir, satu penutupan Runner, nol jendela sesudah tutup dan exit 0. V2 dan keseluruhan V3 pada integrasi tetap terbuka di G00b.

Operator mengonfirmasi bahwa dari keadaan minimize ia menekan ⌘Q dan mengklik ikon S01 di Dock ketika keputusan masih tertunda pada percobaan sebelumnya. Pada D dengan pilihan keluar, operator sekali lagi mengklik ikon S01 saat dialog menunggu dan mengamati jendela sama dengan Coba Lagi langsung berfokus. Computer mengendalikan keyboard dan membaca kontrol melalui aksesibilitas macOS (AX). Upaya membaca Dock otomatis lewat ID bundle, nama dan jalur Dock mengalami timeout. Catatan klik Dock bersumber dari operator. Tidak ada perubahan izin atau pengaturan sistem.

| Proses baru | Masukan dan bukti | Hasil pengamatan |
|---|---|---|
| [D simpan ulang](evidence/rc1-d-retry.log) | ⌘M, ⌘Q dua kali selama simpan, dua lagi saat keputusan tertunda. Enter lalu Spasi setelah pemulihan | Kegagalan tulis pertama, kegagalan ulang dan pemulihan berurutan. Satu byte 01. Fokus tetap di modal. |
| [D keluar tanpa menyimpan](evidence/rc1-d-skip.log) | ⌘M, empat ⌘Q total, klik Dock oleh operator saat keputusan tertunda, Tab, Shift+Tab, Tab dan Enter | Satu handle dan penghitung permintaan tetap empat saat Dock. Operator dan AX melihat Coba Lagi sebelum Tab. Tidak ada retry atau berkas. |
| [D aktivasi ulang](evidence/rc1-d-wake.log) | ⌘M, dua ⌘Q saat menunggu simpan dan tiga setelah gagal. Minimize lagi, lalu dua siklus ⌘H dan pemulihan lewat ⌘Q sebelum keputusan | Fokus Coba Lagi kemudian pilihan kedua terjaga pada aktivasi terpisah. Spasi gagal, Enter menyimpan 01. Nama berkas wake di sini merujuk pada aktivasi aplikasi. Mac tetap menyala. |
| [D retry langsung](evidence/rc1-d-live-retry.log) dan [D keluar langsung](evidence/rc1-d-live-skip.log) | Dua proses baru dari `rc1.sh`, profil kosong dan tanpa injeksi. Tombol minimize AX untuk retry dan ⌘M untuk keluar. Tiga ⌘Q per proses | Enter gagal lalu Spasi menulis 01. Di proses lain, Spasi pada pilihan keluar membiarkan target absen. |
| [D minimize native](evidence/rc1-d-restore.log) | Computer menekan kontrol minimize native. Setelah animasi, ⌘Q dua kali saat menunggu lalu sekali saat keputusan tampil. Buka ulang bundle saat pilihan kedua aktif | Coba Lagi mendapat fokus awal. Reopen mempertahankan pilihan kedua dan tiga permintaan. Spasi menutup sekali tanpa membuat berkas. |
| [D tombol merah](evidence/rc1-d-close.log) | Computer mengklik close button native saat peluncuran baru. Setelah gagal, ⌘W, Enter, lalu Spasi | Dua permintaan. Modal bertahan. Simpan ulang berhasil pada target yang sama. |
| [D buka ulang dan ⌘W](evidence/rc1-d-reopen.log) | Pengaturan 1, buka ulang saat aktif, ⌘H lalu buka ulang, ⌘M lalu buka ulang. Spasi pada Pengaturan, dua ⌘W saat tahan, satu ⌘W saat keputusan menunggu, lalu buka ulang bundle | PID, handle, fokus Pengaturan dan nilai 1 bertahan selama buka ulang. Spasi membuat nilai 2. Modal tetap di Coba Lagi. Tab kemudian Spasi menutup tanpa menulis. |

### Cara membaca pemulihan

Pada proses Dock, satu sampel mencatat `control=none` saat jendela memperoleh fokus. Probe mengambil sampel ini **sebelum** mengirim `Refocus`. Pengamatan visual operator dan AX berikutnya sebelum Tab mencatat Coba Lagi. Tab pertama mencapai Keluar Tanpa Menyimpan, Shift+Tab kembali ke Coba Lagi. Sampel aksi berikutnya berjarak 12 ms dari sampel kosong. Selisih itu mengukur dua catatan log, bukan waktu pemulihan fokus. Log juga memuat peringatan perpindahan jendela dari macOS. Handle dan jumlah jendela tetap stabil.

Pada dua proses terpisah, Computer membaca indeks AX untuk tombol minimize pada jendela baru lalu mengaktifkannya dan menunggu animasi sebelum ⌘Q. Dua log mencatat permintaan pertama saat `focused: false` dan `ticks: 12`. Tombol AX, urutan masukan dan jejak fokus adalah bukti tindakan. Probe belum membaca flag macOS `AXMinimized` secara pasif. Pembacaan layar pada jendela yang baru diminimalkan dapat mengangkatnya. Karena itu pengujian menghindari pembacaan itu antara minimize dan ⌘Q. Klik Dock, aksi buka ulang dari Launch Services dan pemulihan setelah ⌘H dicatat terpisah.

Pada delapan proses D, satu handle bertahan per PID. Setiap proses menerima minimal dua permintaan. Dua proses minimisasi native dan empat proses ⌘Q lain menerima tiga sampai lima permintaan per proses. Hitungan simpan pertama selalu satu. Baris `runner_closed` muncul sesudah `r.close()` dan mencatat `remaining=0 handle=0`. Pelepasan sesi produk tetap menjadi pengukuran build berikutnya. Probe tidak memakai preferensi pengguna.

### Otomasi agen

1. Jalankan `sh experiments/s01/rc1.sh retry` atau `sh experiments/s01/rc1.sh skip` dari akar repo. Masing masing membangun dan menjalankan satu proses lalu menunggu input pada direktori uji baru. Salin lokasi log yang tercetak. Cocokkan PID dari baris pertama dengan satu satunya hasil `pgrep -x S01` dan periksa `ps -p "$pid" -o comm=` mengarah ke binary bundle yang baru dibuat. Hentikan input bila identitas berubah. Status saat berjalan ada di `runner.log` di samping log akhir. Pemeriksa bekerja pada log akhir setelah proses selesai.
2. Di sesi Computer, gunakan bundle ID dari `build.sh`, jendela S01 Runner dan pemeriksaan fokus. Pakai hanya tindakan yang menargetkan bundle itu. Tombol merah atau kuning harus muncul sebagai close button atau minimize button di AX. Bila kontrol berganti ke Window sharing, hentikan tindakan itu dan ulangi pembacaan pada peluncuran baru. Jangan mengklik kontrol berbagi. Untuk klik Dock, pilih hanya entri aplikasi S01 yang sudah diperiksa. Bila Dock tidak dapat dibaca, gunakan bukti operator yang terpisah. Jangan menganggap reopen sebagai klik Dock.
3. Kirim ⌘M atau klik minimize native, tunggu 800 ms. Periksa log proses tanpa memanggil pembacaan jendela. Kirim ⌘Q dua kali untuk S01 selama 12 tick, lalu tunggu sampai `show=1` dan amati Coba Lagi lewat AX sebelum Tab. Kirim ⌘Q lagi. Kelilingi kedua pilihan dalam dua arah. Gunakan Enter untuk retry pertama dan tunggu `retry_write=false`. Pengamat hanya membuat direktori dalam profil baru itu. Setelah direktori tersedia, pilih Spasi. Di proses skip, gunakan Tab sampai pilihan keluar mendapat fokus lalu tekan Spasi.
4. Jalankan `sh experiments/s01/rc1.sh check` untuk membaca kembali enam log ⌘Q tersimpan dan tiga log normal E. Mode ini memeriksa urutan permintaan, fokus awal, navigasi, jumlah penulisan, identitas jendela dan penutupan. Mode langsung juga memeriksa byte hasil atau ketiadaan target. Uji Dock, pembacaan AX, asal pintasan dan status minimize memerlukan catatan tindakan terpisah.

Untuk V2, uji proses aktif dengan satu bundle dan `open` pada jalur bundle yang sama. Cocokkan PID, handle, jumlah jendela, penghitung aksi, kontrol berfokus dan respons keyboard. Ulangi setelah ⌘H serta minimize. Saat akses Dock tersedia, cocokkan pengamatan Dock dengan proses yang sedang menunggu. Sleep dan wake sistem menunggu kejadian alami. Build D hanya mencakup kegagalan paksa. Ketiga pemicu simpan normal memerlukan proses baru.

#### Sesi Computer untuk peluncuran baru

Jalankan ini dalam node_repl milik Computer setelah PID pada log cocok dengan executable uji. Cocokkan ID dengan `build.sh`. Pastikan hanya S01 Runner milik proses itu yang berjalan. Jangan mengirim pintasan global. Bila aplikasi target tidak aktif saat persiapan, hentikan input. Jangan meminta screenshot di antara minimize dan permintaan pertama.

```js
var { sky } = await import("@oai/sky")
var app = "local.feasibility.s01"
var pause = ms => new Promise(resolve => setTimeout(resolve, ms))
var guard = async () => {
  const matches = (await sky.list_apps()).filter(a => a.id === app && a.isRunning)
  if (matches.length !== 1) throw Error("Periksa PID S01")
}
var readProbe = async () => {
  await guard()
  const state = await sky.get_app_state({app, disableDiff:true})
  if (!state.text.includes("S01 Runner")) throw Error("Jendela berubah")
  return state.text
}
var key = async key => {
  await guard()
  await sky.press_key({app, key})
  await pause(140)
}
var expectFocus = async label => {
  const line = (await readProbe()).trim().split("\n").at(-1)
  if (!line.includes("button " + label)) throw Error(line)
  nodeRepl.write(line)
}
var nativeButton = async role => {
  const line = (await readProbe()).split("\n").find(l => l.trim().endsWith(" " + role + " button"))
  if (!line || !/^\d+ /.test(line.trim())) throw Error("Kontrol native tidak tersedia")
  await sky.click({app, element_index:parseInt(line.trim(), 10)})
}
```

Untuk pengujian langsung, jalankan bagian kedua sesudah memeriksa PID dan log awal. Setelah minimize, cocokkan keadaan jendela dari probe sebelum pengiriman. Pada dua peluncuran baru, gunakan aksi akhir yang sesuai dengan profil.

```js
await nativeButton("minimize")
await pause(850)
await key("super+q")
await key("super+q")
if (!(await readProbe()).includes("Menunggu simpan")) throw Error("Periksa hold")
await pause(3200)
await expectFocus("Coba Lagi")
await key("super+q")
await expectFocus("Coba Lagi")
await key("Tab")
await expectFocus("Keluar Tanpa Menyimpan")
await key("shift+Tab")
await expectFocus("Coba Lagi")
```

Untuk retry, jalankan `await key("Return")`. Tunggu `retry_write=false` dan direktori profil terbentuk, lalu `await expectFocus("Coba Lagi")` dan `await key("space")`. Untuk skip, jalankan `await key("Tab")`, `await expectFocus("Keluar Tanpa Menyimpan")` dan `await key("space")`. Baca status proses dari shell. Hindari get_app_state sesudah keluar karena alat bisa meluncurkan ulang aplikasi.

Untuk tombol merah, panggil `await nativeButton("close")` pada proses baru. Untuk ⌘W, panggil `await key("super+w")` pada proses lain. Keduanya memakai proses dengan gagal tulis terkontrol. Untuk Dock, telusuri aksesibilitas aplikasi Dock dan pastikan ada tepat satu entri aplikasi S01. Klik hanya entri itu jika tersedia, periksa AX jendela yang sama dan ambil bingkai fokus sebelum Tab. Tiga timeout Dock pada host ini membatasi otomatisasi bagian tersebut.

## V3 pada target tersedia

Pada [D](evidence/v3-d-save-guard.log), saya menjalankan S01 dengan profil temporer, membuat direktori `missing` sebelumnya lalu mengirim ⌘Q dua kali. Penulisan menghasilkan satu byte 01. Guard eksperimen menghasilkan exit 4 sebelum keputusan akhir. [BUG-002](../../plan/development-waves/S01/bugs/BUG-002.md) menelusuri jalur itu. Pada E, hanya hasil gagal yang mengaktifkan modal. Setelah penyimpanan berhasil, probe keluar sekali.

Tiga proses baru di lingkungan yang sama menggunakan direktori target tersedia sebelum peluncuran dan nilai uji tunggal. Computer membaca AX Menunggu simpan setelah pemicu. Pemeriksaan terminal membandingkan isi target persis dengan byte 01 pada setiap proses. Pemicu dan hasil pemeriksaan byte berasal dari pengendali. Probe mencatat status tulis, keputusan, handle dan exit.

| Pemicu oleh Computer | Jumlah permintaan | Hasil |
|---|---:|---|
| [Klik AX close button pada jendela baru](evidence/v3-e-red.log) | 1 | Satu write=true lalu decision_complete dan exit 0 |
| [⌘W dua kali selama hitungan](evidence/v3-e-cmdw.log) | 2 | Satu write=true lalu decision_complete dan exit 0 |
| [⌘Q dua kali selama hitungan](evidence/v3-e-cmdq.log) | 2 | Satu write=true lalu decision_complete dan exit 0 |

Semua proses menjaga satu jendela dengan handle stabil, tidak memasuki pilihan, tidak mengirim keputusan sintetis dan mencatat satu penutupan Runner dengan jumlah nol serta handle nol. [Eksperimen E saat gagal](evidence/v3-e-before-focus.log) memperlihatkan kehilangan fokus awal setelah logika tulis diubah. [Investigasi fokus](../../plan/development-waves/S01/bugs/BUG-001.md) menjelaskan hubungan antarframe dan koreksinya.

### Pengulangan simpan normal

Jalankan `sh experiments/s01/rc1.sh normal` untuk tiap pemicu di proses terpisah. Harness membangun executable, membuat profil baru dan subdirektori tujuan sebelum menjalankan probe dan mencetak jalur log. Cocokkan executable, PID, AX dan bundle seperti [sesi Computer](#sesi-computer-untuk-peluncuran-baru). Periksa layar awal lalu klik tombol close native. Pada peluncuran berikut, kirim ⌘W dua kali. Pada yang terakhir, kirim ⌘Q dua kali. Keduanya selama tahap Menunggu simpan. Periksa bahwa proses keluar tanpa pilihan, sh melaporkan 0, dan log memiliki tepat satu write=true, satu decision_complete dan satu runner_closed. Harness membandingkan berkas dengan byte 01 melalui cmp setelah proses selesai.

Mode check membaca tiga log E dan enam log ⌘Q D. Kontrol negatif memakai log D dengan exit 4 serta log gagal dengan label normal yang salah. Keduanya harus ditolak. Masukan terjadi lewat Computer. Harness menyiapkan profil, mengamati keluaran dan memeriksa hasil.

### Batas versi V3

| Build | SHA256 Mach O | Pengamatan |
|---|---|---|
| D | `8aa6c8b0172e24fa2ee2ba9b9c7a4234ae553ac12b7e878fd3fce80dcfd67a90` | Dua keputusan gagal simpan dan pemulihan fokus. Kasus simpan sukses membuka BUG-002. |
| E | `6226d2cfaa2e675ff2a8efeb77c9b87dbe9862c1f34cffcb7c9972260b982200` | Tiga jalur sukses. Regresi gagal simpan pada fokus awal. |
| F | `b8618bb748aa0f5e8c5f6604ba6b793ed5238c878e43b5bf9e4aeb11f866bce6` | Status tulis eksplisit. Refocus dikirim sesudah kontrol tersedia. |

Pin, perangkat, versi OS, skala dan konfigurasi build mengikuti lingkungan D. Pada peluncuran D guard dan E gagal, launcher memberi label kosong atau tersedia untuk profil induk. Keadaan subdirektori yang menentukan hasil ada di catatan ini. Induk target sudah tersedia untuk ketiga proses E normal dan kontrol D dengan `write=true`. Pada uji fokus E, direktori itu absen saat `write=false` dan baru dibuat setelah percobaan ulang gagal. CLI memeriksa berkas fisik di profil sementara terpisah.

## T2 tanpa layar

Dari akar repo cukup jalankan satu perintah berikut. Hasil tersimpan untuk perbandingan ada di [rekaman headless](evidence/t2-headless.log). Sesi GUI memakai [satu panduan native](native-session.md).

```sh
sh experiments/s01/headless.sh
```

| Jalur | Pemeriksaan | Arti hasil |
|---|---|---|
| Logika keputusan | [Uji lifecycle](lifecycle_tests.blood) mencakup simpan sukses, tutup bertubi, penundaan tetap, pilihan terlalu awal, pembatalan aksi latar, dua percobaan gagal, simpan dan keluar tanpa berkas | Reducer menjalankan satu keputusan akhir. MemFs memeriksa kegagalan di direktori absen dan satu byte 01 di memori. |
| Blood UI tanpa layar | Runner membuat slot headless. Scene asli menerima Tab, Shift+Tab, Enter dan Spasi. Setelah permintaan tambahan dan draw ulang, pilihan kedua tetap terjaga. Tombol di belakang dialog dan ⌘, tidak menerima aksi. | Aktivasi dan pelepasan slot terukur di Runner. AX, minimize, Dock dan tidur perangkat memerlukan host native. |
| Replay | [Validator](trace.awk) membaca tiga jejak normal E dan enam jejak gagal D lewat `sh experiments/s01/rc1.sh check`. | Replay hanya membuktikan sifat rekaman pada binary asal. Satu sampel transisi aktivasi tanpa kontrol pada D dicetak terpisah. |
| Kontrol negatif | [Skrip mutasi](trace_tests.sh) menyalin rekaman melalui stdin dan memeriksa SHA asli sesudah tiap kelompok. | Validator menolak log D dengan guard exit 4, 48 mutasi dan tiga header scope=collect yang dikirim ke RC1. |
| Build CLI | Check, sepuluh test Blood tanpa verdict cache dan build frozen di luar proyek. | `--engine native` memilih backend kompilasi test. Runner tetap memakai permukaan headless. Binary CLI disimpan di direktori artifacts. |

Agen dapat menjalankan `sh experiments/s01/rc1.sh trace normal experiments/s01/evidence/v3-e-red.log` dari akar. Ganti normal dengan retry atau skip dan berikan log pasangannya. Gunakan `-` untuk stdin. Peluncur membuka jendela saat menerima `normal`, `retry` atau `skip`, baik langsung maupun setelah `collect`. Mode headless tidak menargetkan PID uji atau menjalankan bundle.

Validator membaca satu peluncuran manual per log. Ia menerima prefiks waktu arsip, header CLI lama dan header dengan mode. Bila mode hadir, nilai itu harus sama dengan jalur yang diminta. Untuk setiap sampel, jumlah jendela tepat satu dan handle wajib ada serta sama dengan sampel awal. Jumlah permintaan tidak berkurang. Hitungan tunggu tidak diulang. Hanya keputusan normal setelah `write=true`, keberhasilan retry sesudah gagal dan pemulihan, atau pilihan skip yang mengizinkan `decision_complete`. Setelah itu hanya ada satu pelepasan dan tepat satu `exit=0` di akhir.

Ketiga perubahan temuan Parent, yaitu keputusan pada baris kedua sebelum simpan, exit tambahan setelah terminasi dan handle hilang di satu sampel, dulu diterima pada ketiga mode. Sekarang kesembilannya ditolak pada peristiwa pertama yang salah. Duplikat tulis, keputusan dan penutupan ditempatkan tepat di sebelah baris asli. Uji memeriksa alasan penolakan agar kegagalan header tidak menyamarkan masalah urutan. Format F diuji lewat header tanpa waktu dan badan replay. Hasil tersebut belum membuktikan interaksi keyboard pada F.

### Urutan perintah pada pin F

`blood check` dilanjutkan `BLOOD_NO_VERDICT_CACHE=1 blood test --frozen` berhasil dengan 10 dari 10 dijalankan dan lulus. Saat checkout belum diterima, gabungan opsi test frozen dan pemilihan engine native pernah keluar 2. Opsi test frozen standar di atas pulih setelah check. Pilihan engine native terpisah juga berhasil pada sepuluh kasus. Build `blood build --frozen` menghasilkan binary tanpa menjalankannya. Perintah tunggal headless memakai urutan standar dan memeriksa jumlah yang dipilih, dijalankan serta lulus. Bila ada cache, kasus ditolak atau hasil uji gagal, perintah berhenti.

Mode `sh experiments/s01/rc1.sh inspect` membaca identitas satu PID lama tanpa meluncurkan ulang. Mode `collect-trace` membaca jejak V2 atau V3 depan dan mengeluarkan tanda `COLLECTED_NEEDS_NATIVE_REVIEW`. Kedua kontrol reopen dengan Pengaturan berubah dan tombol merah dari depan diterima sebagai bahan observasi. Mode ketat menolak keduanya. Gunakan [panduan sesi native](native-session.md#dua-jalur-peluncuran) untuk aksi langsung, pilihan profil serta pemilik tiap tahap. Semua aksi input berasal dari sesi native tersendiri.

## Bukti native F

Build F diuji setelah desktop dibuka. Basis DEV05 pada main, dengan sumber produksi, pin, paket dan build dari DEV04. Hash executable S01 pada semua peluncuran di tabel cocok dengan F sebelumnya. Profil peluncuran yang terhenti dari sesi terkunci tidak punya exit. Validasi menggunakan proses baru dan keputusan manual melalui Computer. Perangkat dan toolchain mengikuti [lingkungan](#lingkungan). Ukuran awal 520 × 300 pt, area layar 1710 × 1039 pt, skala 2. Host melaporkan satu layar dan satu jendela probe.

```text
SHA256 S01 F b8618bb748aa0f5e8c5f6604ba6b793ed5238c878e43b5bf9e4aeb11f866bce6
```

Sebelum input, agen menjalankan [inspect](native-session.md#dua-jalur-peluncuran) dan memeriksa satu PID, bundle bertanda tangan, header profil, sesi aktif, AX S01 Runner dan bundle ID. Setiap profil punya folder uji baru. Computer memilih aplikasi S01 secara terarah. Log menyimpan permintaan yang sampai ke Runner. Catatan di bawah merekam aksi dan fokus yang dibaca terpisah dari Runner. Angka dalam tabel menunjukkan jumlah permintaan yang teramati. Hasil di luar mode ketat menjalani pemeriksaan manual atas tindakan, fokus dan hasil berkas.

### RC1 dan pemulihan fokus

| Log dan PID | Tindakan host | Bukti |
|---|---|---|
| [Coba Lagi](evidence/rc1-f-retry.log) · 87805 | Reopen, ⌘M, tunggu animasi, ⌘Q dua kali, tunggu dialog lalu ⌘Q. Pembacaan AX kedua hanya menampilkan berbagi jendela sehingga agen menggunakan pintasan. Setelah fokus lepas, open dan AX Raise ditujukan ke probe yang sama | 3 permintaan. Tab ke Keluar Tanpa Menyimpan lalu Shift+Tab kembali. Enter gagal menulis ulang. AX masih pada Coba Lagi. Setelah direktori profil pulih, Spasi berhasil. Byte 01 |
| [Keluar Tanpa Menyimpan](evidence/rc1-f-skip.log) · 94559 | Klik minimize AX, tunggu animasi, dua ⌘Q selama hitungan. ⌘Q ketiga saat Coba Lagi terpilih dan keempat sesudah Tab | 4 permintaan. AX tetap pada Keluar Tanpa Menyimpan setelah permintaan keempat. Shift+Tab, Tab lalu Spasi. Target absen |

Dua proses menunjukkan Menunggu simpan. Permintaan pertama ketika jendela kehilangan fokus membawa 12 tick. Permintaan kedua tiba pada 11 tick. Sesudah `show=1`, Computer mengidentifikasi tombol Coba Lagi sebagai kontrol berfokus sebelum Tab pada keduanya. Ketika ⌘Q diulang, satu dialog dan kontrol semula bertahan. Setelah setiap keputusan, Runner melaporkan 0 jendela dan handle 0 satu kali, proses keluar 0. Validator ketat lulus. Pengamatan minimize mengandalkan aksi terhadap tombol atau pintasan dan urutan log. Flag AXMinimized pasif belum terbaca. Computer mengalami timeout pada Dock. Operator mengonfirmasi klik ikon aplikasi saat dialog retry tertunda dan melaporkan jendela sama dengan fokus Coba Lagi. Sampel sebelum navigasi pertama memperlihatkan kontrol retry saat kembali aktif. Jejak tidak membedakan klik operator dari setiap aktivasi lain. Open dan Raise adalah tindakan terpisah. Kesimpulan RC1 lulus pada probe F dengan pengamatan operator terbatas pada Dock. F juga lulus jalur skip melalui keyboard.

### Fokus ketika dialog dipertahankan

Pada [profil tambahan](evidence/rc1-f-hold.log) dengan PID 10349, agen menekan tombol minimize AX lalu mengirim dua ⌘Q. Pada status gagal Coba Lagi langsung berfokus. ⌘Q ketiga mempertahankan kontrol tersebut. Setelah pembacaan Dock melalui Computer timeout, agen menekan Tab, lalu ⌘Q keempat. AX masih memilih Keluar Tanpa Menyimpan. Shift+Tab kemudian memulihkan Coba Lagi. Agen mengulang navigasi dua arah. Enter memicu kegagalan ulang, Spasi berhasil setelah pemulihan direktori. Jejak menunjukkan satu dialog dan exit 0. Operator melaporkan klik ikon S01 saat dialog ini terbuka dan Coba Lagi berfokus. Runner tetap aktif pada tiga permintaan sampai navigasi. Di percobaan ini tidak ada transisi kehilangan fokus ketika operator mengklik.

### Matriks V3 pada F

| Pemicu pertama | Simpan normal | Coba Lagi setelah gagal | Keluar Tanpa Menyimpan |
|---|---|---|---|
| Tombol merah AX | [1 permintaan](evidence/v3-f-red.log) | [2 permintaan](evidence/v3-f-red-retry.log) | [3 permintaan](evidence/v3-f-red-skip.log) |
| ⌘W | [2 permintaan](evidence/v3-f-cmdw.log) | [3 permintaan](evidence/v3-f-cmdw-retry.log) | [3 permintaan](evidence/v3-f-cmdw-skip.log) |
| ⌘Q | [2 permintaan](evidence/v3-f-cmdq.log) | [3 permintaan](evidence/v3-f-cmdq-retry.log) | [3 permintaan](evidence/v3-f-cmdq-skip.log) |

Pada jalur normal, satu tulis sukses, target persis 01 dan satu pelepasan setelah simpan. ⌘W dan ⌘Q diulang selama Menunggu simpan. Pada jalur gagal dari depan, Computer membaca Coba Lagi sebelum Tab dan sesudah permintaan tambahan. Navigasi Tab serta Shift+Tab mencapai kedua tombol. Enter gagal menulis lagi, AX tetap di Coba Lagi, watcher menyiapkan direktori dan Spasi berhasil. Pada profil keluar, Spasi di pilihan kedua mengakhiri proses tanpa berkas. Enam profil gagal divalidasi dengan collect dan pemeriksaan aksi oleh agen. Kesembilan proses berakhir dengan satu keputusan, pelepasan tunggal dan exit 0.

Pada percobaan tombol merah, kontrol close sempat diganti antarmuka berbagi jendela. Agen hanya menekan tombol merah yang teridentifikasi. Permintaan lanjutan retry menggunakan ⌘W saat dialog menunggu. Pada skip, ⌘W juga dikirim saat penundaan. Dua profil ini membuktikan tombol merah sebagai pemicu awal dan pengulangan lintas pemicu. Uji penekanan merah berulang tetap perlu bukti jika kontrol itu tersedia.

### V2 pada F

[Reopen, hide dan minimize](evidence/v2-f-reopen.log) memakai PID 8683. Agen memilih Pengaturan dengan Tab dan Spasi. Reopen saat aktif memakai bundle yang identik. ⌘H menghasilkan keadaan hidden yang dikonfirmasi dengan lsappinfo pada PID itu. Setelah reopen dan verifikasi fokus, ⌘M dijalankan lalu bundle dibuka ulang. Pada ketiga pemulihan AX menunjukkan tombol Pengaturan sebelum Spasi. Penghitung naik sekali per Spasi, dari 1 menjadi 2, 3 dan 4. Jendela, handle, posisi dan ukuran bertahan. Saat tersembunyi, penghitung tetap 2. Agen menahan input karena pembacaan AX dapat mengaktifkan jendela. Dua ⌘W menutup satu kali sesudah tulis berhasil.

Pada [proses Dock](evidence/v2-f-dock-pending.log) dengan PID 14094, jendela Runner tunggal memakai handle 4294967297. Agen menjalankan ⌘M ketika fokus AX di Pengaturan, hitungan 1. Pengamatan host pasif CoreGraphics terbatas pada PID S01 dan layer 0. Dua permukaan terlihat semula, nol sesudah ⌘M. [Pengamatan host](evidence/v2-f-host.log) menggabungkan pintasan dan visibilitas. AXMinimized belum terukur langsung. Saat semua permukaan hilang, agen tidak mengirim aksi ke jendela. Penghitung bertahan sepanjang observasi pasif. Perilaku input sengaja saat tersembunyi belum terukur karena alat bertarget dapat mengaktifkan S01. Runner mengukur satu jendela pada handle yang sama di kedua kondisi.

Operator mengonfirmasi klik ikon aplikasi. Dua pembacaan sesudah laporan pertama masih menunjukkan nol permukaan di layar dan Runner tanpa fokus. Agen meminta pemulihan lewat miniatur atau ikon sekali lagi. Operator melihat S01 Runner dengan Pengaturan 1. Sebelum pembacaan AX, host sudah menunjukkan dua permukaan, termasuk nomor 32065 yang sama. Fokus Runner aktif dengan kontrol settings. AX menunjukkan tombol Pengaturan sebelum Spasi dan sesudahnya. Pengaturan naik tepat satu, menjadi 2. Urutan ini membuktikan pemulihan lewat Dock setelah bantuan operator. Jenis entri yang diklik pada langkah terakhir belum direkam.

Jejak PID 14094 adalah sampel sementara sebelum keputusan akhir. Profil collect normal dipertahankan untuk siklus daya. `pmset -g` melaporkan sleep 0 dan displaysleep 10. Pemeriksaan tersaring selama eksperimen tidak menemukan pasangan Sleep dan Wake. Pemilik perangkat mengonfirmasi baru layar padam. Perilaku host ketika tidur masih terhalang. Setelah wake alami periksa PID, handle, satu jendela dan fokus sebelum satu Spasi. Pengaturan diharapkan 3. Simpan ulang jejak akhir secara terpisah setelah exit. Tahan input pada desktop terkunci.

V2 parsial. V3 pada probe F memiliki bukti tiga jalur awal dan dua keputusan termasuk fokus dan pengamatan operator. Peluncuran dari kondisi minimize terbukti dengan AX dan jejak keyboard. Klik Dock pada dialog berasal dari pengamatan operator. Perbandingan jumlah callback produk tetap di tahap penerapan. Status ini merekam sesi DEV06 sebelum revisi. Sleep dan wake wajib di G00b bersama input saat tersembunyi, V4 sampai V6 serta pengulangan produk.

## Keputusan build-first

### Kontrak sementara G00a

Pengguna memilih build-first sesudah DEV06. T1 V1 tetap diadopsi pada A dan B. Log F terpisah membuktikan T2 simpan dan RC1 pada satu host. Profil keputusan menggunakan blob lokal satu byte. Ia membuktikan interaksi dan umur probe. Berkas preferensi produk, sesi R dan U, klik perangkat tambahan dan persyaratan rilis memiliki pengukuran tersendiri.

| Data | Batas yang dapat dipakai S02 |
|---|---|
| Toolchain | `blood 0.0.23 (#d1b78d0b, store vintage #ce5d0f30)`. [Lock](package.lock) mematok ui dan ui.app pada commit `f3fc22cb0beab5bef698feaf274a7d472deb61af`. Cocokkan checksum lock dengan [hasil headless](evidence/t2-headless.log). |
| Jendela | Runner, satu jendela Standard pada Mac arm64. Bukti peluncuran dan bundle mandiri ada di [V1](evidence/offline.log) dan [metadata](evidence/binaries.txt). Executable F SHA256 `b8618bb748aa0f5e8c5f6604ba6b793ed5238c878e43b5bf9e4aeb11f866bce6`. |
| Keputusan akhir | [Matriks F](#matriks-v3-pada-f) dan [RC1](#rc1-dan-pemulihan-fokus) mencatat tiga pemicu, satu jendela, fokus awal, keputusan setelah gagal dan handle nol. Klik Dock dilaporkan operator. Ketika tombol merah sudah tidak tersedia, ⌘W digunakan untuk mengulang. |
| Batas | Host yang diuji tercantum di [lingkungan](#lingkungan). Pisahkan pin kompilasi, minos pada biner dan versi yang benar benar diuji. S16 menentukan API dan minimum macOS produk sesudah validasi. |

Gunakan kebijakan konfirmasi sebelum keluar. Simpan fokus dan status tertunda di inti Blood serta isolasi akses host di adapter Blood UI. Aksi keluar selama penulisan kembali ke keputusan yang sama. Pemilik S02 mencatat SHA pin dan build yang bisa dipulihkan. Bila pemasangan loop, pelepasan, fokus atau simpan mengalami regresi, tahan integrasi terkait, simpan bukti, batalkan perubahan adapter dan kembalikan versi terakhir yang lolos tanpa menyentuh profil. Jalankan lagi uji lokal. Untuk kekurangan host buka usulan perbaikan pada Blood UI sesuai aturan proyek. Pertahankan stack yang disetujui.

### Kewajiban G00b

Pemilik [S16 T5](../../docs/specs/0016-stability-accessibility.md#gerbang-host-g00b) wajib mengulang V1 sampai V6 pada shell sesuai profil, termasuk simpan normal dan gagal, RC1 dan hasil pengujian lokal yang sebelumnya lulus. V2 parsial untuk input tersembunyi, sleep dan wake. V4 perlu layar kedua serta drag, skala dan pemulihan. V5 gagal pada menu dan Edit. V6 masih memerlukan VoiceOver, tema dan Reduce Motion. [Panduan native](native-session.md) menentukan tindakan dan bukti aktual. G00b menahan G09c, S17 dan rilis sampai masalah wajib selesai. Semua bagian sebelum keputusan ini merekam percobaan beserta status pada saat pengambilan.
