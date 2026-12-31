# 0008. Navigasi, menu dan fokus

[Spesifikasi](index.md)

## Context

Panel menggantikan konten sementara rel tetap tersedia. Fokus ikon bisa berbeda dari aplikasi yang sedang aktif.

Toolkit mempunyai prioritas input sendiri. Menu native dan shortcut bisa memicu aksi yang sama.

## Options considered

### Option 1: Satu Navigator dan satu perute input

Navigator mengubah tujuan dan fokus logis berdasarkan intent yang dikonsumsi satu kali. (basis: PRD §4.1, 4.2, 4.3, 4.4, 5.4, 7.1 dan Perutean event dengan konsumsi tunggal)

**Pros**

- Semua pemicu memakai semantik yang sama.

**Cons**

- Binding default harus diperiksa terhadap prioritas PRD.

### Option 2: Riwayat dengan batas kedalaman

Gunakan tumpukan dua elemen dan ganti elemen terakhir saat panel berganti. (basis: alternatif desain untuk PRD §4.1, 4.2, 4.3, 4.4, 5.4, 7.1)

**Pros**

- Mudah melihat riwayat melalui urutan.

**Cons**

- Masih membutuhkan aturan khusus untuk asal yang dihapus dan pemulihan fokus.

## Rationale

Riwayat tidak menambah nilai pada satu panel. Pemetaan ke pilihan dan asal langsung menghindari Esc yang membangkitkan sesi lama.

## References

**Project sources**

- [Blood Workspace Shell PRD v1.1](../../../plan/workpaces.md) §4.1, 4.2, 4.3, 4.4, 5.4, 7.1 dan §9.

**Practices & standards**

- Perutean event dengan konsumsi tunggal.

**Links**

Tidak ada tautan eksternal khusus keputusan ini. Acuan perilaku berasal dari PRD.
