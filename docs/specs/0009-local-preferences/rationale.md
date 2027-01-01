# 0009. Preferensi lokal dan perlindungan berkas

[Spesifikasi](index.md)

## Context

Profil berbeda perlu terlindung saat startup, recovery dan exit. Berkas baru dari versi lain harus tetap utuh.

Penggantian yang gagal dan kegagalan sinkronisasi direktori dapat memiliki keadaan disk berbeda.

## Options considered

### Option 1: Satu dokumen berversi dengan penulis tunggal

Pisahkan nilai aktif, versi tersimpan dan izin menulis. Ganti berkas secara atomik. (basis: PRD §4.2, 7.2, 7.5, 8.1 dan Penggantian atomik dan perlindungan versi)

**Pros**

- Perubahan status dan geometri tidak terpisah generasi.

**Cons**

- Kegagalan satu bidang memerlukan pemulihan dokumen.

### Option 2: Berkas terpisah per kelompok

Simpan status dan frame sebagai dua dokumen berversi. (basis: alternatif desain untuk PRD §4.2, 7.2, 7.5, 8.1)

**Pros**

- Kerusakan satu berkas terlokalisasi.

**Cons**

- Memerlukan dua jalur recovery, migrasi dan flush.

## Rationale

Data kecil, seluruhnya milik shell. Satu transaksi lebih mudah diperiksa ketika pengguna keluar tepat sesudah toggle.

## References

**Project sources**

- [Blood Workspace Shell PRD v1.1](../../../plan/workpaces.md) §4.2, 7.2, 7.5, 8.1 dan §9.

**Practices & standards**

- Penggantian atomik dan perlindungan versi.

**Links**

- [Apple · MacOS Library Directory Details](https://developer.apple.com/library/archive/documentation/FileManagement/Conceptual/FileSystemProgrammingGuide/MacOSXDirectories/MacOSXDirectories.html) · Panduan arsip Apple untuk lokasi Application Support pengguna dan pemisahan sumber daya bundle.

Rujukan Apple memberi konteks macOS. Dukungan Blood Native UI tetap memerlukan pembuktian G00b pada S16.
