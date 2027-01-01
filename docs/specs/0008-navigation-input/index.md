# 0008. Navigasi, menu dan fokus

**Date**: 2026-12-31  
**Status**: Proposed

## Summary

Lengkapi panel Pengaturan, menu lokal, prioritas input dan fokus. Perubahan bilah status berlaku langsung dalam sesi.

[S08](../../scope/shell.md#s08) · FEATURE · Tracer Bullet · Beta · [PRD v1.1](../../../plan/workpaces.md) §4.1, 4.2, 4.3, 4.4, 5.4, 7.1  
SH-01, SH-05, SH-06, SH-10, SH-15, SH-16, SH-18

**Dependencies**

[S07](../../scope/shell.md#s07) ([0007](../0007-empty-home.md)). Satu alur pulang yang berfungsi.

## Requirements

**User stories**

- Sebagai pengguna keyboard, saya ingin membuka Pengaturan dari mana pun, mengganti panel dan kembali tanpa kehilangan tujuan atau fokus.

**Acceptance criteria**

G05 · Uji implementasi lima deklarasi menu, Edit, pemilik perintah dan urutan fokus lewat fixture instrumen dan adapter. V5 masih gagal pada pin. Bila pemasangan host belum tersedia, isolasi keterbatasan, usulkan perbaikan, buktikan semantik lokal dan catat kasus terblokir untuk S16. Semua regresi native lokal yang tersedia dan pemeriksaan build serta integrasi lokal tetap wajib. Gagal pada kewajiban lokal menghentikan scope ini. Keadaan akhir produk berikut diukur lengkap di S16 G00b.

Satu panel dapat diganti dan ditutup sekali. Menu dan pintasan menjalankan aksi yang sama. Kontrol tersembunyi tidak menerima input. Aktivasi yang berasal dari pendaftaran lama tidak dapat membuka kembali ID yang sama.

Kriteria lintas tahap di bawah diuji sejauh jalurnya tersedia. Bukti penuh mengikuti §10.

| ID | Build | Kriteria lulus PRD §9 |
| --- | --- | --- |
| AC-02 | R/U | Pesan sama, daftar tetap, fokus kembali ke pemicu yang benar. Tidak ada akses jaringan. |
| AC-03 | R | Pada pembukaan pertama, posisi baru dan pilihan bilah status pulih. Pada pembukaan kedua, ukuran normal baru juga pulih. Keduanya menampilkan Beranda tanpa panel lama. |
| AC-05 | U | Pemilihan ulang tidak mereset nilai. B pulih setelah panel ditutup. Nilai A tetap, hanya A yang aktif pada akhir uji. |
| AC-07 | U | Kasus pertama langsung ke Beranda. Kasus kedua mempertahankan panel sampai ditutup. Keduanya melepas sesi dan fokus lama. |
| AC-13 | U | SessionId baru, nilai awal bersih, event lama diabaikan. |
| AC-17 | U | Satu panel, satu tujuan kembali, satu Esc. Fokus pulih atau menuju kontrol pengganti yang valid. |
| AC-19 | U | Hanya tujuan terlihat yang merespons. Setiap event diproses satu kali. Nilai A tidak berubah dan penghitung kerja visual A tidak bertambah. |
| AC-22 | R/U | Selama proses hidup hanya ada satu jendela dan konteks tetap ada. Setiap jalur keluar melepaskan sesi sekali. Peluncuran baru mulai dari Beranda. |
| AC-26 | R/U | Nama, peran, pilihan dan error terbaca. Fokus terlihat, urutan dua arah benar dan tampilan tersembunyi tidak terjangkau. |
| AC-28 | U | Tidak ada ruang kosong bekas sidebar atau inspector, aksi usang, teks status lama, atau fokus tersisa. Konteks yang dipulihkan benar. |

## Decision

**Chosen option**: Option 1: Satu Navigator dan satu perute input. (basis: PRD §4.1, 4.2, 4.3, 4.4, 5.4, 7.1)

Navigator memiliki tujuan dan asal, shell memiliki menu dan fokus fisik. ContentHost membatasi penerima konten. Satu intent diproses sekali pada loop 0004.

## Rationale

[Alasan dan pilihan yang dipertimbangkan](rationale.md).

## Feature design

**Data model sketch**

Primary wajib, panel dan pasangan asal opsional. FocusKey logis mengikuti 0004. Setiap aksi membawa sumber UI, menu atau keyboard. RC2 mengikuti [kontrak identitas](../0004-shell-domain-contracts/index.md). Aktivasi ikon menyertakan generation saat event dibuat. Periksa sebelum mutasi Navigator. Aksi penyedia diteruskan hanya kepada ContentHost untuk pemeriksaan pemasangan. Tombol yang sama berbagi satu intent.

**State transitions**

Buka panel pertama menyimpan primary dan fokus pemicu, atau fokus aktif untuk shortcut. Ganti jenis panel tanpa mengubah asal. Mengulang panel yang sama tidak mengubah apa pun. Tutup menghapus panel dan asal setelah validasi. Pilih aplikasi sah atau Beranda dari rel/menu saat panel terbuka membuang asal. Pemilihan ulang tujuan aktif tanpa panel tidak membuka ulang sesi.

**Key invariants**

Urutan input adalah perintah macOS yang dicadangkan → modal shell bila ada → panel → perintah global Workspace → kontrol berfokus → perintah tampilan aktif → bawaan. Hanya event yang belum dikonsumsi boleh lanjut. Hindari mengikat ulang perintah yang sudah diproses menu. Jika field mendahului global pada host, sisihkan chord global di jalur yang dibuktikan secara lokal di S08 dan uji pengiriman ganda.

**Security model**

Tidak ada shortcut lintas proses. Cabut hit test, penangkapan pointer, binding, urutan Tab dan node aksesibilitas tujuan tersembunyi. Periksa ulang kepemilikan sebelum dispatch.

### Menu dan fokus

- Workspace memuat Pengaturan (Cmd+,), Sembunyikan (Cmd+H) dan Keluar (Cmd+Q). Roda gigi memakai aksi Pengaturan yang sama. Toggle “Tampilkan bilah status” mengubah state segera, default aktif. S09 menambahkan simpan.
- Edit mengikuti kontrol berfokus, termasuk potong, salin, tempel, urung dan pilih semua sesuai kemampuan. Nonaktifkan aksi yang tidak berlaku. Pengetikan dan Spasi pada field tetap mengedit.
- Tampilan memuat Beranda dan visibilitas bilah status. Jendela menyediakan kontrol jendela termasuk perkecil, fullscreen dan tutup (Cmd+W). Bantuan menjelaskan shell dan batas pemasangan secara lokal. Hanya aksi yang tersedia.
- Tab dan Shift+Tab mengikuti urutan visual kontrol terlihat yang aktif, dari rel ke toolbar, konten dan aksi pesan, lalu berputar. Enter atau Spasi mengaktifkan tombol berfokus. Esc menutup satu panel. Tanpa panel, Esc tidak mengubah primary.
- Saat masuk panel, fokus awal pada Kembali untuk AddApps dan toggle untuk Settings. Saat pulang, coba pemicu atau fokus lama, lalu kontrol utama tujuan sah, lalu +. Kehilangan fokus ikon nonaktif mengikuti 0011. Fokus logis pada rel tetap berbeda dari penanda pilihan. VoiceOver membacakan nama, peran, status dipilih dan error.
- Jika App asal dihapus sah, bebaskan sesinya, pertahankan panel dan ubah primary serta asal menjadi Home tanpa kunci sesi. Penambahan ulang tidak mengembalikan asal. Saat panel aktif, hanya kontrol panel ditandai dan hanya panel menerima input konten.

**API surface**

| Aksi internal | Masukan | Hasil | Jika gagal |
| --- | --- | --- | --- |
| Navigate | Home atau pasangan AppId dan generation asal | Primary dan selectionSeq setelah validasi | Bila pasangan usang, panel, fokus dan pilihan tetap |
| Present atau Dismiss | Jenis panel, pemicu dan fokus opsional | Panel dan asal tervalidasi | Jika asal hilang gunakan Home |
| RouteInput | Event host, pemilik dan status konsumsi | Maksimal satu aksi | Target hilang membatalkan pengiriman |
| ToggleStatus | Boolean dari kontrol atau kebalikan nilai saat ini | Proyeksi baru | Kegagalan simpan ditangani 0009 |

**Value sourcing**

| Aksi | Nilai keluaran | Sumber |
| --- | --- | --- |
| Pilih | Indikator aktif dan fokus | Panel efektif atau primary, focus key tersimpan dan urutan kontrol tersedia |
| Menu | Label, shortcut dan enabled | Kamus 0006, aksi terlihat, kemampuan kontrol berfokus dan state proses |
| Tutup panel | Judul dan susunan terbaru | Asal sah, snapshot terakhir dan kontribusi sesi yang masih hidup |

**Critical test scenarios**

- AC-02, AC-17 · Jalankan tujuh baris §4.4 termasuk Cmd+, berulang. S08 menguji tanpa entri serta transisi murni. Ulangi dengan sesi pada S12.
- AC-13, AC-19 · Antrekan klik dan aktivasi keyboard A secara terpisah. Hapus lalu daftarkan ulang A tanpa mengaktifkannya. Kirim event lama saat B atau panel aktif. Pastikan tidak ada perubahan selectionSeq, fokus, tujuan atau jumlah create. Uji juga binding baru.
- AC-05, AC-07, AC-19 · Pilih B dari panel, hapus asal dan tambahkan kembali. Esc tidak menghidupkan A. Ketikan tidak mencapai A.
- AC-26, AC-28 · Bandingkan aksi menu dan shortcut pada field, tombol, panel dan modal. Periksa jumlah aksi dan pohon VoiceOver.

## Build plan

Tiap tugas membuktikan kontrak dengan event terkendali dan regresi host lokal yang tersedia. Beri label terhalang pada kasus fisik yang belum dapat dijalankan. Pemilik S16 mengukur perilaku produk pada matriks lengkap G00b.

T1 memerlukan prasyarat di atas. Tiap langkah berikut memakai hasil langkah sebelumnya. Setelah perubahan, ulangi uji tahap terdampak.

1. **T1** · Hubungkan roda gigi, Cmd+, dan menu ke Settings dan toggle. Uji penggantian panel dari dua pemicu AddApps (AC-02, AC-03, AC-17)
2. **T2** · Lengkapi tabel transisi §4.4 dengan kasus hilang dan ditambahkan ulang. Uji RC2 dengan intent yang ditahan. Bandingkan tujuan, fokus, penanda dan urutan pilihan (AC-05, AC-07, AC-13, AC-17, AC-28)
3. **T3** · Implementasikan lima definisi menu dan routing lokal. Uji hide, keluar, Edit, Bantuan luring dan pintasan berulang. Verifikasi instalasi host target kembali di G00b (AC-02, AC-19, AC-22, AC-26)
4. **T4** · Terapkan gerbang input serta pemulihan fokus. Rekam satu aksi maksimum per event dan hilangnya node lama pada dua arah Tab (AC-17, AC-19, AC-26, AC-28)

## Consequences

**Positive**

- Navigasi tidak bergantung pada identitas bisnis.

**Negative / tradeoffs**

- Perilaku bawaan field perlu diuji saat binding berubah.

## Follow-up

- [ ] Ulangi matriks §4.4 pada S12 dan inspeksi kontribusi opsional pada S13.

## Batas adapter sementara

S01 membuktikan runner dan keputusan simpan pada satu host. Di S02 sampai S15 gunakan kebijakan sementara G00a, pertahankan gate lokal dan pengujian fitur terkait. Pemilik scope menyimpan kontrak host yang sempit, outlet event tunggal, tes lokal serta jejak kegagalan. Kegagalan menahan jalur yang terdampak. Isolasi perubahan di adapter Blood UI, kembalikan pin dan implementasi terakhir yang terbukti tanpa merusak profil, dan usulkan perbaikan pada Blood UI. S16 G00b menguji ulang pada shell terintegrasi sebelum G09c. API akhir dan minimum macOS memerlukan bukti tersebut.

## Bukti lokal G05

Implementasikan lima deskripsi menu Indonesia dan adapter melalui Blood UI. Uji model, penerusan Edit, pemilik perintah, input tersembunyi, penolakan event basi dan satu aksi per event melalui dispatcher nyata serta host lokal tersedia. V5 pada pin gagal dan wajib diselesaikan. Jika instalasi bergantung pada perbaikan upstream, simpan bukti penghalang native di S16, isolasi adapter dan buktikan jalur lokal. Jalankan build, integrasi, kontrol negatif dan regresi native yang tersedia sekarang. Hasil lokal wajib gagal menahan gate ini sampai diperbaiki dan diulang. Skenario fisik lintas host yang belum tersedia masuk register S16 bersama pemilik, batas dan artefak lokal. Pengujian menu pada produk terintegrasi, dua layar, sleep alami dan keluaran VoiceOver lengkap menjadi bukti G00b sebelum G09c. Kriteria perilaku produk berlaku utuh. Event terkendali hanya membuktikan kontrak setempat.
