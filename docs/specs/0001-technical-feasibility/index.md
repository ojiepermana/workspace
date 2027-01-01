# 0001. Kelayakan teknis Blood Native UI

**Date**: 2026-12-31  
**Status**: In Progress

## Summary

Buktikan jalur jendela, kontrol dan distribusi lokal pada Mac arm64. Batasi percobaan pada perilaku native yang menentukan desain.

[S01](../../scope/foundation.md#s01) · ARCHITECTURE · Tracer Bullet · Beta · [PRD v1.1](../../../plan/workpaces.md) §3, 3.1, 4.3, 5.4, 7.5  
SH-01, SH-09, SH-10, SH-12, SH-18

**Dependencies**

Tidak ada scope pendahulu. Mac arm64, dua layar termasuk Retina, VoiceOver, dukungan versi OS dan CLT.

## Requirements

**User stories**

- Sebagai pengembang, saya perlu mengulang satu putaran buka, pindah dan keluar sebelum memilih pemilik event loop.

**Acceptance criteria**

G00 · bukti native tersedia. Tersedia hasil per percobaan §3.1, API yang bisa diulang dan versi macOS tertua yang diuji. Perilaku wajib yang gagal menahan keputusan terkait. Uji gagal simpan dari kondisi minimize juga mengembalikan modal pada jendela yang sama.

S01 menilai kemampuan yang diperlukan AC. Beranda, preferensi nyata dan pengujian sesi berada di scope lanjut. [Protokol G00](verify.md) adalah kriteria lokal.

| ID | Build | Kriteria lulus PRD §9 |
| --- | --- | --- |
| AC-01 | R | Satu jendela, Beranda kosong, nol ikon aplikasi. + dan roda gigi tersedia di MiniDock. |
| AC-03 | R | Pada pembukaan pertama, posisi baru dan pilihan bilah status pulih. Pada pembukaan kedua, ukuran normal baru juga pulih. Keduanya menampilkan Beranda tanpa panel lama. |
| AC-10 | R | Tidak ada Tables, Notes, library atau loader PoC, penyedia uji, data uji maupun path absolut ke checkout. |
| AC-20 | U | Perubahan sesi bertahan, pesan terlihat, berkas lama valid. Setelah berhasil, pesan hilang dan preferensi pulih. Jalur keluar mengikuti §7.5. |
| AC-21 | R | Ukuran normal terakhir dipertahankan atau disesuaikan agar muat. Judul, kontrol macOS, + dan Pengaturan terjangkau. |
| AC-22 | R/U | Selama proses hidup hanya ada satu jendela dan konteks tetap ada. Setiap jalur keluar melepaskan sesi sekali. Peluncuran baru mulai dari Beranda. |
| AC-26 | R/U | Nama, peran, pilihan dan error terbaca. Fokus terlihat, urutan dua arah benar dan tampilan tersembunyi tidak terjangkau. |

## Decision

**Chosen option**: Option 1: Runner dengan kebijakan eksplisit. (basis: PRD §3, 3.1, 4.3, 5.4, 7.5, sumber paket lokal, Apple NSWindow.screen, Apple NSScreen.visibleFrame)

Sesuai [aturan proyek](../../../AGENTS.md), prioritaskan komponen dan API Blood UI yang tersedia. Bila perlu, susun kontrol khusus dari primitif Blood UI. Dokumentasikan keterbatasan dan usulkan perbaikan pada Blood UI sebelum mengganti pendekatan.

Usulan bersyarat. Uji opsi 1 dahulu dengan `ClosePolicy.Ask` dan satu intent keluar. Uji opsi 2 bila jalur wajib tidak terjangkau. Pilih satu setelah semua bukti terkait terkumpul. Bila keduanya gagal, catat keterbatasan dan ajukan perbaikan pada Blood Native UI atau peninjauan syarat produk. Perubahan stack dan pemberian status lulus tanpa bukti dilarang.

## Rationale

[Alasan dan pilihan yang dipertimbangkan](rationale.md).

## Proposed stack

| Layer | Choice | Reason |
|---|---|---|
| Target | Blood 0.0.23 sebagai acuan, Mac arm64 dan CLT sesuai paket | Pisahkan versi terdokumentasi, terpasang dan diuji |
| UI | Blood Native UI, satu jendela Standard | Menjaga kontrol macOS dan menyerahkan pilihan loop pada bukti |
| Proses | Satu pemilik perubahan state pada loop UI | Mencegah keluar dan fokus diproses dua kali |
| Profil | Direktori percobaan tersendiri, tanpa sumber contoh | Hindari perubahan data PoC atau pengguna |
| Distribusi | Bundle lokal tanpa checkout | Mengungkap ketergantungan absolut sejak awal |

Seluruh percobaan berikut dijadwalkan untuk sesi development. Tidak ada bukti keberhasilan runtime di dokumen ini.

**Value sourcing**

| Aksi | Nilai keluaran | Sumber |
| --- | --- | --- |
| Mulai | Arsitektur, versi toolchain dan OS | Manifest, laporan versi aktual, metadata binary dan sistem Mac uji |
| Amati | Urutan sinyal, posisi pt dan kontrol terbaca | Jejak event, pengukuran area kerja dan catatan operator VoiceOver |
| Pilih jalur | API, batas dukungan dan masalah terbuka | Hasil V1 sampai V6 per kombinasi versi dan batas yang ditinjau dari README |

**Critical test scenarios**

- AC-20, AC-22 · Pada tiap jalur keluar, gagalkan simpan terakhir di percobaan lokal. RC1 mencakup Cmd+Q saat jendela diminimalkan. Periksa pemulihan jendela, akses keyboard pada modal, Dock dan penutupan tepat sekali.
- AC-03, AC-21 · Geser tanpa resize, ubah skala, fullscreen dan lepas monitor. Bandingkan frame normal dengan yang dipulihkan.
- AC-01, AC-10, AC-26 · Jalankan bundle di luar checkout dan periksa menu serta kontrol tanpa mouse.

## Build plan

T1 memerlukan prasyarat di atas. Tiap langkah berikut memakai hasil langkah sebelumnya. Setelah perubahan, ulangi uji tahap terdampak.

1. **T1** · Cocokkan versi, pin paket UI, CLT dan arsitektur. Bangun jendela minimal pada sesi berikut dan buktikan peluncuran mandiri V1 (AC-01, AC-10)
2. **T2** · Jalankan V2 sampai V3 termasuk pemulihan modal saat penutupan tertunda dari kondisi minimize. Bandingkan urutan event dan penghitung pelepasan (AC-20, AC-22)
3. **T3** · Jalankan V4 dengan ukuran normal tercatat dan monitor yang dilepas. Bedakan posisi frame dari ukuran konten (AC-03, AC-21)
4. **T4** · Verifikasi V5 sampai V6 di Retina dengan VoiceOver. Catat kemampuan host, pintasan dan menu yang dapat dipasang (AC-26)
5. **T5** · Jika perlu, ulangi matriks melalui opsi 2. Arsipkan keputusan tiap baris, API terpilih, keterbatasan, versi tertua teruji dan instruksi reproduksi. Tinjau ulang estimasi (AC-01, AC-03, AC-10, AC-20, AC-21, AC-22, AC-26)

## Consequences

**Positive**

- Batas host teridentifikasi sebelum bergantung pada satu jalur jendela.

**Negative / tradeoffs**

- Membutuhkan Mac interaktif, layar tambahan dan waktu pembandingan dua jalur bila perlu.

## Follow-up

- [ ] Pada G00, perbarui keputusan 0002, 0005, 0006, 0008, 0010 dan estimasi berdasarkan bukti yang tersimpan.
