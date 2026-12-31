# 0011. Snapshot AppSource dan MiniDock dinamis

[Spesifikasi](index.md)

## Context

Sejumlah data yang tidak dapat dibaca bisa menyerupai penghapusan. Duplikasi tidak selalu merusak daftar.

Pengguna dapat sedang berada di panel ketika sumber pulih. Menghitung perubahan satu ikon per callback akan mengekspos keadaan antara.

## Options considered

### Option 1: Validasi sebelum commit penuh

Bentuk kandidat lengkap, bandingkan revisi dan terapkan selisih berdasarkan AppId.

**Pros**

- Penghapusan hanya terjadi dengan bukti keanggotaan.

**Cons**

- Memerlukan daftar kandidat sementara.

### Option 2: Jurnal per perubahan dan rollback

Terapkan entri ke model kerja dan catat pembatalannya hingga seluruh daftar selesai.

**Pros**

- Dapat mengurangi salinan metadata untuk perubahan kecil.

**Cons**

- Sulit membatalkan efek pelepasan yang sudah terjadi.

## Rationale

Ukuran uji hingga 100 entri membuat kandidat sementara wajar. Hanya hasil lengkap boleh memberi wewenang untuk menghapus.
