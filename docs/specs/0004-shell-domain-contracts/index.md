# 0004. Kontrak domain dan kepemilikan state

**Date**: 2026-12-31  
**Status**: In Progress

## Summary

Tetapkan identitas, tujuan, data dan transisi bersama. Uji tanpa jendela dan tanpa nilai bisnis.

[S04](../../scope/foundation.md#s04) · ARCHITECTURE · Tracer Bullet · Beta · [PRD v1.1](../../../plan/workpaces.md) §4.4, 5.1, 7.1, 7.2, 7.3, 7.4, 7.5  
SH-02, SH-03, SH-04, SH-05, SH-06, SH-07, SH-08, SH-09, SH-11, SH-13, SH-14, SH-15, SH-16, SH-17

**Dependencies**

[S03](../../scope/foundation.md#s03) ([0003](../0003-local-build-checks.md)). Konvensi dan jalur uji tanpa jendela.

## Requirements

**User stories**

- Sebagai pengguna, saya ingin pilihan dan nilai sesi bertahan ketika urutan ikon berubah, termasuk ketika sebuah panel menutupi tujuan saya.

**Acceptance criteria**

G02 · kontrak tunggal stabil. Aturan identitas dan transisi menolak peristiwa usang dan melindungi sesi pada daftar tidak tepercaya. Klik lama dan aksi dari susunan yang sudah diganti ditolak sebelum state berubah.

Kriteria lintas tahap di bawah diuji sejauh jalurnya tersedia. Bukti penuh mengikuti §10.

| ID | Build | Kriteria lulus PRD §9 |
| --- | --- | --- |
| AC-04 | U | Beranda berpindah dari menunggu ke kosong lalu berisi. Jumlah 0 → 1 → 2. Tidak ada sesi dibuka otomatis. |
| AC-05 | U | Pemilihan ulang tidak mereset nilai. B pulih setelah panel ditutup. Nilai A tetap, hanya A yang aktif pada akhir uji. |
| AC-06 | U | ID valid pertama menang, ikon memakai inisial bila perlu, nama sama dapat dibedakan. Pilihan dan nilai mengikuti ID, revisi lama diabaikan. |
| AC-07 | U | Kasus pertama langsung ke Beranda. Kasus kedua mempertahankan panel sampai ditutup. Keduanya melepas sesi dan fokus lama. |
| AC-09 | U | Tampil kondisi gagal atau daftar tepercaya sesuai §4.1. Coba Lagi dapat memulihkan sumber dan tampilan. Preferensi rusak memakai default. |
| AC-11 | U | Tanpa restart, rebuild atau perubahan inti, C mempertahankan nilai dan fokus logisnya sampai dihapus. Nilai A dan B tidak terpengaruh. Beranda kembali dengan A dan B. Catat ID C dan identitas binary sebagai bukti. |
| AC-12 | U | B tetap aktif. Sesi A dilepas tepat sekali bersama fokus, aksi, timer dan langganannya. |
| AC-13 | U | SessionId baru, nilai awal bersih, event lama diabaikan. |
| AC-14 | U | Dua hasil rusak tidak memajukan revisi atau membuang nilai A. Pemulihan berhasil. Hanya daftar kosong sah yang melepas A tepat sekali. |
| AC-15 | U | Pesan gagal hilang tanpa membuat ulang sesi. Kegagalan lama tidak menimpa keberhasilan revisi 8. |
| AC-16 | U | Konten, judul, aksi, fokus dan input tetap milik B. Tidak ada sesi tambahan atau resource sementara tersisa. |
| AC-17 | U | Satu panel, satu tujuan kembali, satu Esc. Fokus pulih atau menuju kontrol pengganti yang valid. |
| AC-18 | U | Beranda pertama berstatus Ready, meminta pengguna memilih aplikasi dan menunjukkan jumlah 1 tanpa memilih B. Setelah B hilang muncul Beranda kosong. |
| AC-19 | U | Hanya tujuan terlihat yang merespons. Setiap event diproses satu kali. Nilai A tidak berubah dan penghitung kerja visual A tidak bertambah. |
| AC-23 | U | Total sesi yang dibuat tetap dua, masukan tetap responsif dan penghitung resource tidak terus bertambah. Laporkan tren memori. |
| AC-24 | U | Nol sesi, referensi fokus sesi dan langganan per sesi. Jumlah pelepasan sama dengan jumlah sesi yang dibuat, tanpa pelepasan ganda saat keluar. |
| AC-27 | U | “Aplikasi tidak dapat dibuka” tampil dengan dua aksi yang berfungsi. Tidak ada sesi setengah jadi. Entri lain tetap dapat digunakan. |
| AC-28 | U | Tidak ada ruang kosong bekas sidebar atau inspector, aksi usang, teks status lama, atau fokus tersisa. Konteks yang dipulihkan benar. |

## Decision

**Chosen option**: Option 1: Satu transaksi di loop shell. (basis: PRD §4.4, 5.1, 7.1, 7.2, 7.3, 7.4, 7.5)

Shell memproses transisi secara serial. Efek baru masuk kembali lewat pesan berikutnya. Gunakan nama berikut sebagai kontrak perilaku internal. Tidak ada kewajiban bentuk sintaks, ABI publik atau ekstensi dinamis.

## Rationale

[Alasan dan pilihan yang dipertimbangkan](rationale.md).

## Proposed stack

| Layer | Choice | Reason |
|---|---|---|
| State | Model Blood dalam memori dengan satu loop penulis | Transisi dapat diulang deterministik |
| Integrasi | Fungsi atau modul internal dan referensi sesi buram | Mencegah ketergantungan pada field bisnis |
| UI | Satu proyeksi aktif Blood Native UI | Satu sumber kebenaran untuk fokus dan aksi |
| Penyimpanan | Preferences per profil dan diagnostik terbatas | Sesi berakhir bersama proses |

### Data model sketch

| Entitas atau nilai | Field dan batas | Relasi dan pemilik |
|---|---|---|
| AppId | Teks ASCII persis, pola `^[a-z0-9][a-z0-9.-]*$`. Tanpa trim, perubahan kapital atau normalisasi | Kunci unik dalam daftar terpasang, tidak berasal dari posisi |
| AppDescriptor | AppId wajib, nama teks wajib setelah trim tepi, iconKey lokal opsional. URL, executable dan alamat fungsi dilarang | AppSource menghasilkan metadata. Kunci tak dikenal atau aset rusak memakai inisial |
| AppSnapshot | revision bilangan bulat naik selama satu masa sumber, entries terurut 0..N. Lengkap atau hasil gagal terpisah | Paling banyak satu snapshot tepercaya saat ini. Keunikan setelah validasi 0011 |
| SourceState | trusted opsional, health menunggu/sehat/gagal, requestSeq dan satu permintaan aktif opsional | Shell menerima hasil AppSource. Revisi hanya milik snapshot, tidak menyatakan kesehatan |
| Entry | AppId, generation unik per masa pendaftaran, fase, referensi sesi opsional | 1 per ID tepercaya. Generation bertahan saat reorder dan berubah saat ditambahkan ulang |
| Destination | Home atau App(AppId), ditambah panel opsional AddApps atau Settings | Navigator memiliki primary, panel, asal dan fokus asal opsional serta selectionSeq. Identitas panel terpisah dari AppId |
| SessionId | Identitas unik baru per pembukaan sukses, tidak digunakan ulang dalam proses | Per Entry 0..1 hidup. ContentHost memiliki pemetaan ID ke referensi. ViewProvider U memiliki nilai, kontrol dan resource sesi |
| ViewId | Opsional dan lokal di dalam sesi | Tidak dibutuhkan di v1. Tidak menjadi tujuan global, ikon, dokumen atau koneksi |
| mountSeq | Nomor pemasangan kontribusi aktif, unik selama proses dan tidak disimpan ke disk | ContentHost menerbitkan nomor baru saat memasang atau mengganti kontribusi, termasuk di dalam SessionId yang sama |
| FocusKey | Area, identitas kontrol stabil dan SessionId untuk kontrol sesi atau AppId beserta generation untuk ikon | Shell memiliki fokus aktual. Navigator menyimpan kunci logis per tujuan dan asal. Tanpa pointer UI persisten |
| Preferences | Versi wajib, visibilitas wajib, persegi normal pt opsional | 0..1 berkas aktif per profil. Hanya Preferences menulisnya sesuai 0009 |

### State transitions

- Awal proses membaca preferensi, membuka satu jendela, menghubungkan sumber dan meminta snapshot. Default Home, tanpa panel atau sesi. R boleh menyelesaikan pembacaan seketika.
- Perubahan sumber memakai requestSeq terbaru, lalu cek revisi dan kelengkapan sebelum menghitung selisih ID. Keputusan kanonik di 0011. Snapshot ditolak hanya boleh mengubah kesehatan untuk respons yang masih relevan.
- Navigator menambah selectionSeq pada maksud baru yang menggantikan tujuan, termasuk pengalihan paksa saat tujuan hilang. Pemilihan identik tanpa perubahan panel adalah operasi kosong. Nomor proses naik tanpa dipakai ulang. Pembukaan harus cocok dengan AppId, generation, selectionSeq dan tujuan efektif. Pesan kontrol juga harus cocok dengan SessionId hidup dan pemilik input.
- Registered → Opening → Active atau Failed. Active ↔ Inactive bila ditutup panel atau berpindah. Failed → Opening hanya melalui retry sah. Pembukaan yang dibatalkan kembali Registered jika entri masih hidup. Perwakilan visual Failed menerima aksi pemulihan shell saja. Penghapusan sah atau keluar membawa keadaan apa pun ke Disposed yang terminal. Hanya Active dan Inactive menghitung sesi hidup. Visibilitas jendela gerbang terpisah.
- Shell memvalidasi masukan, membentuk kandidat, mencabut rute lama, menyelesaikan perubahan entri, menghitung ulang tujuan dan fokus, lalu menerbitkan satu susunan (konten, judul, aksi, sisi, status, pilihan dan fokus). Tolak reentransi saat pergantian. Lepas resource melalui satu jalur milik ContentHost. Penghitung lepas sesi terpisah dari pembersihan hasil parsial.

### RC2 · Masa berlaku intent dan aksi

- Salin AppId dan generation dari binding ikon saat event dibuat. Jangan mengambil generation baru dari daftar ketika event lama keluar dari antrean. Navigator memeriksa pasangan terhadap Entry terkini sebelum mengubah selectionSeq, menutup panel, memindahkan fokus atau meminta sesi. Identitas tujuan global tetap AppId. Rename dan reorder tidak membatalkan pendaftaran yang sama.
- Saat memasang kontribusi, ContentHost mengikat aksi ke SessionId, mountSeq dan kunci aksi lokal. Cabut pemasangan saat kontribusi diganti, panel menutupinya, tujuan berganti atau sesi berakhir. Menggambar ulang susunan yang sama tidak mengganti mountSeq.
- Tepat sebelum dispatch, periksa pemilik input, status terlihat, izin, dan kecocokan seluruh identitas terhadap pemasangan aktif. Tolak pesan usang tanpa meneruskan ke kontrol baru. Jangan mengubah tujuan, fokus, nilai, penghitung aksi atau status sesi lain.

### Batas antarkomponen

MiniDock mengirim intent panel atau aktivasi dengan pasangan AppId dan generation dari ikon yang menerima input. Navigator menghasilkan tujuan serta fokus logis, tanpa memanggil penyedia. ContentHost meminta pembuatan sinkron dan mengirim input yang lolos ke tampilan aktif. AppSource tidak membuka sesi. ViewProvider tidak mengatur jendela, menu atau preferensi. Pada R tidak ada penyedia simulasi. Komponen bersama dilarang bercabang atas ID konkret atau tipe bisnis. Perubahan makna field memerlukan revisi kontrak, uji penyedia dan catatan kompatibilitas.

**Value sourcing**

| Aksi | Nilai keluaran | Sumber |
| --- | --- | --- |
| Baca daftar | Health, hitungan dan Beranda | Status permintaan dan jumlah entri valid pada trusted, tanpa trusted dibedakan dari nol |
| Validasi aksi | Keputusan menerima atau membuang intent | Pasangan ikon saat input, Entry terpasang, lalu SessionId, mountSeq dan kunci aksi aktif untuk aksi penyedia |
| Pilih | Tujuan efektif dan penanda | Intent sah, primary tervalidasi dan panel Navigator |
| Buka | Generation, selectionSeq dan SessionId | Penghitung terpisah dari pemilik Entry, Navigator dan ContentHost. Identitas sesi baru diterbitkan hanya saat sukses |
| Tampilkan | Label dan kontrol aktif | Nama descriptor, kontribusi sesi yang cocok atau teks shell, visibilitas profil dan focus key yang masih valid |
| Hapus | Daftar pelepasan | Selisih trusted lama dengan kandidat lengkap yang diterima, atau semua entri saat keluar |

**Critical test scenarios**

- AC-13, AC-19, AC-28 · Tahan intent ikon hingga sesudah pendaftaran ulang dan aksi toolbar hingga sesudah penggantian layout. Keduanya ditolak. Ulangi dengan binding baru, tepat satu aksi berlaku.
- AC-06, AC-13 · Uji ID kosong, spasi, kapital, awalan titik, nama sama, reorder dan pengulangan ID dengan generation baru.
- AC-14, AC-15, AC-16 · Acak urutan hasil permintaan dan pemilihan. Hanya pesan sah boleh mengubah state.
- AC-11, AC-19, AC-24 · Masukkan ID baru lewat data, hitung pemilik input dan periksa pelepasan saat daftar dikosongkan.

## Build plan

T1 memerlukan prasyarat di atas. Tiap langkah berikut memakai hasil langkah sebelumnya. Setelah perubahan, ulangi uji tahap terdampak.

1. **T1** · Wujudkan model ID, descriptor, snapshot dan hasil pembacaan. Uji tabel validitas dan perbedaan belum tersedia dengan nol (AC-04, AC-06, AC-11, AC-14, AC-15)
2. **T2** · Bentuk transisi tujuan, panel, pembaruan dan fokus. Periksa proyeksi tunggal saat tujuan asal hilang (AC-05, AC-07, AC-17, AC-18, AC-28)
3. **T3** · Tambahkan transisi sesi dan pemeriksaan RC2 untuk generation dan mountSeq sebelum dispatch. Simulasikan kegagalan, reaktivasi dan penghapusan berulang dalam uji domain (AC-09, AC-11, AC-12, AC-13, AC-16, AC-19, AC-23, AC-24, AC-27)
4. **T4** · Putar ulang urutan campuran tanpa UI. Periksa invariannya setelah setiap pesan dan bandingkan jejak efek pada pengulangan (AC-04, AC-14, AC-16, AC-19, AC-24)

## Consequences

**Positive**

- Setiap konsumen dapat diuji dengan urutan masukan yang sama.

**Negative / tradeoffs**

- Satu loop berarti kerja berat di jalur pembukaan akan menahan input. Penyedia v1 harus sederhana.

## Follow-up

- [ ] Ulangi pengujian kontrak saat mengubah makna data dan saat mengikat S11 serta S12.
