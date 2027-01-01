# 0007. Beranda kosong dan Tambah Aplikasi

**Date**: 2026-12-31  
**Status**: Accepted

## Summary

Hubungkan sumber kosong rilis ke MiniDock, toolbar, ContentHost dan status. Gunakan Navigator untuk perjalanan pertama dari dua pemicu hingga kembali.

[S07](../scope/shell.md#s07) · FEATURE · Tracer Bullet · Beta · [PRD v1.1](../../plan/workpaces.md) §2, 4.1, 4.4, 5.1, 5.2, 7.3  
SH-02, SH-03, SH-05, SH-10, SH-12, SH-16, SH-18

**Dependencies**

[S05](../scope/shell.md#s05) ([0005](0005-window-lifecycle.md)), [S06](../scope/shell.md#s06) ([0006](0006-visual-controls.md)). Jendela dan kontrol dasar siap.

## Context

R harus langsung memberi daftar kosong yang sah. U nantinya dapat menunda pembacaan dan memulihkan kegagalan.

Beranda merupakan tujuan yang tetap tersedia setelah penghapusan terakhir.

## Requirements

**User stories**

- Sebagai pengguna baru, saya ingin memahami daftar kosong, membuka penjelasan pemasangan dan kembali ke pemicu semula tanpa internet.

**Acceptance criteria**

G04b · perjalanan kosong lengkap. Profil baru membuka Workspace kosong secara luring. Kedua pemicu menampilkan pesan yang sama dan mengembalikan fokus asal. Kedua jalur bebas upaya jaringan pada R dan U.

Kriteria lintas tahap di bawah diuji sejauh jalurnya tersedia. Bukti penuh mengikuti §10.

| ID | Build | Kriteria lulus PRD §9 |
| --- | --- | --- |
| AC-01 | R | Satu jendela, Beranda kosong, nol ikon aplikasi. + dan roda gigi tersedia di MiniDock. |
| AC-02 | R/U | Pesan sama, daftar tetap, fokus kembali ke pemicu yang benar. Tidak ada akses jaringan. |
| AC-04 | U | Beranda berpindah dari menunggu ke kosong lalu berisi. Jumlah 0 → 1 → 2. Tidak ada sesi dibuka otomatis. |
| AC-17 | U | Satu panel, satu tujuan kembali, satu Esc. Fokus pulih atau menuju kontrol pengganti yang valid. |
| AC-18 | U | Beranda pertama berstatus Ready, meminta pengguna memilih aplikasi dan menunjukkan jumlah 1 tanpa memilih B. Setelah B hilang muncul Beranda kosong. |
| AC-25 | R | Shell mandiri, profil terpisah, nol upaya jaringan oleh shell dan nol proses Mini App. |
| AC-26 | R/U | Nama, peran, pilihan dan error terbaca. Fokus terlihat, urutan dua arah benar dan tampilan tersembunyi tidak terjangkau. |

## Options considered

### Option 1: Proyeksi dari sumber lokal dan Navigator

Gunakan hasil sumber yang sama untuk jumlah, rel dan isi Beranda. (basis: PRD §2, 4.1, 4.4, 5.1, 5.2, 7.3 dan Irisan fungsional dari sumber hingga UI)

**Pros**

- Tidak diperlukan penggantian jalur navigasi saat U tersedia.

**Cons**

- Membutuhkan kontrak snapshot sejak alur pertama.

### Option 2: Dua komponen Beranda berdasarkan profil

Gunakan komponen khusus kosong dan komponen dinamis, dengan proyeksi inti sama. (basis: alternatif desain untuk PRD §2, 4.1, 4.4, 5.1, 5.2, 7.3)

**Pros**

- Alur kosong sangat singkat.

**Cons**

- Teks, aksi dan fokus yang sama berpotensi berbeda.

## Decision

**Chosen option**: Option 1: Proyeksi dari sumber lokal dan Navigator. (basis: PRD §2, 4.1, 4.4, 5.1, 5.2, 7.3)

R menerbitkan snapshot lengkap kosong lokal secara langsung. Render hasilnya dalam ContentHost yang sama. S07 menjalankan subset final Navigator 0004 dan memperluasnya di 0008.

## Rationale

Satu jalur memenuhi AC-01 sekaligus menyediakan titik perluasan AC-04. Tombol kembali memakai pemicu yang benar tanpa riwayat tiruan.

## Feature design

**Data model sketch**

Primary Home, panel AddApps opsional, focus key pemicu. Snapshot awal R berisi revision 1 dan nol entri. Jumlah sah diturunkan dari daftar. Status default terlihat.

**State transitions**

Belum ada hasil → Loading hanya jika tertunda. Daftar sah kosong → Empty. Ada entri → Ready. Gagal tanpa trusted → Error. Home → AddApps → Home melalui Esc atau Kembali. Saat panel terbuka, perubahan sumber hanya memperbarui latar dan pesan.

**Key invariants**

Toolbar menampilkan Workspace pada Home. Rel di kiri, + di atas, roda gigi di bawah, tengah kosong tanpa separator dan ikon contoh. Tidak ada aksi toolbar kosong. Status memuat “0 aplikasi”. ContentHost mengisi sisa ruang. Pengaturan mulai berfungsi pada S08.

**Security model**

Konten dan aset lokal saja. Tidak ada permintaan instalasi, akses jaringan, simulasi atau pemilihan otomatis.

| Kondisi | Teks dan aksi Indonesia |
|---|---|
| Loading | “Sedang menyiapkan daftar aplikasi.” Berakhir saat sukses, gagal atau batas waktu |
| Empty | “Belum ada aplikasi” dan “Aplikasi yang Anda pasang nanti akan muncul di MiniDock.” Tombol “Tambah Aplikasi” |
| Ready | “Pilih aplikasi di MiniDock untuk memulai.” Sertakan jumlah valid |
| Error | “Daftar aplikasi tidak dapat dimuat.” Tampilkan Coba Lagi dan pertahankan akses Pengaturan |
| AddApps | “Pemasangan aplikasi belum tersedia di versi ini.” Aksi Kembali atau Esc |

Pada kegagalan pembaruan dengan trusted, pertahankan proyeksi dan sediakan pemberitahuan serta Coba Lagi di area shell yang tetap terlihat. Teks kondisi di atas berada di kamus 0006.

**API surface**

| Aksi internal | Masukan | Hasil | Jika gagal |
| --- | --- | --- | --- |
| ReadInitial | requestSeq terkini | Snapshot kosong sah R | Hasil gagal U menuju pesan |
| OpenPanel | AddApps dan focus key | Satu panel dan fokus Kembali | Pemicu hilang memakai fallback 0008 |
| Dismiss | Kembali atau Esc | Home dan fokus dipulihkan | Tanpa panel abaikan perubahan tujuan |

**Value sourcing**

| Aksi | Nilai keluaran | Sumber |
| --- | --- | --- |
| Render | Judul, teks, tooltip dan status | Kamus 0006, tabel kondisi, jumlah trusted dan preferensi |
| Susun | Batas elemen dan ruang konten | Token 0006 dan area aman 0005 |
| Kembali | Tujuan dan kontrol | Asal Navigator serta state terbaru |

**Critical test scenarios**

- AC-01, AC-25 · Profil baru luring langsung Empty, tanpa Loading sesaat. Pantau juga upaya jaringan saat koneksi tersedia.
- AC-02, AC-17, AC-26 · Ulangi kedua pemicu untuk kedua cara menutup. Periksa fokus dengan Tab dan VoiceOver. Ikuti [RC5 di 0017](0017-release-validation/verify.md#rc5) pada PID R dan U terpisah. Untuk tiap kombinasi, buktikan nol upaya jaringan dari sebelum aktivasi sampai fokus kembali.

## Build plan

T1 memerlukan prasyarat di atas. Tiap langkah berikut memakai hasil langkah sebelumnya. Setelah perubahan, ulangi uji tahap terdampak.

1. **T1** · Pasang sumber kosong serta proyeksi empat keadaan. Uji tabel input murni, lalu amati R tanpa kedipan Loading (AC-01, AC-04, AC-18)
2. **T2** · Hubungkan rel, toolbar, konten dan status. Buka bundle di luar checkout pada minimum dan periksa ketiadaan ikon, separator dan jaringan (AC-01, AC-25, AC-26)
3. **T3** · Sambungkan dua pemicu AddApps pada Navigator. Bandingkan pesan dan fokus sesudah empat kombinasi buka dan tutup per profil. Rekam pengamatan jaringan terkalibrasi untuk R serta U (AC-02, AC-17, AC-26)

## Consequences

**Positive**

- Beranda riil bisa digunakan untuk regresi dini.

**Negative / tradeoffs**

- Pengujian perubahan daftar penuh menunggu U di S11.

## Follow-up

- [ ] Selesaikan Pengaturan dan menu pada S08, ulangi status Ready dan Error pada S11.

## References

**Project sources**

- [Blood Workspace Shell PRD v1.1](../../plan/workpaces.md) §2, 4.1, 4.4, 5.1, 5.2, 7.3 dan §9.

**Practices & standards**

- Irisan fungsional dari sumber hingga UI.

**Links**

Tidak ada tautan eksternal khusus keputusan ini. Acuan perilaku berasal dari PRD.
