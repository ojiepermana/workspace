# 0015. Diagnostik lokal dan kegagalan simpan

**Date**: 2026-12-31  
**Status**: Proposed

## Summary

Pisahkan pesan kegagalan, retensi log dan pemulihan saat keluar dengan sesi hidup. Batasi data pada informasi operasional.

[S15](../scope/quality.md#s15) · CROSS-CUTTING · Tracer Bullet · Beta · [PRD v1.1](../../plan/workpaces.md) §7.5, 7.6, 8.1  
SH-01, SH-08, SH-09, SH-11, SH-14, SH-19

**Dependencies**

[S10](../scope/preferences.md#s10) ([0010](0010-window-restoration.md)), [S12](../scope/integration.md#s12) ([0012](0012-generic-sessions/index.md)). Jalur keluar dengan sesi dan profil tersimpan. Koordinasi opsional dengan [0014](0014-failure-recovery.md).

## Context

Kesalahan sumber, tampilan dan berkas dapat bersamaan. Pencatatan berlebihan dapat menyimpan isi pengguna.

Ruang log terbatas dan proses harus tetap berjalan jika direktori tidak dapat ditulis.

## Requirements

**User stories**

- Sebagai pengguna, saya ingin mengetahui dampak kegagalan dan dapat mengulang penyimpanan bahkan ketika status disembunyikan.

**Acceptance criteria**

G09b · kegagalan simpan aman. Pesan tetap dapat ditindaklanjuti tanpa status. Berkas terakhir aman, retensi terbatas dan gangguan log tidak menghentikan shell. Modal tetap terjangkau dari Dock dan retry tidak merusak cadangan terakhir.

Kriteria lintas tahap di bawah diuji sejauh jalurnya tersedia. Bukti penuh mengikuti §10.

| ID | Build | Kriteria lulus PRD §9 |
| --- | --- | --- |
| AC-09 | U | Tampil kondisi gagal atau daftar tepercaya sesuai §4.1. Coba Lagi dapat memulihkan sumber dan tampilan. Preferensi rusak memakai default. |
| AC-20 | U | Perubahan sesi bertahan, pesan terlihat, berkas lama valid. Setelah berhasil, pesan hilang dan preferensi pulih. Jalur keluar mengikuti §7.5. |
| AC-22 | R/U | Selama proses hidup hanya ada satu jendela dan konteks tetap ada. Setiap jalur keluar melepaskan sesi sekali. Peluncuran baru mulai dari Beranda. |
| AC-24 | U | Nol sesi, referensi fokus sesi dan langganan per sesi. Jumlah pelepasan sama dengan jumlah sesi yang dibuat, tanpa pelepasan ganda saat keluar. |
| AC-25 | R | Shell mandiri, profil terpisah, nol upaya jaringan oleh shell dan nol proses Mini App. |
| AC-27 | U | “Aplikasi tidak dapat dibuka” tampil dengan dua aksi yang berfungsi. Tidak ada sesi setengah jadi. Entri lain tetap dapat digunakan. |

## Options considered

### Option 1: Pesan bertipe dengan log lokal terbatas

Pisahkan kategori dan pemilik retry. Tulis hanya field yang diizinkan. (basis: PRD §7.5, 7.6, 8.1 dan Minimisasi data dan retensi terbatas)

**Pros**

- Dapat diuji dengan kesalahan berlapis.

**Cons**

- Membutuhkan rotasi dan pengujian waktu.

### Option 2: Laporan lokal saat diminta

Simpan ringkasan di memori lalu ekspor diagnostik lokal saat pengguna meminta. (basis: alternatif desain untuk PRD §7.5, 7.6, 8.1)

**Pros**

- Mengurangi penulisan.

**Cons**

- Riwayat menjelang terminasi hilang dan menambah aksi pengguna.

## Decision

**Chosen option**: Option 1: Pesan bertipe dengan log lokal terbatas. (basis: PRD §7.5, 7.6, 8.1, Apple MacOS Library Directory Details)

Gunakan satu skema diagnostik dengan pemilik error tetap pada komponen asal. Log bersifat opsional bagi keberhasilan tindakan.

## Rationale

Penanganan per kategori menjaga pesan simpan tetap terlihat saat sumber pulih. Retensi per profil membatasi dampak penyimpanan lokal.

## Standard definition

**Canonical pattern**

Contoh rekaman yang diizinkan `waktu UTC · preferensi · P_WRITE · simpan · gagal`. Kategori sumber, descriptor, pembukaan, preferensi dan jendela memiliki kode stabil, operasi dan hasil terbatas. Pesan UI menyebut dampak serta aksi lokal. Pisahkan identitas pemulihan menurut kategori, masa hidup dan permintaan. Beri area pesan di luar bilah status dan akses dari keyboard serta VoiceOver. Jangan menutup panel. Saat exit gagal gunakan modal 0010.

**Replaces**

Satu pesan global yang saling menimpa, dump error mentah, isi kontrol, ketikan, dokumen, data pribadi, path pengguna, nilai sesi dan telemetri.

**Enforcement**

Hanya terima lima field terstruktur. Uji pembacaan balik dan larang string bebas. Terapkan usulan §7.6 sebesar 5 MB desimal total per profil termasuk arsip dan umur paling lama 7 hari. Bersihkan pada startup dan rotasi. Sebelum append, hapus yang kedaluwarsa dan pangkas yang tertua hingga muat. Jadwalkan pemeriksaan batas waktu saat proses lama hidup. Bila batas tak dapat dijaga hentikan penulisan log, hindari rekursi dan lanjutkan shell.

**Rollout**

Gunakan sejak S15 pada semua jalur error. U menyediakan sumber waktu dan kegagalan I/O terkontrol. Jalankan ulang jalur preferensi dengan sesi aktif dan tersembunyi.

**Exceptions**

Tanpa pengecualian untuk isi pengguna. Bukti uji sintetis AC-11 disimpan terpisah dari log runtime.

**Value sourcing**

| Aksi | Nilai keluaran | Sumber |
| --- | --- | --- |
| Rekam | Waktu, kategori, kode, operasi dan hasil | Jam sistem atau jam U dan pemetaan enum kegagalan lokal |
| Pangkas | Umur dan ukuran total | Jam saat ini dikurangi waktu catatan dan jumlah byte semua log profil |
| Pulihkan | Pesan, visibilitas dan aksi | Status pemilik dan hasil retry kategori terkait, terpisah dari visibilitas bilah |

**Critical test scenarios**

- AC-09, AC-20, AC-27 · Paksa sumber dan simpan gagal bersamaan. Pemulihan sumber tidak menghilangkan “Perubahan belum tersimpan”.
- AC-20, AC-22, AC-24 · Keluar setelah gagal rename, retry sukses atau Keluar Tanpa Menyimpan. Ulangi setelah minimize dan Cmd+Q dengan dua sesi. Cocokkan handle modal, fokus keyboard setelah Dock dan urutan release. Pada kegagalan SyncDir berulang, bandingkan hash backup melintasi relaunch.
- AC-25 · Uji 7 hari dan sesaat sesudahnya, tepat 5 MB dan lebih satu byte, gagal tulis log serta batas antarprofil. Buka R tanpa profil pengembangan.

## Build plan

T1 memerlukan prasyarat di atas. Tiap langkah berikut memakai hasil langkah sebelumnya. Setelah perubahan, ulangi uji tahap terdampak.

1. **T1** · Rutekan lima kategori ke area pesan dan log. Periksa pesan independen melalui keyboard saat bilah tersembunyi (AC-09, AC-20, AC-27)
2. **T2** · Pasang filter field, rotasi dan retensi per profil. Gunakan data sintetis di batas waktu serta ukuran, direktori gagal tulis dan cek ketiadaan isi terlarang (AC-09, AC-25)
3. **T3** · Suntik gagal penggantian berkas U. Periksa berkas lama, nilai di memori, retry dan relaunch. Ulangi dua pilihan keluar dengan sesi aktif dan tersembunyi. Uji RC1 dari [0005](0005-window-lifecycle.md) bersama RC3 dari [0009](0009-local-preferences/index.md) dan pisahkan hasil gagal rename dari gagal SyncDir (AC-20, AC-22, AC-24)
4. **T4** · Uji pemulihan kategori bersilang melalui masukan sintetis jika S14 belum tersedia dan periksa isolasi profil. Ulangi pada jalur nyata saat S16. Periksa log tidak memicu permintaan jaringan (AC-09, AC-20, AC-25, AC-27)

## Consequences

**Positive**

- Setiap retry mempunyai pemilik yang jelas.

**Negative / tradeoffs**

- Retensi dan filter menyisakan informasi terbatas saat mendiagnosis masalah.

## Follow-up

- [ ] Sertakan ukuran, umur tertua dan temuan pemeriksaan isi log di bukti §8.1.

## References

**Project sources**

- [Blood Workspace Shell PRD v1.1](../../plan/workpaces.md) §7.5, 7.6, 8.1 dan §9.

**Practices & standards**

- Minimisasi data dan retensi terbatas.

**Links**

- [Apple · MacOS Library Directory Details](https://developer.apple.com/library/archive/documentation/FileManagement/Conceptual/FileSystemProgrammingGuide/MacOSXDirectories/MacOSXDirectories.html) · Panduan arsip Apple untuk lokasi Application Support pengguna dan pemisahan sumber daya bundle.

Rujukan Apple memberi konteks macOS. Dukungan Blood Native UI tetap memerlukan pembuktian G00b pada S16.
