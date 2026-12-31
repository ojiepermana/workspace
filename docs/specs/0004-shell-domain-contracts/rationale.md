# 0004. Kontrak domain dan kepemilikan state

[Spesifikasi](index.md)

## Context

Daftar dapat diperbarui selama panel terbuka. ID yang sama bisa kembali setelah dihapus. Tampilan, status sumber dan fokus berubah pada waktu yang berbeda.

Tanpa identitas terpisah, pembacaan rusak bisa menghapus sesi atau membuat hasil lama merebut tujuan.

## Options considered

### Option 1: Satu transaksi di loop shell

Blood memproses satu pesan dan menurunkan satu rencana tampilan dengan efek terurut. (basis: PRD §4.4, 5.1, 7.1, 7.2, 7.3, 7.4, 7.5 dan Satu penulis state dan transaksi serial)

**Pros**

- Transisi dapat diuji tanpa host.

**Cons**

- Perlu disiplin agar callback tidak mengubah state di tengah transaksi.

### Option 2: Koordinasi lewat notifikasi per komponen

Pengirim Blood menyiarkan perubahan ke komponen lokal dalam proses yang sama. (basis: alternatif desain untuk PRD §4.4, 5.1, 7.1, 7.2, 7.3, 7.4, 7.5)

**Pros**

- Komponen bisa diperbarui terpisah.

**Cons**

- Memerlukan penghalang tambahan agar judul dan fokus sejalan.

## Rationale

AC-11 dan AC-16 membutuhkan pemisahan identitas dan publikasi serentak. Satu penulis memberi urutan yang dapat direkam tanpa broker atau runtime lain.

## References

**Project sources**

- [Blood Workspace Shell PRD v1.1](../../../plan/workpaces.md) §4.4, 5.1, 7.1, 7.2, 7.3, 7.4, 7.5 dan §9.

**Practices & standards**

- Satu penulis state dan transaksi serial.

**Links**

Tidak ada tautan eksternal khusus keputusan ini. Acuan perilaku berasal dari PRD.
