# 0004. Kontrak domain dan kepemilikan state

[Spesifikasi](index.md)

## Context

Daftar dapat diperbarui selama panel terbuka. ID yang sama bisa kembali setelah dihapus. Tampilan, status sumber dan fokus berubah pada waktu yang berbeda.

Tanpa identitas terpisah, pembacaan rusak bisa menghapus sesi atau membuat hasil lama merebut tujuan.

## Options considered

### Option 1: Satu transaksi di loop shell

Blood memproses satu pesan dan menurunkan satu rencana tampilan dengan efek terurut.

**Pros**

- Transisi dapat diuji tanpa host.

**Cons**

- Perlu disiplin agar callback tidak mengubah state di tengah transaksi.

### Option 2: Koordinasi lewat notifikasi per komponen

Pengirim Blood menyiarkan perubahan ke komponen lokal dalam proses yang sama.

**Pros**

- Komponen bisa diperbarui terpisah.

**Cons**

- Memerlukan penghalang tambahan agar judul dan fokus sejalan.

## Rationale

AC-11 dan AC-16 membutuhkan pemisahan identitas dan publikasi serentak. Satu penulis memberi urutan yang dapat direkam tanpa broker atau runtime lain.
