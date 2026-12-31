# 0009. Preferensi lokal dan perlindungan berkas

[Spesifikasi](index.md)

## Context

Profil berbeda perlu terlindung saat startup, recovery dan exit. Berkas baru dari versi lain harus tetap utuh.

Penggantian yang gagal dan kegagalan sinkronisasi direktori dapat memiliki keadaan disk berbeda.

## Options considered

### Option 1: Satu dokumen berversi dengan penulis tunggal

Pisahkan nilai aktif, versi tersimpan dan izin menulis. Ganti berkas secara atomik.

**Pros**

- Perubahan status dan geometri tidak terpisah generasi.

**Cons**

- Kegagalan satu bidang memerlukan pemulihan dokumen.

### Option 2: Berkas terpisah per kelompok

Simpan status dan frame sebagai dua dokumen berversi.

**Pros**

- Kerusakan satu berkas terlokalisasi.

**Cons**

- Memerlukan dua jalur recovery, migrasi dan flush.

## Rationale

Data kecil, seluruhnya milik shell. Satu transaksi lebih mudah diperiksa ketika pengguna keluar tepat sesudah toggle.
