# 0013. Komposisi tampilan kontekstual

**Date**: 2026-12-31  
**Status**: Proposed

## Summary

Uji dua susunan dari penyedia yang sama. Tukar kontribusi visual, aksi, status dan fokus bersama tujuan.

[S13](../scope/integration.md#s13) · FEATURE · Tracer Bullet · Beta · [PRD v1.1](../../plan/workpaces.md) §4.4, 5.1, 5.3, 5.4, 7.4  
SH-05, SH-06, SH-07, SH-10, SH-15, SH-16, SH-18

**Dependencies**

[S12](../scope/integration.md#s12) ([0012](0012-generic-sessions/index.md)). Penyedia dan ownership sesi terbukti.

## Context

Judul, toolbar dan area samping mempunyai masa hidup yang harus sama dengan konten. Menyembunyikan status mengubah ruang tersedia.

Konfigurasi uji yang sama perlu membuktikan dua bentuk tanpa menambah penyedia.

## Requirements

**User stories**

- Sebagai pengguna, saya ingin kembali dari panel ke tampilan lengkap tanpa ruang atau aksi dari tujuan lama.

**Acceptance criteria**

G08b · dua konfigurasi pulih. Setiap ruang opsional kembali penuh saat dilepas. Panel, bilah tersembunyi dan ukuran minimum tidak menyisakan aksi atau fokus lama. Nama terbaru tampil dan aksi usang ditolak meski SessionId tetap sama.

Kriteria lintas tahap di bawah diuji sejauh jalurnya tersedia. Bukti penuh mengikuti §10.

| ID | Build | Kriteria lulus PRD §9 |
| --- | --- | --- |
| AC-05 | U | Pemilihan ulang tidak mereset nilai. B pulih setelah panel ditutup. Nilai A tetap, hanya A yang aktif pada akhir uji. |
| AC-06 | U | ID valid pertama menang, ikon memakai inisial bila perlu, nama sama dapat dibedakan. Pilihan dan nilai mengikuti ID, revisi lama diabaikan. |
| AC-16 | U | Konten, judul, aksi, fokus dan input tetap milik B. Tidak ada sesi tambahan atau resource sementara tersisa. |
| AC-17 | U | Satu panel, satu tujuan kembali, satu Esc. Fokus pulih atau menuju kontrol pengganti yang valid. |
| AC-19 | U | Hanya tujuan terlihat yang merespons. Setiap event diproses satu kali. Nilai A tidak berubah dan penghitung kerja visual A tidak bertambah. |
| AC-26 | R/U | Nama, peran, pilihan dan error terbaca. Fokus terlihat, urutan dua arah benar dan tampilan tersembunyi tidak terjangkau. |
| AC-28 | U | Tidak ada ruang kosong bekas sidebar atau inspector, aksi usang, teks status lama, atau fokus tersisa. Konteks yang dipulihkan benar. |

## Options considered

### Option 1: Satu susunan per tujuan efektif

Hitung ulang seluruh slot dan pasang dalam satu putaran. (basis: PRD §4.4, 5.1, 5.3, 5.4, 7.4 dan Komposisi satu tampilan aktif)

**Pros**

- Slot yang tidak ada langsung kembali ke ruang konten.

**Cons**

- Perubahan kecil ikut menghitung susunan.

### Option 2: Diff per slot dengan penyelesaian bersama

Hitung hanya slot berubah sebelum menampilkan hasil. (basis: alternatif desain untuk PRD §4.4, 5.1, 5.3, 5.4, 7.4)

**Pros**

- Mengurangi pembaruan komponen berat.

**Cons**

- Perlu menguji lebih banyak kombinasi invalidasi dan pelepasan.

## Decision

**Chosen option**: Option 1: Satu susunan per tujuan efektif. (basis: PRD §4.4, 5.1, 5.3, 5.4, 7.4)

ContentHost menerima kontribusi buram dari satu penyedia U dan menyusun slot bersama shell. Navigator tetap menjadi pemilik tujuan.

## Rationale

Jumlah slot kecil. Proyeksi penuh memudahkan AC-28 dan memungkinkan pengujian satu pemilik melalui AC-16.

## Feature design

**Data model sketch**

Komposisi terikat pada tujuan, generation dan SessionId jika ada. Satu konten wajib. Label tambahan judul, satu aksi, sidebar, inspector dan teks status opsional. Nilai kontrol hanya ada di penyedia.

**State transitions**

Saat tujuan efektif berubah, cabut rute lama dan hitung susunan baru. Full memakai seluruh sisa ruang. Context meminta satu area sisi, satu aksi dan teks. Variasikan kiri lalu kanan dan lepas terpisah. Panel memakai susunan shell sendiri. Pulang menghitung ulang kontribusi dari sesi hidup.

**Key invariants**

Bersamaan dengan konten, ganti judul, aksi, lebar sisi, status, indikator aktif, focus key dan pohon aksesibilitas. Slot tak diminta berukuran nol termasuk gap. Tanpa status, tidak ada tinggi atau teks lama. Judul aplikasi selalu diawali nama descriptor terbaru yang diterima untuk AppId itu. Penyedia boleh menambahkan label setelah nama. Saat rename, perbarui judul aktif tanpa mengganti sesi, nilai atau fokus. Saat panel tampil, pertahankan judul panel dan hitung ulang judul aplikasi ketika kembali. Status global selalu memuat jumlah bila terlihat.

**Security model**

Ikuti [RC2 di 0004](0004-shell-domain-contracts/index.md). Sebelum memanggil penyedia, cocokkan SessionId, mountSeq dan kunci aksi yang diikat saat pemasangan dengan kontribusi efektif. Pencabutan membatalkan semua rute lama, termasuk saat memasang ulang kunci aksi yang sama. Slot generik tidak mengetahui jenis aplikasi atau field bisnis.

**Ukuran minimum**

Kurangi area aman, rel, toolbar dan status yang terlihat. Gunakan blok uji sisi yang bisa menyusut mengikuti ruang, usulan maksimal seperempat lebar tersisa per sisi. Prioritaskan keterjangkauan kontrol, uji judul panjang dan ukur ulang setelah tema atau skala berubah.

**API surface**

| Aksi internal | Masukan | Hasil | Jika gagal |
| --- | --- | --- | --- |
| Compose | Tujuan efektif, kontribusi opsional dan viewport | Satu susunan baru | Abaikan kontribusi kedaluwarsa |
| Invoke | SessionId, mountSeq dan kunci aksi asal | Satu aksi pemilik aktif | Aksi lama ditolak |
| RemoveSlot | Slot hilang dari kontribusi | Ruang dan fokus dikembalikan | Fallback 0008 jika fokus lama hilang |

**Value sourcing**

| Aksi | Nilai keluaran | Sumber |
| --- | --- | --- |
| Judul | Teks toolbar | Panel atau Home dari kamus shell. Aplikasi dari nama terbaru pada snapshot tepercaya dan label opsional kontribusi aktif |
| Layout | Ruang konten dan aksi | Token, viewport, visibilitas status dan kontribusi aktif. Konfigurasi U berasal dari peta privat per AppId dan generation [RC4 di 0012](0012-generic-sessions/index.md), terpisah dari AppDescriptor dan revision |
| Status | Jumlah dan teks kontekstual | Trusted dan kontribusi aktif saja |

**Critical test scenarios**

- AC-06 · Beri label tambahan pada Context, ganti nama saat aktif dan ulangi saat panel terbuka. Pastikan judul memuat nama terbaru saat aplikasi terlihat, nilai dan fokus tetap mengikuti ID. Abaikan rename dari revisi usang.
- AC-19, AC-28 · Tahan aksi Context, lalu pasang Full dan Context lagi dalam SessionId yang sama dengan kunci aksi sama. Pastikan mountSeq berubah dan revision sumber tetap. Lepaskan aksi lama. Penghitung pemanggilan, nilai, tujuan dan fokus tetap. Aksi baru diterima tepat sekali.
- AC-28 · Ulangi Full ke Context kiri, kanan, lepas satu per satu, panel, kembali dan Full. Uji pada minimum dengan status aktif serta tersembunyi.
- AC-16, AC-19, AC-26 · Coba panggil aksi lama dan telusuri Tab serta VoiceOver. Tidak boleh ada aksi atau node lama.

## Build plan

T1 memerlukan prasyarat di atas. Tiap langkah berikut memakai hasil langkah sebelumnya. Setelah perubahan, ulangi uji tahap terdampak.

1. **T1** · Tambahkan proyeksi seluruh slot dari sesi aktif. Bandingkan frame penuh dan kontekstual dengan penyedia yang sama. Uji rename saat aktif dan di balik panel (AC-05, AC-06, AC-28)
2. **T2** · Cabut aksi dan ruang saat kontribusi hilang. Bandingkan batas sebelum dan sesudah serta tolak aksi usang lintas pemasangan dalam satu sesi (AC-16, AC-19, AC-28)
3. **T3** · Ulangi penggantian panel, status tersembunyi dan ukuran minimum. Simpan tangkapan layar U berlabel simulasi dan jejak fokus (AC-17, AC-26, AC-28)

## Consequences

**Positive**

- Ownership toolbar dan fokus dapat diperiksa pada frame yang sama.

**Negative / tradeoffs**

- Rekomposisi perlu diukur pada target perpindahan §8.2.

## Follow-up

- [ ] Ulangi komposisi ketika hasil pembukaan lama disuntikkan di S14.

## References

**Project sources**

- [Blood Workspace Shell PRD v1.1](../../plan/workpaces.md) §4.4, 5.1, 5.3, 5.4, 7.4 dan §9.

**Practices & standards**

- Komposisi satu tampilan aktif.

**Links**

Tidak ada tautan eksternal khusus keputusan ini. Acuan perilaku berasal dari PRD.
