# 0001. Kelayakan teknis Blood Native UI

**Date**: 2026-12-31  
**Status**: Accepted

## Summary

Buktikan kemampuan minimum untuk membangun pada S01. Tetapkan jalur host sementara dan batas pemakaiannya. [Hasil G00a](../../../plan/development-waves/S01/final-report.md) mengesahkan jalur awal. Validasi native lengkap menjadi kewajiban S16.

[S01](../../scope/foundation.md#s01) · ARCHITECTURE · Tracer Bullet · Beta · [PRD v1.1](../../../plan/workpaces.md) §3, 3.1, 4.3, 5.4, 7.5  
SH-01, SH-09, SH-10, SH-12, SH-18

**Dependencies**

Tanpa pendahulu. G00a memakai Mac arm64 dan CLT. S16 menyediakan dua layar, Retina, VoiceOver dan matriks OS untuk G00b.

## Requirements

**User stories**

- Sebagai pengembang, saya perlu mengulang satu putaran buka, pindah dan keluar sebelum memilih pemilik event loop.

**Acceptance criteria**

G00a · dasar build. Terima adopsi V1 dan bukti pin, arm64, satu jendela serta jalur keluar V3 F termasuk RC1. Jalankan verifikasi lokal, review independen dan tes sebelum kelulusan. Batas minimum OS dan keputusan API akhir ditentukan pada G00b di S16 sebelum G09c dan S17.

G00a cukup menilai jalur probe pada AC-01, AC-10, AC-20 dan AC-22. S16 memegang AC-03, AC-21 dan AC-26 serta pengulangan seluruh AC terkait untuk produk pada G00b. Seluruh AC tetap berlaku pada produk sesuai profil. [Protokol bertahap](verify.md) memetakan pemilik bukti dan syarat penghentian.

| ID | Build | Kriteria lulus PRD §9 |
| --- | --- | --- |
| AC-01 | R | Satu jendela, Beranda kosong, nol ikon aplikasi. + dan roda gigi tersedia di MiniDock. |
| AC-03 | R | Pada pembukaan pertama, posisi baru dan pilihan bilah status pulih. Pada pembukaan kedua, ukuran normal baru juga pulih. Keduanya menampilkan Beranda tanpa panel lama. |
| AC-10 | R | Tidak ada Tables, Notes, library atau loader PoC, penyedia uji, data uji maupun path absolut ke checkout. |
| AC-20 | U | Perubahan sesi bertahan, pesan terlihat, berkas lama valid. Setelah berhasil, pesan hilang dan preferensi pulih. Jalur keluar mengikuti §7.5. |
| AC-21 | R | Ukuran normal terakhir dipertahankan atau disesuaikan agar muat. Judul, kontrol macOS, + dan Pengaturan terjangkau. |
| AC-22 | R/U | Selama proses hidup hanya ada satu jendela dan konteks tetap ada. Setiap jalur keluar melepaskan sesi sekali. Peluncuran baru mulai dari Beranda. |
| AC-26 | R/U | Nama, peran, pilihan dan error terbaca. Fokus terlihat, urutan dua arah benar dan tampilan tersembunyi tidak terjangkau. |

Penerimaan lengkap AC-03, AC-21 dan AC-26 dicatat di S16 G00b. Tabel ini mempertahankan teks produk untuk keterlacakan.

## Decision

**Chosen option**: Option 1: Runner dengan kebijakan eksplisit. (basis: PRD §3, 3.1, 4.3, 5.4, 7.5, sumber paket lokal, Apple NSWindow.screen, Apple NSScreen.visibleFrame)

Sesuai [aturan proyek](../../../AGENTS.md), prioritaskan komponen dan API Blood UI yang tersedia. Bila perlu, susun kontrol khusus dari primitif Blood UI. Dokumentasikan keterbatasan dan usulkan perbaikan pada Blood UI sebelum mengganti pendekatan.

Gunakan opsi 1 sementara dengan keputusan keluar eksplisit di adapter Blood UI. Pisahkan reducer keputusan keluar dari host. Setiap perubahan pin mengulang tes lokal yang terdampak. Saat perilaku wajib gagal, isolasi jalur bermasalah, simpan profil, pulihkan adapter dan pin terakhir yang teruji dan ulangi bukti. Opsi 2 memerlukan pembuktian setara serta usulan perbaikan Blood UI terlebih dahulu. Otorisasi mengganti stack tetap terpisah.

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

Bandingkan [arsip native F](../../../experiments/s01/README.md#bukti-native-f) dengan kriteria G00a dan tulis masalah host yang tersisa untuk S16.

**Value sourcing**

| Aksi | Nilai keluaran | Sumber |
| --- | --- | --- |
| Mulai | Arsitektur, versi toolchain dan OS | Manifest, laporan versi aktual, metadata binary dan sistem Mac uji |
| Amati pada S16 | Urutan sinyal, posisi pt dan kontrol terbaca | Jejak event, pengukuran area kerja dan catatan operator VoiceOver |
| Pilih jalur | Pin sementara dan masalah host | G00a menyimpan batas. G00b mengesahkan jalur API dan minimum OS melalui V1 sampai V6 |

**Critical test scenarios**

- G00a F dan pengulangan G00b · AC-20, AC-22 · Pada tiap jalur keluar, gagalkan simpan terakhir di percobaan lokal. RC1 mencakup Cmd+Q saat jendela diminimalkan. Periksa pemulihan jendela, akses keyboard pada modal, Dock dan penutupan tepat sekali.
- G00b S16 · AC-03, AC-21 · Geser tanpa resize, ubah skala, fullscreen dan lepas monitor. Bandingkan frame normal dengan yang dipulihkan.
- AC-01, AC-10 · Gunakan bundle V1 yang diterima. S16 mengulang V1 pada integrasi, memeriksa menu dan kontrol tanpa mouse termasuk AC-26.

## Build plan

T1 memerlukan prasyarat di atas. Tiap langkah berikut memakai hasil langkah sebelumnya. Setelah perubahan, ulangi uji tahap terdampak.

1. **T1** · Cocokkan versi, pin paket UI, CLT dan arsitektur. Adopsi bukti V1 sesuai checklist S01 (AC-01, AC-10)
2. **T2** · Buktikan simpan normal, gagal dan RC1 pada F. Catat batas adapter dan cara memulihkan pin (AC-20, AC-22)


Pemetaan keputusan build-first. T2 lama dibatasi ke V3 di F. V2 dan pengulangan V3, T3 lama (V4), T4 lama (V5 dan V6) serta T5 lama (keputusan akhir dan opsi kedua) masuk [S16 T5](../0016-stability-accessibility.md#build-plan) sebagai pekerjaan terbuka. Pekerjaan yang dipindahkan tetap menanggung AC yang sama.

## Consequences

**Positive**

- Tim bisa menguji build dengan pin nyata dan membatalkan adapter sementara bila kontrak host gagal.

**Negative / tradeoffs**

- Membutuhkan Mac interaktif, layar tambahan dan waktu pembandingan dua jalur bila perlu.

## Follow-up

- [ ] Di S16 G00b, perbarui keputusan 0002, 0005, 0006, 0008, 0010, 0015 dan estimasi berdasarkan hasil native. Catat versi tertua yang diuji dan minimum yang disepakati secara terpisah.
