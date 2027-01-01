# 0001. Kelayakan teknis Blood Native UI

[Spesifikasi](index.md)

## Context

PRD §3.1 mensyaratkan pembuktian di Mac. Pada pemeriksaan awal, workspace belum berisi sumber aplikasi, manifest, AGENTS.md atau riwayat Git. Satu pengembang dengan Codex perlu memisahkan ketergantungan build dari operasi luring.

Sumber yang ditemukan ialah `plan/workpaces.md`, dokumen RTF berjudul Blood Workspace Shell v1.1, 31 Desember 2026. `plan/workspace.prd` tidak ditemukan. Teks dapat dibaca tanpa menulis lewat `textutil -format rtf -convert txt -stdout plan/workpaces.md` dari root. SHA256 awal `b6b31def63d19fb5ef744f47543c3417829fba45d66e1081f22a7a1978d163a5`.

## Options considered

### Option 1: Runner dengan kebijakan eksplisit

Blood dan Blood Native UI mengelola satu WindowKind.Standard melalui Runner.next. Uji penyimpanan lokal dan bundle arm64 yang sama. (basis: PRD §3, 3.1, 4.3, 5.4, 7.5 dan Validasi kemampuan host dengan percobaan kecil)

**Pros**

- Mempertahankan pengiriman pesan dan rekonsiliasi bawaan.

**Cons**

- Akses ke posisi dan peristiwa sistem dari Runner belum terjamin.

### Option 2: Loop langsung melalui ui.Window

Blood mengendalikan satu Window.open dan Window.poll pada host Native UI yang sama. Profil dan bundling tetap lokal. (basis: alternatif desain untuk PRD §3, 3.1, 4.3, 5.4, 7.5)

**Pros**

- Kontrol lebih dekat pada urutan event dan kemampuan Window.

**Cons**

- Pemilik loop juga harus membuktikan idle, frame, menu, fokus, input teks dan penutupan.

## Rationale

Tiga aksi tutup memang berakhir sama pada v1. Risiko utamanya adalah waktu pelepasan saat penyimpanan gagal. Opsi 1 paling kecil jika penundaan keluar, posisi dan kontrol sistem terbukti. Opsi 2 layak hanya jika menutup celah terukur tanpa kehilangan aksesibilitas atau memboroskan CPU.

## Bukti dan batas inferensi

**Dilaporkan PRD §3**. PoC memanggil dua library Blood arm64 melalui jembatan C dalam satu jendela. Host masih memegang layout, pilihan dan state bisnis. Tidak ada dasar untuk menyimpulkan dukungan UI arbitrer, stabilitas ABI atau isolasi crash. Folder `BloodMiniApps/`, `Workspace-Remote-Desktop.png` dan `Workspace-Remote-Desktop-Sesi.png` belum ditemukan. Pemeriksaan langsung ketiganya tertunda. Bila tersedia, bandingkan kepemilikan event dan bentuk chrome dengan §5 saja. Jangan membawa loader, simbol atau logika bisnis ke shell.

**Dibaca dari sumber lokal**. `~/.blood/default` menunjuk ke `toolchains/v0.0.23`. README setempat menyatakan macOS 15+ Apple Silicon dan Command Line Tools 16.3+ untuk UI. Ini batas awal percobaan. `../blood/bte/package.lock` baris 12 sampai 32 memetakan tag v0.0.23, commit `f3fc22cb0beab5bef698feaf274a7d472deb61af`, ke cache `~/.cache/blood/v1/pkgs/` dengan awalan hash `2d8c5fc9` (ui) dan `477c6b5b` (ui.app). Proyek tetangga hanya membantu identifikasi. Build Workspace harus memiliki pin sendiri.

| Sumber paket dan baris | Yang terlihat saat dibaca | Validasi dan batas penggunaan |
|---|---|---|
| ui.app/runner.blood 2680, 2770 dan sinks.blood 143 sampai 206 | `ui.app.run` memakai jendela gelap sederhana. `Runner.next`, `Shell.window_with`, `on_close`, `on_change`, `on_quit` tersedia | Bandingkan kendali loop, jangan menganggap run cukup |
| ui.app/spec.blood 44 sampai 86 dan runner.blood 1996 sampai 2040 | Runner tidak membedakan flag QUIT_APP dalam semua rute. Standard punya initial_origin dan min | Uji red, Cmd+W, Cmd+Q serta aksi yang berulang ketika simpan tertunda |
| ui/mac/shell_mac.m 1945 sampai 1979, 2147 sampai 2178 | Host menerbitkan permintaan keluar dan UI_EV_REOPEN | Periksa pemulihan jendela tersembunyi sampai konten menerima input |
| ui/window/core.blood 548 sampai 553, 1414 sampai 1427 dan window/shell.blood 984 sampai 996 | WindowInfo berisi w, h, scale, focused. Window.panel_origin dan set_panel_origin butuh CAP_PANEL_ORIGIN. Window.window_display bersifat opsional | Runner.window mengembalikan info, bukan objek Window. Buktikan akses posisi pada jalur pilihan |
| ui/mac/shell_mac.m 3981 sampai 4047 dan window/display.blood 15 | Posisi memakai frame. Irisan 32 × 24 pt bisa diterima host. DisplayMetrics mencakup visible dan skala | Setter berhasil belum menjamin semua kontrol dapat dijangkau |
| ui/window/shell.blood 105, 179, 192, 207, 215, 278 | Window.open, set_visible, set_theme, set_logical_size, set_min_size dan poll tersedia | Perubahan tema sistem, wake dan pemberitahuan move tetap perlu pembuktian |
| ui/menu.blood 1 sampai 6 dan mac/shell_mac.m 2253 sampai 2298 | Builder dan codec menu tersedia. Host membentuk menu bawaan berbahasa Inggris | Pemasangan lima menu Indonesia dan pengiriman aksi Edit perlu dibuktikan |
| ui/window/caps.blood 22, mac/ui_abi.h 11, mac/shell_mac.m 6584 | CAP_REDUCE_MOTION bernilai 65536. Mask UI_CAP_MAC_ALL 0x7FFF tidak memuat bit tersebut | Matikan gerak nonesensial secara default. Periksa perubahan pengaturan dan laporkan keterbatasan deteksi |
| ui/view.blood 2944 sampai 2981, app.blood 103, mac/a11y_mac.m 146 sampai 208 | Field bisa mendahului View.key. Cmds.focus dan pemetaan seleksi tersedia | Uji prioritas §5.4, aksi tunggal dan pembacaan perubahan pohon oleh VoiceOver |
| share/skill/std.sig 5337 sampai 5353 di toolchain | std.sys.AtomicFile memuat create, temp_path, write_all, abort dan commit_durable_staged | Validasi direktori, batas rename dan kegagalan SyncDir pada S09 |

**Usulan desain**. Nomor urut, gerbang keluar, bentuk penyimpanan dan pilihan loop merupakan keputusan perencanaan. Tidak ada build, prototype atau pengukuran yang dijalankan. Nama konsep internal di spesifikasi berikut tidak menyatakan API Blood.

## References

**Project sources**

- [Blood Workspace Shell PRD v1.1](../../../plan/workpaces.md) §3, 3.1, 4.3, 5.4, 7.5 dan §9.
- Blood 0.0.23, paket `ui`, `ui.app` dan `std.sig` lokal yang dirinci di atas.

**Practices & standards**

- Validasi kemampuan host dengan percobaan kecil.

**Links**

- [Apple · NSWindow.screen](https://developer.apple.com/documentation/appkit/nswindow/screen) · Layar yang memuat sebagian besar jendela dapat tidak tersedia saat jendela sepenuhnya di luar layar.
- [Apple · NSScreen.visibleFrame](https://developer.apple.com/documentation/appkit/nsscreen/visibleframe) · Periksa kembali area terlihat saat konfigurasi berubah, termasuk ruang Dock dan menu.

Rujukan Apple memberi konteks macOS. Dukungan Blood Native UI tetap memerlukan pembuktian G00b pada S16.

## Revisi build-first

Status percobaan awal bersifat historis. S01 menilai pin dan jalur minimum G00a. Kewajiban host lengkap beserta keputusan API dan versi macOS final dipindahkan ke G00b di S16.
