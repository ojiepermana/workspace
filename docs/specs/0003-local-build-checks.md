# 0003. Standar kode dan pemeriksaan lokal

**Date**: 2026-12-31  
**Status**: In Progress

## Summary

Turunkan konvensi dan pemeriksaan dari proyek nyata. Batasi pada alur Blood yang dibutuhkan shell.

[S03](../scope/foundation.md#s03) · CROSS-CUTTING · Tracer Bullet · Beta · [PRD v1.1](../../plan/workpaces.md) §2, 3, 8.1, 10  
SH-12, SH-19

**Dependencies**

[S02](../scope/foundation.md#s02) ([0002](0002-project-foundation/index.md)). Manifest dan paket aktual.

## Context

[Aturan Workspace](../../AGENTS.md) menetapkan Bloodlang dan Blood Native UI. Pemeriksaan struktur paket baru dapat memakai nama aktual sesudah S02.

Graf saja tidak menunjukkan aset yang disalin saat packaging.

## Requirements

**User stories**

- Sebagai pemelihara, saya ingin mendeteksi pelanggaran batas R sebelum menjalankan UI.

**Acceptance criteria**

G01b · pemeriksaan dapat diulang. Aturan proyek dapat dibaca dan pemeriksaan lokal mendeteksi dependensi terlarang tanpa mencampur profil.

Kriteria lintas tahap di bawah diuji sejauh jalurnya tersedia. Bukti penuh mengikuti §10.

| ID | Build | Kriteria lulus PRD §9 |
| --- | --- | --- |
| AC-10 | R | Tidak ada Tables, Notes, library atau loader PoC, penyedia uji, data uji maupun path absolut ke checkout. |
| AC-25 | R | Shell mandiri, profil terpisah, nol upaya jaringan oleh shell dan nol proses Mini App. |

## Options considered

### Option 1: Pemeriksaan berlapis sejak awal

Terapkan daftar izin pada dependensi dan inspeksi artefak lokal. (basis: PRD §2, 3, 8.1, 10 dan Pemeriksaan berlapis atas graf dan artefak)

**Pros**

- Memberi hasil jelas per target.

**Cons**

- Daftar izin perlu mengikuti pin host.

### Option 2: Review manifest dan bundle secara manual

Tinjau perubahan dependensi satu per satu setiap rilis. (basis: alternatif desain untuk PRD §2, 3, 8.1, 10)

**Pros**

- Mudah dimulai pada proyek kecil.

**Cons**

- Sulit mendeteksi kebocoran transitif berulang.

## Decision

**Chosen option**: Option 1: Pemeriksaan berlapis sejak awal. (basis: PRD §2, 3, 8.1, 10, Apple Bundle.bundleIdentifier)

Jadikan hasil pemeriksaan sumber dan artefak bagian dari resep lokal. Hindari penambahan layanan CI atau tooling yang tidak diperlukan.

## Rationale

AC-10 mencakup dependensi tertaut langsung dan isi bundle. Bukti dari dua permukaan menutup celah yang berbeda.

## Standard definition

**Canonical pattern**

Contoh aturan graf `R → bootstrap → shell → domain` sah. `R → bootstrap → penyedia uji` gagal, termasuk melalui dependensi perantara. U boleh menambahkan paket simulasi di akar. Kedua target harus memakai revisi inti yang sama.

**Replaces**

Pemeriksaan daftar import saja dan pemeriksaan simbol saja. Belum ada kode lama untuk dimigrasikan.

**Enforcement**

Pertahankan aturan proyek yang ada. Setelah `/audit` atas scaffold aktual, rekam konvensi paket, penamaan, lokasi uji, urutan pemeriksaan Blood, kontrak error dan perintah yang terbukti. Jadikan kegagalan pemeriksaan tipe, uji, target arm64, perbandingan inti, aset dan linker sebagai hasil gagal. Bukti yang hilang belum lulus.

**Rollout**

Terapkan sejak paket pertama dan ulangi pada perubahan pin, target atau sumber. Tempatkan data kontrol negatif di ruang uji terisolasi.

**Exceptions**

Dependensi UI native resmi yang terdaftar dari S01 diperbolehkan. Tidak ada pengecualian untuk PoC, loader, profil silang dan penyedia uji pada R.

**Value sourcing**

| Aksi | Nilai keluaran | Sumber |
| --- | --- | --- |
| Evaluasi | Graf aktual dan acuan | Manifest dan resolusi terkunci S02 serta daftar host S01 |
| Periksa rilis | Temuan dependensi, aset dan path | Isi bundle, laporan penautan dan metadata binary |

**Critical test scenarios**

- AC-10 · Graf sah diterima. Masukkan hubungan transitif uji ke salinan graf terpisah dan pastikan ditolak.
- AC-25 · Dua identitas yang menunjuk satu profil harus menggagalkan pemeriksaan.

## Build plan

T1 memerlukan prasyarat di atas. Tiap langkah berikut memakai hasil langkah sebelumnya. Setelah perubahan, ulangi uji tahap terdampak.

1. **T1** · Catat lewat `/audit` aturan dan perintah dari S02. Ulangi pemeriksaan pada proyek bersih (AC-10)
2. **T2** · Susun pemeriksaan lokal dan bandingkan paket sah dengan kontrol negatif terisolasi untuk dependensi, profil dan path (AC-10, AC-25)
3. **T3** · Jalankan rangkaian yang sama dari lokasi kedua dan simpan ringkasan per target (AC-10, AC-25)

## Consequences

**Positive**

- Perubahan dependensi terdeteksi sebelum pengemasan akhir.

**Negative / tradeoffs**

- Pembaruan paket host yang sah memerlukan review daftar izin.

## Follow-up

- [x] Sertakan cara memperbarui daftar izin berdasarkan bukti G00a dalam petunjuk lokal.

## References

**Project sources**

- [Blood Workspace Shell PRD v1.1](../../plan/workpaces.md) §2, 3, 8.1, 10 dan §9.

**Practices & standards**

- Pemeriksaan berlapis atas graf dan artefak.

**Links**

- [Apple · Bundle.bundleIdentifier](https://developer.apple.com/documentation/foundation/bundle/bundleidentifier) · Identitas berasal dari CFBundleIdentifier pada properti bundle.

Rujukan Apple memberi konteks macOS. Dukungan Blood Native UI tetap memerlukan pembuktian G00b pada S16.
