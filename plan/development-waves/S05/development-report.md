# Verifikasi pengembangan S05

Basis main `de9057dbf7b28475a8620949d7616d3c5729d45b`, tree app S04 `41a29a40499fc905bd31ccb42f2a50fa7f102a60`. G02 sudah lulus. Desain [0005](../../../docs/specs/0005-window-lifecycle.md) tercentang di [scope](../../../docs/scope/shell.md#s05). T1 sampai T4 memakai satu perubahan terpadu karena callback, pemilik state, kontrol modal dan adapter harus dikompilasi bersama.

Leader menulis Blood di utas utama dengan panduan develop dan test. S05-dev01 memeriksa pin dan staging kedua profil dalam sesi anak Codex. S05-debug01 mereproduksi [BUG-001](bugs/BUG-001.md) di salinan. Semua memakai gpt-6.3-astra high sesuai metadata host. Tidak ada penulisan worker ke sumber checkout. Leader menilai runtime dengan check verify. CLT terpasang, macOS arm64, Blood 0.0.23 d1b78d0b dan ui.app dari lock G00a.

| Bagian | Harapan dan pengamatan | Perintah dan exit |
| --- | --- | --- |
| T1 AC-01, AC-22 | Satu slot MAIN dan handle tetap pada permintaan berulang. Handle 0 menghentikan bootstrap. Peluncuran baru memakai Navigator baru | sh app/build.sh R --test dan U --test, 0 |
| T2 AC-19, AC-22 | Blur hanya menolak input. Hide, minimize dan sleep terkontrol memberi satu Suspend, wake menunggu layar sah lalu satu Activate. Event ditolak tanpa Dispatch. Regresi S04 penggantian kontrol di balik panel masuk suite tetap | [Tes siklus](../../../app/tests/lifecycle_tests.blood) dan [sesi](../../../app/tests/sessions_tests.blood), dua profil 49/49, 0 |
| T3 AC-03, AC-21 | Dua sampel stabil menerima gerakan murni dan skala baru. Ukuran fullscreen, sampel transisi dan area di luar layar tidak menimpa frame terakhir | Tes R dan U yang sama, 0 |
| T4 AC-20, AC-22 | Close dan quit memakai event host headless EV_QUIT dengan mods 0 dan 1. Cmd+W melalui input Scene. Tiap jalur flush sekali. Sesi dilepas sekali. Tanpa sesi slot tetap ditutup. Saat gagal, hanya dua pilihan modal terpasang. Tab, Shift+Tab, Enter dan Spasi berjalan setelah pemulihan fokus. Reopen mempertahankan pilihan kedua | Runner headless kedua profil, 0 |
| G01b dan G02 | Check, lock frozen, tes, peta 126 baris, 8 paket, 10 relasi dan 14 pustaka per target. Kontrol menyimpang ditolak dan kontrol timeout 0, 2, 7, 124 sesuai harapan | sh app/check.sh, 0. git diff --check, 0 |
| Native lokal | Empat peluncuran bergantian di HOME sementara. Tiap PID satu jendela 1100 × 700, penutupan via terminate berhasil dan profil tetap terpisah | sh app/build.sh R lalu U dan sh app/smoke.sh "$R" "$U", 0. PID 83923, 83974, 84030, 84054 |

Sebelum integrasi, dua koreksi kompilasi mengganti nama lokal fail dan memperjelas hasil callback bertipe unit. Tes awal 44/44 melewatkan lima kasus urutan event. Perbaikan dan hasil pengulangan ada di BUG-001. U saja membaca WORKSPACE_FAIL_FIRST_FLUSH=1 untuk menguji pilihan sebelum S10. R belum memiliki data kotor yang perlu ditulis.

## Batas dan usulan untuk S16

Varian pengamat sementara dari smoke.sh menunggu finishedLaunching, meminta hide pada NSRunningApplication milik PID itu lalu memeriksa kCGWindowNumber melalui CGWindowListCopyWindowInfo. Dua percobaan berbasis nilai balik hide dan properti hidden keluar 1. hide melaporkan false. Pengamatan langsung mendapati jendela keluar dari daftar onscreen lalu kembali dengan nomor sama setelah unhide dan aktivasi, exit 0 pada R/U/R/U, nomor 34793, 34794, 34795, 34796. Hasil ini hanya membuktikan perubahan daftar onscreen. Izin AX pengamat tidak aktif. Tidak ada input global atau perubahan izin.

WindowInfo hanya memuat ukuran, skala dan fokus. Runner tidak meneruskan EV_REOPEN sebagai callback. macOS menangani pembukaan ulang default. Pin dapat mengirim semua jalur keluar melalui on_close. Pengambilan origin dilakukan per putaran dan klasifikasi fullscreen masih berbasis ukuran. Usulan untuk Blood UI adalah notifikasi reopen, pergeseran origin, visibilitas, minimize, sleep, wake dan transisi fullscreen eksplisit, serta konfirmasi pemulihan fokus. Pertahankan satu pemilik event dan hindari poll ganda.

S16 memegang bukti fisik yang tertahan untuk Dock, pengiriman input tersembunyi, minimize, tidur sistem, dua layar dan fokus modal native lengkap. Ulangi V2 sampai V4 pada produk sesuai [protokol](../../../docs/specs/0001-technical-feasibility/verify.md). S10 memegang penyesuaian dan simpan geometri. S12 menguji penyedia nyata. Bila terjadi regresi, tahan gerbang terdampak dan bandingkan sumber di salinan basis G02 tanpa mengganti pin atau profil aktif.

## Perbaikan setelah review 01

[S05-review01](review-report.md) menahan kandidat 0a25346. Dua sesi debugger Astra high pada salinan sementara mereproduksi [BUG-002](bugs/BUG-002.md) dan [BUG-003](bugs/BUG-003.md). Leader menambahkan sinyal host eksplisit, konfirmasi pemulihan melalui sampel setelah penerimaan permintaan, dan penjagaan fokus di Scene. Tiga urutan di tes lama kini berjalan lewat enam putaran pada kedua keputusan. Sinyal tepat untuk hide, minimize dan sleep tetap masukan terkendali sampai Blood UI meneruskannya. U lulus 51/51 melalui sh app/build.sh U --test. Build native R dan U baru serta sh app/smoke.sh "$R" "$U" keluar 0, satu jendela 1100 × 700 pada masing masing PID 560, 628, 1554 dan 1647. Bukti penutupan akhir menilai revisi baru.
