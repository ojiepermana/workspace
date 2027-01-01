# 0005. Siklus jendela tunggal

**Date**: 2026-12-31  
**Status**: Accepted

## Summary

Hubungkan satu jendela native dengan perintah proses, geometri normal dan izin input. Penyimpanan menyusul.

[S05](../scope/shell.md#s05) · FEATURE · Tracer Bullet · Beta · [PRD v1.1](../../plan/workpaces.md) §3.1, 4.3, 5.1, 7.5  
SH-01, SH-06, SH-09, SH-17

**Dependencies**

[S04](../scope/foundation.md#s04) ([0004](0004-shell-domain-contracts/index.md)). Model proses dan exit, jalur host teruji.

## Context

§4.3 membedakan proses hidup, jendela terlihat dan jendela aktif. Sinyal tutup dapat muncul beberapa kali.

Geometri normal dibutuhkan sesudah perubahan monitor atau fullscreen. Jendela tetap harus bisa ditutup ketika tidak ada sesi.

## Requirements

**User stories**

- Sebagai pengguna Mac, saya ingin kembali lewat Dock ke pekerjaan yang sama dan mengakhiri proses lewat salah satu dari tiga jalur keluar.

**Acceptance criteria**

G03 · Kirim rangkaian terkendali hide, sleep, wake, reopen dan pemulihan modal ke reducer serta adapter. Periksa input terhalang ketika konteks tidak aktif, satu pelepasan dan tiga jalur keluar. Semua regresi native lokal yang tersedia dan pemeriksaan build serta integrasi lokal tetap wajib. Gagal pada kewajiban lokal menghentikan scope ini. Keadaan akhir produk berikut diukur lengkap di S16 G00b.

Buka ulang, Dock, hide, minimize, fullscreen, sleep dan wake menjaga konteks. Ketiga aksi keluar melalui satu prosedur. Saat keluar menunggu keputusan, Dock dapat memfokuskan modal di jendela yang sama.

Kriteria lintas tahap di bawah diuji sejauh jalurnya tersedia. Bukti penuh mengikuti §10.

| ID | Build | Kriteria lulus PRD §9 |
| --- | --- | --- |
| AC-01 | R | Satu jendela, Beranda kosong, nol ikon aplikasi. + dan roda gigi tersedia di MiniDock. |
| AC-03 | R | Pada pembukaan pertama, posisi baru dan pilihan bilah status pulih. Pada pembukaan kedua, ukuran normal baru juga pulih. Keduanya menampilkan Beranda tanpa panel lama. |
| AC-19 | U | Hanya tujuan terlihat yang merespons. Setiap event diproses satu kali. Nilai A tidak berubah dan penghitung kerja visual A tidak bertambah. |
| AC-20 | U | Perubahan sesi bertahan, pesan terlihat, berkas lama valid. Setelah berhasil, pesan hilang dan preferensi pulih. Jalur keluar mengikuti §7.5. |
| AC-21 | R | Ukuran normal terakhir dipertahankan atau disesuaikan agar muat. Judul, kontrol macOS, + dan Pengaturan terjangkau. |
| AC-22 | R/U | Selama proses hidup hanya ada satu jendela dan konteks tetap ada. Setiap jalur keluar melepaskan sesi sekali. Peluncuran baru mulai dari Beranda. |

## Options considered

### Option 1: Satu pengendali proses dan satu identitas jendela

Teruskan semua intent siklus hidup ke pemilik shell. (basis: PRD §3.1, 4.3, 5.1, 7.5 dan Penutupan idempoten)

**Pros**

- Duplikasi sinyal dapat ditahan di satu titik.

**Cons**

- Memerlukan pemisahan visibilitas, fokus dan state proses.

### Option 2: Pengendali per sumber event

Setiap sinyal native mengelola tindakannya dan meneruskan perubahan ke state pusat. (basis: alternatif desain untuk PRD §3.1, 4.3, 5.1, 7.5)

**Pros**

- Lebih sedikit pemetaan untuk aksi sederhana.

**Cons**

- Sulit menghindari penutupan ganda saat notifikasi tumpang tindih.

## Decision

**Chosen option**: Option 1: Satu pengendali proses dan satu identitas jendela. (basis: PRD §3.1, 4.3, 5.1, 7.5, Apple NSWindow.screen, Apple NSScreen.visibleFrame)

Pertahankan satu identitas jendela selama proses. Jalur API mengikuti adapter sementara G00a yang diuji lokal di S05. Shell mengendalikan penutupan sampai keputusan simpan selesai.

## Rationale

AC-22 mengukur identitas jendela dan jumlah pelepasan. Satu titik masuk menjaga konteks saat proses masih hidup.

## Feature design

**Data model sketch**

Proses memiliki satu handle jendela opsional selama startup dan teardown, satu frame normal terakhir opsional, flag fullscreen, visible, minimized, awake dan focused, serta focus key logis 0004.

**State transitions**

Starting → Running → QuitRequested → Flushing → Releasing → Ended. Dari Flushing yang gagal masuk AwaitChoice sesuai 0010. Selama Running, hide dan minimize menutup izin visual dan input. Kehilangan fokus saja menutup izin input. Sleep menghentikan kerja visual. Dock atau peluncuran ulang meminta tampil, pulih dan fokus pada handle sama. Wake memvalidasi layar dahulu lalu memulihkan fokus bila aktif.

**Key invariants**

Pekerjaan visual reguler hanya ketika terlihat, terjaga dan tidak diminimalkan. Input tambahan mensyaratkan fokus jendela dan tujuan efektif. Pertahankan nilai dan tujuan saat tidak aktif. Red, Cmd+W dan Cmd+Q masuk satu QuitRequested. Selama keluar, abaikan permintaan keluar ganda. Abaikan reopen kecuali untuk menampilkan kembali modal `AwaitChoice`. Kegagalan membuat jendela dicatat lalu akhiri bootstrap dengan bersih.

**Security model**

Hanya shell menerima event native. Bersihkan subscription jendela dan cegah callback setelah pelepasan. Jangan merekam nilai field.

### RC1 · Fokus saat aplikasi menunggu keputusan

Bila flush gagal, shell masuk `AwaitChoice`. Tampilkan kembali aplikasi, pulihkan jendela dari minimize, validasi area kerja dan fokuskan modal pada handle yang sudah ada. Setelah jendela aktif, fokus awal berada pada Coba Lagi. Hanya modal yang menerima input, termasuk Tab, Shift+Tab, Enter dan Spasi. Tujuan di baliknya tetap dijeda.

Saat menunggu, Dock atau reopen hanya menampilkan dan memfokuskan modal yang sama. Jangan membuka proses keluar kedua, menambahkan jendela, mengaktifkan sesi atau memulai simpan otomatis. Bila host belum mengonfirmasi visibilitas atau fokus, pertahankan keputusan tertunda dan ulangi pemulihan pada aktivasi atau wake. Jangan pernah menyimpulkan pengguna memilih keluar. Ketidakmampuan memulihkan modal menahan G03 dan G00b di S16.

**Geometri**

Selama Running ambil posisi saat pindah meski ukuran tetap, skala dan ukuran pada resize serta saat transisi monitor. Simpan sampel terakhir yang stabil sebelum masuk fullscreen. Bekukan selama transisi dan fullscreen hingga normal stabil kembali. Kendali resize, drag dan traffic lights tetap native. S10 memiliki penyesuaian dan penyimpanan.

**API surface**

| Aksi internal | Masukan | Hasil | Jika gagal |
| --- | --- | --- | --- |
| Start atau Reopen | Permintaan proses atau Dock | Handle tunggal dan permintaan fokus | Gagal buka awal berakhir dengan error jendela, jangan buat loop retry |
| VisibilityChanged | Flag host dan layar | Izin visual, input dan fokus | Status belum pasti menahan input sampai konfirmasi |
| Reopen saat AwaitChoice | Dock, aktivasi atau wake dan handle asal | Modal terlihat dan berfokus | Pertahankan sesi sampai ada keputusan |
| QuitRequested | Sumber event native | Satu permintaan flush | Tunggu pilihan pada kegagalan dan tolak duplikat |

**Value sourcing**

| Aksi | Nilai keluaran | Sumber |
| --- | --- | --- |
| Pulihkan | Tujuan dan focus key | State Navigator terakhir serta kelayakan kontrol |
| Amati posisi | Frame normal pt | Pengukuran lokal S05 dan pengulangan G00b pada frame normal stabil |
| Tutup | Jumlah release | Catatan transisi Releasing dan hitungan sesi ContentHost |

**Critical test scenarios**

- AC-01, AC-22 · Catat handle dan jumlah jendela saat dibuka berulang, minimize, Cmd+H, Dock, sleep dan wake. Ulangi tiga penutupan pada proses terpisah.
- AC-20, AC-22 · Simulasikan hasil flush gagal di U setelah minimize dan Cmd+Q. Pastikan fokus modal pulih tanpa klik, lalu ulangi lewat Dock. S10 menguji penulis nyata.
- AC-19, AC-21 · Kirim input saat fokus hilang, lalu masuk fullscreen dan ganti monitor. Bandingkan penghitung dan frame tersimpan.

## Build plan

Tiap tugas membuktikan kontrak dengan event terkendali dan regresi host lokal yang tersedia. Beri label terhalang pada kasus fisik yang belum dapat dijalankan. Pemilik S16 mengukur perilaku produk pada matriks lengkap G00b.

T1 memerlukan prasyarat di atas. Tiap langkah berikut memakai hasil langkah sebelumnya. Setelah perubahan, ulangi uji tahap terdampak.

1. **T1** · Hubungkan startup, reopen dan Dock ke jendela yang sama. Amati identitas dari dua permintaan buka (AC-01, AC-22)
2. **T2** · Pasang gerbang input serta visual. Uji hilang fokus, hide, minimize dan sleep secara terpisah (AC-19, AC-22)
3. **T3** · Tangkap posisi tanpa resize dan lindungi frame normal. Bandingkan urutan monitor dan fullscreen dengan bukti lokal dan ulangi di G00b (AC-03, AC-21)
4. **T4** · Hubungkan tiga pemicu keluar ke prosedur idempoten. Uji permintaan berulang termasuk ketika tanpa sesi dan periksa pemulihan modal RC1 serta bootstrap baru yang bersih (AC-20, AC-22)

## Consequences

**Positive**

- Jendela tetap dapat diuji tanpa MiniDock.

**Negative / tradeoffs**

- Perubahan yang dilaporkan terlambat oleh host membutuhkan pengujian langsung.

## Follow-up

- [ ] Pada S10 isi tahap Flushing yang memiliki perubahan tertunda. Ulangi AC-22 dengan sesi nyata di U pada S12.

## References

**Project sources**

- [Blood Workspace Shell PRD v1.1](../../plan/workpaces.md) §3.1, 4.3, 5.1, 7.5 dan §9.

**Practices & standards**

- Penutupan idempoten.

**Links**

- [Apple · NSWindow.screen](https://developer.apple.com/documentation/appkit/nswindow/screen) · Layar yang memuat sebagian besar jendela dapat tidak tersedia saat jendela sepenuhnya di luar layar.
- [Apple · NSScreen.visibleFrame](https://developer.apple.com/documentation/appkit/nsscreen/visibleframe) · Periksa kembali area terlihat saat konfigurasi berubah, termasuk ruang Dock dan menu.

Rujukan Apple memberi konteks macOS. Dukungan Blood Native UI tetap memerlukan pembuktian G00b pada S16.

## Batas adapter sementara

S01 membuktikan runner dan keputusan simpan pada satu host. Di S02 sampai S15 gunakan kebijakan sementara G00a, pertahankan gate lokal dan pengujian fitur terkait. Pemilik scope menyimpan kontrak host yang sempit, outlet event tunggal, tes lokal serta jejak kegagalan. Kegagalan menahan jalur yang terdampak. Isolasi perubahan di adapter Blood UI, kembalikan pin dan implementasi terakhir yang terbukti tanpa merusak profil, dan usulkan perbaikan pada Blood UI. S16 G00b menguji ulang pada shell terintegrasi sebelum G09c. API akhir dan minimum macOS memerlukan bukti tersebut.

## Bukti lokal G03

Replay event terkontrol ketika hide, minimize, sleep, wake dan reopen. Pertahankan satu handle, tahan input tersembunyi, periksa fokus dan urutan keluar. Uji ketiga pemicu dan kegagalan input terselubung pada kontrak. Jalankan build, integrasi, kontrol negatif dan regresi native yang tersedia sekarang. Hasil lokal wajib gagal menahan gate ini sampai diperbaiki dan diulang. Skenario fisik lintas host yang belum tersedia masuk register S16 bersama pemilik, batas dan artefak lokal. Pengujian menu pada produk terintegrasi, dua layar, sleep alami dan keluaran VoiceOver lengkap menjadi bukti G00b sebelum G09c. Kriteria perilaku produk berlaku utuh. Event terkendali hanya membuktikan kontrak setempat.
