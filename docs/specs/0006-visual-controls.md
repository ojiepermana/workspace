# 0006. Token visual dan kontrol dasar

**Date**: 2026-12-31  
**Status**: Proposed

## Summary

Satukan gaya, bahasa, tema dan perilaku kontrol shell. Batasi pada komponen bersama.

[S06](../scope/shell.md#s06) · CROSS-CUTTING · Tracer Bullet · Beta · [PRD v1.1](../../plan/workpaces.md) §5.1, 5.2, 5.3, 5.4, 8.1  
SH-03, SH-10, SH-16, SH-18

**Dependencies**

[S04](../scope/foundation.md#s04) ([0004](0004-shell-domain-contracts/index.md)). Aturan interaksi dan bukti native S01. Koordinasi opsional dengan [0005](0005-window-lifecycle.md).

## Context

§5 menetapkan nilai awal dan semantik interaksi. Gambar pendukung belum dapat diperiksa langsung.

Belum ada komponen lama untuk diselaraskan. Perbedaan metrik pt dan piksel akan memengaruhi seluruh layout.

## Requirements

**User stories**

- Sebagai pengguna keyboard, saya ingin mengenali kontrol, fokus, pilihan dan pesan pada kedua tema.

**Acceptance criteria**

G04a · primitif dapat dipakai. Kontrol terbaca dalam dua tema di Retina dan ukuran minimum. Fokus berbeda dari pilihan dan Reduce Motion dihormati.

Kriteria lintas tahap di bawah diuji sejauh jalurnya tersedia. Bukti penuh mengikuti §10.

| ID | Build | Kriteria lulus PRD §9 |
| --- | --- | --- |
| AC-02 | R/U | Pesan sama, daftar tetap, fokus kembali ke pemicu yang benar. Tidak ada akses jaringan. |
| AC-08 | U | Semua entri terjangkau dengan keyboard. Fokus terlihat dan pindah sesuai §5.2 tanpa mengubah pilihan aktif. + dan roda gigi tetap tersedia. |
| AC-26 | R/U | Nama, peran, pilihan dan error terbaca. Fokus terlihat, urutan dua arah benar dan tampilan tersembunyi tidak terjangkau. |
| AC-28 | U | Tidak ada ruang kosong bekas sidebar atau inspector, aksi usang, teks status lama, atau fokus tersisa. Konteks yang dipulihkan benar. |

## Options considered

### Option 1: Token bersama dan pemeriksaan komponen

Gunakan nilai semantik yang sama pada semua area shell sejak awal. (basis: PRD §5.1, 5.2, 5.3, 5.4, 8.1 dan Token desain semantik dan pengujian visual)

**Pros**

- Perubahan tema konsisten dan dapat dibandingkan.

**Cons**

- Perlu pengujian perangkat nyata di luar uji komponen.

### Option 2: Panduan gaya dan inspeksi visual

Berikan contoh dan periksa tiap layar saat review. (basis: alternatif desain untuk PRD §5.1, 5.2, 5.3, 5.4, 8.1)

**Pros**

- Cepat menyesuaikan variasi layar.

**Cons**

- Mudah melewatkan interaksi fokus atau perubahan tema.

## Decision

**Chosen option**: Option 1: Token bersama dan pemeriksaan komponen. (basis: PRD §5.1, 5.2, 5.3, 5.4, 8.1, Apple NSScreen.visibleFrame)

Periksa komponen paket Blood UI yang tersedia lebih dahulu. Susun kontrol khusus dari primitif Blood UI hanya bila diperlukan sesuai [aturan proyek](../../AGENTS.md). Gunakan §5.3 sebagai sumber token awal. Semua ukuran dalam pt. Nilai visual akhir menunggu Retina dan uji keterbacaan. Ikon dan label berasal dari aset lokal dan kamus Indonesia.

## Rationale

Target minimum, VoiceOver dan pilihan tanpa warna harus berlaku pada semua tombol. Satu kontrak kontrol memungkinkan pengujian sebelum daftar dinamis tersedia.

## Standard definition

**Canonical pattern**

Kontrol ikon berukuran 36 berada dalam sasaran minimal 44 × 44, memiliki nama, peran, tooltip, fokus terpisah dan penanda pilihan berupa bidang kontras serta garis vertikal. Contoh pemetaan `AddApps → Tambah Aplikasi → ikon + → aksi buka panel`.

| Kelompok | Kontrak awal |
|---|---|
| Ukuran | 1100 × 700, minimum 760 × 480 kecuali ruang layar lebih kecil. Rel 64, toolbar 48, status 24. Sisihkan area native dan drag |
| Warna | Latar, permukaan, garis, teks, aksen, fokus, kesalahan per tema sistem. Rel biru muda pada tema terang. Perubahan tema memicu penggambaran ulang tanpa mengubah tujuan |
| Teks | Font sistem untuk judul, isi, keterangan dan status. Label dan format jumlah terpisah dari logika. Satu bahasa Indonesia |
| Bentuk | Spasi 4, 8, 12, 16, 24. Garis tipis, radius konsisten, ikon persegi membulat |
| Interaksi | Normal, hover, ditekan, dipilih, dinonaktifkan, fokus terlihat 2 pt. Pilihan dikenali tanpa warna. Inisial dari nama bila ikon gagal |
| Gerak | Default tanpa gerak nonesensial. Bila kelak diaktifkan, satu durasi bersama dan hentikan saat Reduce Motion atau sinyal belum pasti |

**Replaces**

Ukuran per layar yang tidak terpusat, pengaturan warna langsung dari penyedia dan label yang dibentuk di dalam logika navigasi.

**Enforcement**

Uji matriks komponen untuk setiap status, ukur batas klik dan bandingkan pohon aksesibilitas. Kaitkan ke pemeriksaan lokal. Peralihan sistem dan VoiceOver tetap diverifikasi langsung.

**Rollout**

Gunakan sejak S06 pada semua kontrol shell. Gunakan jendela hasil S02 untuk cek komponen mandiri, lalu ulangi pada susunan S07.

**Exceptions**

Kontrol native macOS mempertahankan metrik sistem. Area kerja lebih kecil mengalahkan minimum, dengan semua aksi wajib tetap terjangkau.

**Value sourcing**

| Aksi | Nilai keluaran | Sumber |
| --- | --- | --- |
| Tema | Palet dan gerak | Perubahan sistem yang lolos G00 dan token di atas |
| Render kontrol | Nama dan penanda | Kamus shell atau metadata S11, fokus dan pemilihan Navigator |
| Tata letak | Ukuran efektif | Area kerja host, skala Retina dan token pt |

**Critical test scenarios**

- AC-02, AC-26 · Aktifkan kontrol dengan keyboard, ubah tema saat fokus berada di tombol. Periksa nama dan fokus tanpa gerak.
- AC-08, AC-28 · Bandingkan batas klik dan ruang tersisa pada minimum dan perubahan skala.

## Build plan

T1 memerlukan prasyarat di atas. Tiap langkah berikut memakai hasil langkah sebelumnya. Setelah perubahan, ulangi uji tahap terdampak.

1. **T1** · Definisikan token dan kamus. Periksa satu tombol + dari label sampai keluaran VoiceOver (AC-02, AC-26)
2. **T2** · Terapkan indikator terpisah dan state interaksi pada kontrol rel. Ukur target, fokus dan seleksi di kedua tema (AC-08, AC-26)
3. **T3** · Uji pergantian tema sistem, Retina dan Reduce Motion. Simpan hasil penyesuaian metrik sebagai acuan regresi (AC-26, AC-28)

## Consequences

**Positive**

- Kontrol dapat berubah tema tanpa kehilangan state.

**Negative / tradeoffs**

- Perubahan token memerlukan pengujian ulang semua konsumen.

## Follow-up

- [ ] Bandingkan hanya pola chrome dengan kedua PNG bila tersedia. Catat perubahan token beserta bukti S16.

## References

**Project sources**

- [Blood Workspace Shell PRD v1.1](../../plan/workpaces.md) §5.1, 5.2, 5.3, 5.4, 8.1 dan §9.

**Practices & standards**

- Token desain semantik dan pengujian visual.

**Links**

- [Apple · NSScreen.visibleFrame](https://developer.apple.com/documentation/appkit/nsscreen/visibleframe) · Periksa kembali area terlihat saat konfigurasi berubah, termasuk ruang Dock dan menu.

Rujukan Apple memberi konteks macOS. Dukungan Blood Native UI tetap memerlukan pembuktian G00.
