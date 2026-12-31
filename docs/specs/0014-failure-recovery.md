# 0014. Pemulihan sumber dan sesi

**Date**: 2026-12-31  
**Status**: Proposed

## Summary

Uji kegagalan pembacaan, descriptor, pembukaan dan hasil tertunda pada tujuan nyata. Hindari runtime asinkron.

[S14](../scope/quality.md#s14) · FEATURE · Tracer Bullet · Beta · [PRD v1.1](../../plan/workpaces.md) §4.1, 7.3, 7.4, 7.6  
SH-02, SH-06, SH-08, SH-11, SH-14, SH-15, SH-16

**Dependencies**

[S13](../scope/integration.md#s13) ([0013](0013-contextual-composition.md)). Dua komposisi dan antrean uji terkontrol. Koordinasi opsional dengan [0010](0010-window-restoration.md).

## Context

Kesalahan pembukaan dan kegagalan pembacaan memiliki masa hidup yang berbeda. Keduanya bisa muncul di bawah panel.

Respons terlambat dapat mengganggu B walau operasi membuka sesi dilakukan sinkron.

## Requirements

**User stories**

- Sebagai pengguna, saya ingin memulihkan sumber atau tampilan tanpa mengubah sesi yang masih sah.

**Acceptance criteria**

G09a · kegagalan terisolasi. Kandidat rusak tidak membuang sesi, retry sah memulihkan sumber dan hasil lama tidak bisa mengambil alih konteks terbaru. Injeksi U hanya memengaruhi permintaan atau pendaftaran yang dituju.

Kriteria lintas tahap di bawah diuji sejauh jalurnya tersedia. Bukti penuh mengikuti §10.

| ID | Build | Kriteria lulus PRD §9 |
| --- | --- | --- |
| AC-06 | U | ID valid pertama menang, ikon memakai inisial bila perlu, nama sama dapat dibedakan. Pilihan dan nilai mengikuti ID, revisi lama diabaikan. |
| AC-09 | U | Tampil kondisi gagal atau daftar tepercaya sesuai §4.1. Coba Lagi dapat memulihkan sumber dan tampilan. Preferensi rusak memakai default. |
| AC-13 | U | SessionId baru, nilai awal bersih, event lama diabaikan. |
| AC-14 | U | Dua hasil rusak tidak memajukan revisi atau membuang nilai A. Pemulihan berhasil. Hanya daftar kosong sah yang melepas A tepat sekali. |
| AC-15 | U | Pesan gagal hilang tanpa membuat ulang sesi. Kegagalan lama tidak menimpa keberhasilan revisi 8. |
| AC-16 | U | Konten, judul, aksi, fokus dan input tetap milik B. Tidak ada sesi tambahan atau resource sementara tersisa. |
| AC-18 | U | Beranda pertama berstatus Ready, meminta pengguna memilih aplikasi dan menunjukkan jumlah 1 tanpa memilih B. Setelah B hilang muncul Beranda kosong. |
| AC-19 | U | Hanya tujuan terlihat yang merespons. Setiap event diproses satu kali. Nilai A tidak berubah dan penghitung kerja visual A tidak bertambah. |
| AC-27 | U | “Aplikasi tidak dapat dibuka” tampil dengan dua aksi yang berfungsi. Tidak ada sesi setengah jadi. Entri lain tetap dapat digunakan. |

## Options considered

### Option 1: Validasi hasil tepat sebelum commit

Gunakan penjaga 0004 dengan antrean injeksi khusus U. (basis: PRD §4.1, 7.3, 7.4, 7.6 dan Validasi penerima dan injeksi kegagalan)

**Pros**

- Menguji urutan buruk tanpa runtime tambahan.

**Cons**

- Perlu kepemilikan eksplisit atas hasil sementara.

### Option 2: Pembatalan pekerjaan pada sumber

Hentikan pekerjaan sebelumnya saat pilihan berubah lalu cek tujuan pada penerima. (basis: alternatif desain untuk PRD §4.1, 7.3, 7.4, 7.6)

**Pros**

- Mengurangi kerja sia sia.

**Cons**

- Tidak menghilangkan hasil yang sudah terkirim ke antrean.

## Decision

**Chosen option**: Option 1: Validasi hasil tepat sebelum commit. (basis: PRD §4.1, 7.3, 7.4, 7.6)

Gunakan mesin yang sama dengan 0011 dan 0012. U menunda pengiriman pesan terpilih lewat antrean lokal, tanpa pekerjaan asinkron produksi.

## Rationale

AC-16 meminta hasil lama tiba setelah B efektif. Validasi penerima tetap diperlukan walau sumber melakukan pembatalan.

## Feature design

**Data model sketch**

Kegagalan sumber terikat requestSeq. Kegagalan buka terikat AppId, generation dan selectionSeq. Pesan kontrol wajib SessionId. Hasil pembukaan dapat memiliki resource sementara yang belum menjadi sesi.

**State transitions**

Sumber gagal sebelum trusted → Error. Sesudah trusted tampilkan peringatan, jangan mengubah sesi atau panel. Pemulihan mengikuti 0011. Opening gagal → Failed setelah membersihkan semua bagian sementara. Tampilkan “Aplikasi tidak dapat dibuka”, Coba Lagi dan Beranda. Retry hanya jika ID masih terdaftar dan generation cocok. Beranda mempertahankan sesi lain.

**Key invariants**

Setiap hasil melewati pemeriksaan 0004 sebelum memengaruhi toolbar, fokus atau input. Buang hanya resource sementara yang dimiliki hasil usang. Jangan melepaskan sesi sah yang dirujuk event terlambat. Pesan sumber, sesi dan penyimpanan dapat pulih mandiri.

**Security model**

Gunakan [penggerak RC4](0012-generic-sessions/index.md) khusus U. Pada AppSource, ikat kegagalan baca saat permintaan dibuat dan simpan requestSeq asli sampai respons dilepas. Pada ViewProvider, cocokkan aturan dengan AppId dan generation ketika Open dimulai, lalu ikat hasil ke token pembukaan lengkap. Hanya Open yang cocok menghabiskan aturan sekali pakai. Aturan berulang berlaku sampai dinonaktifkan atau pendaftaran dihapus. Retry mendapat token baru. Pendaftaran baru dimulai tanpa aturan lama. AppDescriptor dan inti bebas konfigurasi injeksi. Kontrak terbatas pada error yang dilaporkan, tanpa jaminan isolasi crash native.

**API surface**

| Aksi internal | Masukan | Hasil | Jika gagal |
| --- | --- | --- | --- |
| InjectResponse | requestSeq asli, snapshot atau gagal | Perubahan health atau diff sah | Tolak respons lama |
| CompleteOpen | Token dan hasil opsional | Active atau Failed | Lepaskan hasil usang tanpa efek visual |
| Retry | Kategori dan identitas terkini | Permintaan atau pembukaan baru | Pemilik hilang mengarah ke tujuan valid |

**Value sourcing**

| Aksi | Nilai keluaran | Sumber |
| --- | --- | --- |
| Pulihkan | Revisi, pesan dan jumlah | Keputusan penerimaan 0011 dan trusted saat ini |
| Laporkan | Judul kegagalan dan aksi | Kategori tampilan, kamus dan status registrasi |
| Bandingkan | Kebocoran dan pengambilalihan | State B sebelum dan sesudah injeksi, penghitung hasil sementara U |

**Critical test scenarios**

- AC-14 · A berisi nilai. Kirim parsial sehingga A hilang lalu seluruhnya rusak. Pertahankan revisi dan nilai, pulihkan dengan revisi belum terpakai lalu kosongkan sah dan hitung satu pelepasan.
- AC-15 · Pasang 7, gagalkan permintaan, retry 7 identik. Pasang 8 lalu kirim gagal lama. Tidak ada sesi baru atau pesan usang.
- AC-13, AC-27 · Atur kegagalan sekali pada A, buka B lalu A. Hanya A gagal, retry berhasil. Ulangi dengan kegagalan berulang. Hapus dan daftarkan ulang A, lalu verifikasi Open berhasil dan pelepasan respons lama tidak menimpa hasilnya.
- AC-16, AC-27 · Tunda hasil A sampai B aktif. Pisahkan kasus descriptor sah yang tidak dilayani. Retry saat tetap gagal, lalu kembali dan pilih entri lain.

## Build plan

T1 memerlukan prasyarat di atas. Tiap langkah berikut memakai hasil langkah sebelumnya. Setelah perubahan, ulangi uji tahap terdampak.

1. **T1** · Ikat injeksi respons ke requestSeq asli dan periksa state sesudah tiap langkah kasus parsial, revisi ulang dan gagal terlambat (AC-06, AC-09, AC-14, AC-15, AC-18)
2. **T2** · Buat penyedia U menolak descriptor valid untuk satu percobaan dan terus menerus. Uji isolasi per pendaftaran, retry sukses, gagal ulang, Beranda dan penghapusan sebelum retry (AC-09, AC-13, AC-27)
3. **T3** · Suntik hasil lama sesudah B memiliki aksi dan fokus. Bandingkan komposisi utuh, penghitung sementara dan event sesi lama sesudah pendaftaran ulang (AC-13, AC-16, AC-19)
4. **T4** · Gabungkan error sumber dan tampilan ketika status tersembunyi. Pulihkan satu per satu dan pastikan panel tetap di depan (AC-09, AC-14, AC-15, AC-27)

## Consequences

**Positive**

- Pengujian menutup race logis tanpa menambah runtime.

**Negative / tradeoffs**

- Urutan injeksi hanya mewakili interleaving yang direncanakan.

## Follow-up

- [ ] Putar ulang urutan yang gagal pada suite regresi S17.

## References

**Project sources**

- [Blood Workspace Shell PRD v1.1](../../plan/workpaces.md) §4.1, 7.3, 7.4, 7.6 dan §9.

**Practices & standards**

- Validasi penerima dan injeksi kegagalan.

**Links**

Tidak ada tautan eksternal khusus keputusan ini. Acuan perilaku berasal dari PRD.
