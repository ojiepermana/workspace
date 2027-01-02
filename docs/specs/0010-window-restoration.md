# 0010. Pemulihan jendela dan keluar aman

**Date**: 2026-12-31  
**Status**: Accepted

## Summary

Pulihkan posisi dan ukuran normal pada layar yang tersedia. Gabungkan simpan tertunda dengan prosedur keluar.

[S10](../scope/preferences.md#s10) · FEATURE · Tracer Bullet · Beta · [PRD v1.1](../../plan/workpaces.md) §4.2, 4.3, 7.5  
SH-01, SH-09, SH-14, SH-19

**Dependencies**

[S09](../scope/preferences.md#s09) ([0009](0009-local-preferences/index.md)), [S05](../scope/shell.md#s05) ([0005](0005-window-lifecycle.md)). Geometri normal dan izin menulis diketahui.

## Context

Perpindahan tidak selalu menghasilkan resize. Frame fullscreen dapat dilaporkan sebelum aplikasi keluar.

Penutupan melepas resource yang dibutuhkan dialog gagal simpan.

## Requirements

**User stories**

- Sebagai pengguna, saya ingin menemukan kontrol utama walau layar kedua sudah dilepas, serta menentukan nasib perubahan yang belum tersimpan.

**Acceptance criteria**

G06b · Gunakan dua peluncuran serta urutan monitor terkendali. Periksa frame, fullscreen, pemulihan, pilihan keyboard serta simpan. Semua regresi native lokal yang tersedia dan pemeriksaan build serta integrasi lokal tetap wajib. Gagal pada kewajiban lokal menghentikan scope ini. Keadaan akhir produk berikut diukur lengkap di S16 G00b.

Pindah tanpa resize dan perubahan monitor aman. Gagal simpan menawarkan dua pilihan sebelum sesi dilepas sekali. Kedua pilihan dapat dicapai dengan keyboard setelah Cmd+Q dari kondisi minimize.

Kriteria lintas tahap di bawah diuji sejauh jalurnya tersedia. Bukti penuh mengikuti §10.

| ID | Build | Kriteria lulus PRD §9 |
| --- | --- | --- |
| AC-03 | R | Pada pembukaan pertama, posisi baru dan pilihan bilah status pulih. Pada pembukaan kedua, ukuran normal baru juga pulih. Keduanya menampilkan Beranda tanpa panel lama. |
| AC-20 | U | Perubahan sesi bertahan, pesan terlihat, berkas lama valid. Setelah berhasil, pesan hilang dan preferensi pulih. Jalur keluar mengikuti §7.5. |
| AC-21 | R | Ukuran normal terakhir dipertahankan atau disesuaikan agar muat. Judul, kontrol macOS, + dan Pengaturan terjangkau. |
| AC-22 | R/U | Selama proses hidup hanya ada satu jendela dan konteks tetap ada. Setiap jalur keluar melepaskan sesi sekali. Peluncuran baru mulai dari Beranda. |
| AC-24 | U | Nol sesi, referensi fokus sesi dan langganan per sesi. Jumlah pelepasan sama dengan jumlah sesi yang dibuat, tanpa pelepasan ganda saat keluar. |

## Options considered

### Option 1: Frame normal terakhir dan flush sebelum pelepasan

Perbarui sampel normal saat stabil, satukan penulisan beruntun dan tahan terminasi. (basis: PRD §4.2, 4.3, 7.5 dan Penggabungan event dan flush tertunda)

**Pros**

- Mencegah frame fullscreen tersimpan dan menjaga retry.

**Cons**

- Perlu penanda transisi host yang akurat.

### Option 2: Sampel berkala saat jendela terlihat

Periksa posisi pada interval dan ambil sampel akhir saat diminta keluar. (basis: alternatif desain untuk PRD §4.2, 4.3, 7.5)

**Pros**

- Berguna bila event pindah tidak tersedia.

**Cons**

- Meningkatkan biaya idle dan rawan melewatkan perpindahan terakhir.

## Decision

**Chosen option**: Option 1: Frame normal terakhir dan flush sebelum pelepasan. (basis: PRD §4.2, 4.3, 7.5, Apple NSWindow.screen, Apple NSScreen.visibleFrame)

Shell membaca frame, Preferences memvalidasi dan menyimpannya. Satu prosedur keluar memegang keputusan akhir. Sinyal native mengikuti adapter G00a dan pengukuran lokal S05.

## Rationale

Sampel pada perubahan ditambah pemeriksaan sebelum fullscreen dan keluar menjaga ketepatan tanpa polling kontinu. Alternatif hanya dapat dipakai setelah pengukuran idle.

## Feature design

**Data model sketch**

normalFrame berupa origin frame layar dan dimensi frame luar normal dalam pt. Adapter geometri S05 yang diuji lokal menerjemahkan ukuran konten dan dekorasi secara konsisten. Flag transisi fullscreen, satu timer penggabung dan penanda permintaan keluar dimiliki shell.

**State transitions**

Pada launch, perubahan monitor dan wake validasi ulang frame terhadap work area saat ini. Gabungkan move dan resize setelah tenang, usulan 300 ms. Toggle langsung dapat membawa frame terbaru. Hentikan timer saat flush. Gunakan sampel normal terakhir saat fullscreen.

**Key invariants**

Pilih layar dengan irisan area kerja terbesar yang valid. Bila layar asal hilang tanpa irisan, pilih layar utama yang tersedia dan pusatkan. Jepit ukuran pada rentang minimum efektif sampai area tersedia, lalu jepit origin agar seluruh bingkai terjangkau. Minimum efektif tiap sumbu adalah nilai lebih kecil antara minimum usulan dan area kerja. Hormati skala dan inset aman, jangan kalikan pt dua kali. Jika metrik belum ada, pakai penempatan aman sistem, ulangi saat metrik kembali dan jangan menimpa frame sah.

**Security model**

Seluruh penulisan melewati izin 0009. Mode terlindung atau sementara tidak memicu penulisan saat quit. Sesudah QuitRequested hanya proses simpan, pemulihan visibilitas dan fokus modal, keputusan pengguna serta pelepasan akhir yang boleh berjalan.

**Urutan keluar**

Hentikan penerimaan pekerjaan baru dan batalkan pengiriman input konten. Finalkan frame normal bila bisa. Flush perubahan tertunda yang boleh ditulis. Jika gagal, terapkan RC1 dari [0005](0005-window-lifecycle.md) untuk memulihkan jendela yang sama. Pertahankan semua sesi dan tawarkan Coba Lagi atau Keluar Tanpa Menyimpan. Coba Lagi mengubah `AwaitChoice` menjadi `Flushing` sekali, menonaktifkan pemicu ganda selama penulisan. Bila gagal lagi, kembalikan `AwaitChoice` dan fokus modal. Keluar Tanpa Menyimpan menghentikan retry tanpa mempromosikan berkas yang belum terkonfirmasi. Keberhasilan atau pilihan melewati simpan membawa proses ke Releasing tepat sekali. Hentikan langganan, batalkan pekerjaan tertunda, lepaskan semua sesi melalui ContentHost, hapus fokus dan aksi, tutup jendela lalu terminasi. Proses berikut memulai Home.

**API surface**

| Aksi internal | Masukan | Hasil | Jika gagal |
| --- | --- | --- | --- |
| Restore | Frame opsional, daftar work area dan skala | Frame normal tervalidasi | Pusatkan atau tunda jika metrik hilang |
| Record | Event gerak, resize atau fullscreen | Frame kandidat dan timer tunggal | Tolak sampel nonnormal |
| FlushExit | Dirty, izin dan keputusan pengguna | AwaitChoice atau Releasing | Satu modal tetap menerima retry |

**Value sourcing**

| Aksi | Nilai keluaran | Sumber |
| --- | --- | --- |
| Pilih layar | Batas dan origin | Frame 0009, area terlihat, inset dan skala host |
| Gabung | Deadline tunggal | Waktu perubahan normal terakhir dan interval tenang |
| Akhiri | Keputusan pelepasan | Hasil commit atau pilihan eksplisit pada modal |

**Critical test scenarios**

- AC-03 · R pindah tanpa resize lalu buka ulang. Ubah ukuran dan ulangi. Verifikasi status dan Home dua kali.
- AC-21 · R keluar saat fullscreen pada monitor kedua kemudian lepaskan monitor. Ulangi ketika hidup dan saat wake, termasuk area lebih kecil dari minimum.
- AC-20, AC-22, AC-24 · Ketiga jalur keluar, gagal dua kali lalu sukses atau lewati. Mulai juga dari minimize lalu Cmd+Q. Periksa identitas jendela dan keterjangkauan kedua pilihan melalui keyboard sebelum dan sesudah Dock. Penghitung release tidak bertambah sebelum keputusan.

## Build plan

Tiap tugas membuktikan kontrak dengan event terkendali dan regresi host lokal yang tersedia. Beri label terhalang pada kasus fisik yang belum dapat dijalankan. Pemilik S16 mengukur perilaku produk pada matriks lengkap G00b.

T1 memerlukan prasyarat di atas. Tiap langkah berikut memakai hasil langkah sebelumnya. Setelah perubahan, ulangi uji tahap terdampak.

1. **T1** · Sambungkan frame normal dan validator layar ke startup. Uji koordinat negatif, skala berbeda dan layar hilang (AC-03, AC-21)
2. **T2** · Sambungkan move tanpa resize dan penggabungan timer. Rekam jumlah write dan jalankan dua relaunch serta skenario fullscreen (AC-03, AC-21)
3. **T3** · Pasang flush pada prosedur 0005. Uji kedua pilihan setelah minimize dan Cmd+Q, Dock saat menunggu, retry berulang, permintaan ganda dan mode sementara (AC-20, AC-22)
4. **T4** · Periksa urutan berhenti, pelepasan dan terminasi dengan penghitung kosong. Siapkan pengulangan dengan sesi U pada S15 (AC-20, AC-22, AC-24)

## Consequences

**Positive**

- Posisi dan konteks bertahan pada gangguan layar.

**Negative / tradeoffs**

- Akurasi pemulihan bergantung pada ketersediaan metrik host dan deteksi fullscreen.

## Follow-up

- [ ] Kalibrasi interval setelah pengukuran write dan ulangi kegagalan dengan sesi hidup di S15.

## References

**Project sources**

- [Blood Workspace Shell PRD v1.1](../../plan/workpaces.md) §4.2, 4.3, 7.5 dan §9.

**Practices & standards**

- Penggabungan event dan flush tertunda.

**Links**

- [Apple · NSWindow.screen](https://developer.apple.com/documentation/appkit/nswindow/screen) · Layar yang memuat sebagian besar jendela dapat tidak tersedia saat jendela sepenuhnya di luar layar.
- [Apple · NSScreen.visibleFrame](https://developer.apple.com/documentation/appkit/nsscreen/visibleframe) · Periksa kembali area terlihat saat konfigurasi berubah, termasuk ruang Dock dan menu.

Rujukan Apple memberi konteks macOS. Dukungan Blood Native UI tetap memerlukan pembuktian G00b pada S16.

## Batas adapter sementara

S01 membuktikan runner dan keputusan simpan pada satu host. Di S02 sampai S15 gunakan kebijakan sementara G00a, pertahankan gate lokal dan pengujian fitur terkait. Pemilik scope menyimpan kontrak host yang sempit, outlet event tunggal, tes lokal serta jejak kegagalan. Kegagalan menahan jalur yang terdampak. Isolasi perubahan di adapter Blood UI, kembalikan pin dan implementasi terakhir yang terbukti tanpa merusak profil, dan usulkan perbaikan pada Blood UI. S16 G00b menguji ulang pada shell terintegrasi sebelum G09c. API akhir dan minimum macOS memerlukan bukti tersebut.

## Bukti lokal G06b

Uji frame sintetis dua skala, drag tanpa resize, pelepasan layar, fullscreen, wake dan buka kembali. Periksa berkas dan keputusan simpan pada dua proses lokal. Jalankan build, integrasi, kontrol negatif dan regresi native yang tersedia sekarang. Hasil lokal wajib gagal menahan gate ini sampai diperbaiki dan diulang. Skenario fisik lintas host yang belum tersedia masuk register S16 bersama pemilik, batas dan artefak lokal. Pengujian menu pada produk terintegrasi, dua layar, sleep alami dan keluaran VoiceOver lengkap menjadi bukti G00b sebelum G09c. Kriteria perilaku produk berlaku utuh. Event terkendali hanya membuktikan kontrak setempat.
