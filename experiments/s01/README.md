# S01 · Hasil G00 pada 31 Desember 2026

**G00 tertahan.** V1 lulus pada satu Mac. V5 gagal memenuhi syarat menu. V2, V3, V4 dan V6 memiliki bukti parsial. Belum ada keputusan akhir tentang loop atau minimum produk. [Protokol](../../docs/specs/0001-technical-feasibility/verify.md) tetap berlaku.

## Lingkungan

Mac16,11, M4 Pro arm64, RAM 24 GiB. macOS 27.3.1 (26C91) adalah satu satunya versi yang diuji. Satu layar utama Uncord, 3420 × 2138 px, 1710 × 1069 pt, 60 Hz, skala 2. Area kerja (0, 0, 1710, 1039) pt. Tidak ada layar kedua yang terdeteksi.

Acuan paket macOS 15+ dan CLT 16.3+. CLT terpasang 27.3.0.0.1796019205, SDK 27.3. Kedua Mach O memuat minos 15.0. macOS 15 belum diuji. Blood terpasang dan diuji 0.0.23 (#d1b78d0b, store #ce5d0f30). [Lock](package.lock) mengunci delapan dependensi, termasuk ui dan ui.app 0.1.0 dari tag v0.0.23, commit f3fc22cb0beab5bef698feaf274a7d472deb61af. Build memerlukan cache paket atau akses sumber Git, compiler Blood, CLT dan codesign lokal.

[Identitas, tanda tangan dan seluruh tautan](evidence/binaries.txt) berurutan A (SHA256 3f966cb2…, Runner awal dengan kegagalan simulasi) dan B (53dbe4ef…, sumber saat ini, dengan uji tulis dan pembanding Window). Keduanya build default lokal. Tidak ada artefak R atau U. Nomor handle dapat dipakai ulang di proses lain.

## Hasil menurut versi Blood 0.0.23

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

Untuk uji berikutnya, tiap proses memakai profil kosong baru. Tanpa S01_PROFILE, kegagalan hanya simulasi. Untuk V2, open S01.app saat PID masih hidup. Untuk V3, tiap baris memakai satu peluncuran baru. Untuk V4 sampai V6, ulangi tindakan pada tabel dan protokol dengan operator, layar kedua dan VoiceOver. Simpan log per PID serta hasil sebelum dan sesudah. S02 tetap menunggu G00.
