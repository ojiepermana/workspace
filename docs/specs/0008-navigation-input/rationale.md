# 0008. Navigasi, menu dan fokus

[Spesifikasi](index.md)

## Context

Panel menggantikan konten sementara rel tetap tersedia. Fokus ikon bisa berbeda dari aplikasi yang sedang aktif.

Toolkit mempunyai prioritas input sendiri. Menu native dan shortcut bisa memicu aksi yang sama.

## Options considered

### Option 1: Satu Navigator dan satu perute input

Navigator mengubah tujuan dan fokus logis berdasarkan intent yang dikonsumsi satu kali.

**Pros**

- Semua pemicu memakai semantik yang sama.

**Cons**

- Binding default harus diperiksa terhadap prioritas PRD.

### Option 2: Riwayat dengan batas kedalaman

Gunakan tumpukan dua elemen dan ganti elemen terakhir saat panel berganti.

**Pros**

- Mudah melihat riwayat melalui urutan.

**Cons**

- Masih membutuhkan aturan khusus untuk asal yang dihapus dan pemulihan fokus.

## Rationale

Riwayat tidak menambah nilai pada satu panel. Pemetaan ke pilihan dan asal langsung menghindari Esc yang membangkitkan sesi lama.
