# 0009. Preferensi lokal dan perlindungan berkas

**Date**: 2026-12-31  
**Status**: Proposed

## Summary

Simpan pilihan bilah status secara atomik dan sediakan pemulihan lokal. Jangan simpan panel, daftar atau sesi.

[S09](../../scope/preferences.md#s09) · FEATURE · Tracer Bullet · Beta · [PRD v1.1](../../../plan/workpaces.md) §4.2, 7.2, 7.5, 8.1  
SH-09, SH-19

**Dependencies**

[S08](../../scope/shell.md#s08) ([0008](../0008-navigation-input/index.md)). Aksi visibilitas dan profil valid.

## Requirements

**User stories**

- Sebagai pengguna, saya ingin pilihan langsung terlihat, bertahan setelah peluncuran ulang dan tetap aman ketika data lama tidak dapat dibaca.

**Acceptance criteria**

G06a · data lama terlindung. Pilihan pulih saat mulai ulang. Data rusak diamankan, versi asing dan preferensi asli pada mode sementara tetap identik. Backup terkonfirmasi bertahan setelah dua kegagalan SyncDir dengan peluncuran ulang di antaranya.

Kriteria lintas tahap di bawah diuji sejauh jalurnya tersedia. Bukti penuh mengikuti §10.

| ID | Build | Kriteria lulus PRD §9 |
| --- | --- | --- |
| AC-03 | R | Pada pembukaan pertama, posisi baru dan pilihan bilah status pulih. Pada pembukaan kedua, ukuran normal baru juga pulih. Keduanya menampilkan Beranda tanpa panel lama. |
| AC-09 | U | Tampil kondisi gagal atau daftar tepercaya sesuai §4.1. Coba Lagi dapat memulihkan sumber dan tampilan. Preferensi rusak memakai default. |
| AC-20 | U | Perubahan sesi bertahan, pesan terlihat, berkas lama valid. Setelah berhasil, pesan hilang dan preferensi pulih. Jalur keluar mengikuti §7.5. |
| AC-25 | R | Shell mandiri, profil terpisah, nol upaya jaringan oleh shell dan nol proses Mini App. |

## Decision

**Chosen option**: Option 1: Satu dokumen berversi dengan penulis tunggal. (basis: PRD §4.2, 7.2, 7.5, 8.1, Apple MacOS Library Directory Details)

Usulkan `preferences.json` lokal UTF8 di profil 0002. Gunakan satu penulis serial dan satu kebijakan izin untuk seluruh sumber perubahan, termasuk geometri dan keluar.

## Rationale

[Alasan dan pilihan yang dipertimbangkan](rationale.md).

## Feature design

**Data model sketch**

Skema awal 1. schemaVersion bilangan bulat wajib, showStatusBar boolean wajib default true, normalFrame opsional berisi x, y, width, height angka terbatas dalam pt (tanpa NaN atau tak hingga) dengan ukuran positif. Posisi negatif sah untuk monitor kiri. Jangan simpan panel, daftar, sesi atau nilai kontrol. State memori memuat mode, nilai aktif, nilai terakhir terkonfirmasi dan dirty.

**State transitions**

Periksa opsi peluncuran sebelum membuka preferensi. Normal → Dirty saat nilai berubah → Clean hanya setelah commit terkonfirmasi. Gagal → Dirty dengan Coba Lagi. Mode terlindung dan sementara mengubah memori saja tanpa menjadwalkan simpan.

**Key invariants**

Periksa versi sebelum decode skema. Berkas hilang memakai default. Berkas rusak dipertahankan byte demi byte sebagai salinan pemulihan unik yang diverifikasi sebelum penggantian. Bila penyalinan atau pembacaan gagal, gunakan default terlindung dan beri tahu pengguna. Versi lebih baru atau tidak dikenal memakai default terlindung dengan pemberitahuan. Hanya versi lama yang dikenali boleh dimigrasikan setelah validasi masukan dan keluaran. Belum ada pendahulu yang ditetapkan.

**Security model**

Gunakan Application Support pengguna yang dipilih identitas build, berkas privat dan temp di direktori yang sama. Usulan argumen lokal `--temporary-defaults` melewati pembacaan dan penulisan berkas asli termasuk saat keluar. Argumen tidak mengaktifkan U. Catat perintah peluncuran proses baru yang terbukti di Mac.

**Protokol simpan**

Perubahan toggle memperbarui UI lalu mencoba simpan segera. Tampilkan “Perubahan belum tersimpan” dan Coba Lagi di area yang tetap terlihat ketika bilah status disembunyikan. Bersihkan pesan hanya setelah nilai terbaru berhasil dikonfirmasi. Evaluasi `std.sys.AtomicFile` dan `commit_durable_staged` dari 0001. Buktikan pemisahan kegagalan sebelum rename dan pada SyncDir. Jika tidak memadai, uji urutan eksplisit melalui std.sys dalam Blood.

### RC3 · Backup terkonfirmasi dan retry lintas proses

Bedakan nilai aktif di memori, kandidat di disk dan versi terakhir yang penyimpanannya terkonfirmasi. Lolos parsing hanya membuktikan format. Gunakan satu berkas pemulihan privat per profil, `preferences.pending`, di direktori yang sama. Isinya salinan persis dari versi terkonfirmasi sebelum percobaan pertama atau penanda bahwa belum pernah ada berkas valid. Simpan terpisah dari arsip data rusak.

1. Sebelum penggantian pertama, tulis backup ke temp privat, verifikasi dan sinkronkan isinya. Publikasikan secara atomik tanpa menimpa penanda lama lalu sinkronkan direktori. Validasi dukungan operasi ini sebelum G06a. Jika gagal, hentikan operasi sebelum mengubah target. Jika sudah ada, verifikasi dan sinkronkan ulang salinan yang sama beserta direktori sebelum meneruskan. Jangan mengisinya kembali dari target yang belum terkonfirmasi.
2. Tulis nilai terbaru yang valid ke temp unik satu direktori. Selesaikan penulisan, sinkronisasi dan penutupan sebelum rename atomik. Kegagalan sebelum rename membatalkan temp dan mempertahankan target lama.
3. Bila rename berhasil tetapi `SyncDir` gagal, target mungkin sudah berubah. Pertahankan nilai aktif, dirty, pesan dan backup awal. Catat tahap kegagalan, tanpa klaim rollback. Setiap retry tetap memakai backup yang sama, termasuk setelah dua kegagalan beruntun.
4. Setelah target terverifikasi dan direktori tersinkron, masuk fase finalisasi. Hapus penanda dan sinkronkan direktori kembali. Jika penghapusan gagal, ulangi dari penghapusan. Jika penanda terhapus tetapi SyncDir terakhir gagal, ulangi hanya SyncDir. Selama finalisasi pertahankan dirty dan pesan, tahan penulisan target serta pembuatan backup baru. Konfirmasikan versi yang baru ditulis setelah finalisasi sukses. Jika pengguna mengubah nilai selama menunggu, simpan perubahan terbaru sebagai transaksi berikut sebelum membersihkan pesan.
5. Saat mulai normal, periksa mode dan perlindungan versi terlebih dahulu. Jika penanda sudah hilang setelah restart, gunakan target valid yang telah disinkronkan sebelum penghapusan. Jika penanda masih ada atau muncul kembali, pulihkan nilai terkonfirmasi dari backup, atau default bila sebelumnya belum ada berkas valid. Beri tahu pengguna bahwa simpan terakhir belum pasti. Jangan mempromosikan kandidat hanya karena dapat dibaca. Coba Lagi menyimpan nilai aktif sesi saat ini. Jika backup tidak dapat diverifikasi, gunakan default terlindung, beri peringatan dan pertahankan semua berkas. Mode sementara melewati seluruh berkas preferensi termasuk backup. Mode versi asing tidak menulis atau membersihkan apa pun.

Keluar Tanpa Menyimpan tidak menghapus backup transaksi yang belum selesai. Percobaan ulang di sesi yang sama menggunakan nilai aktif terbaru. Setelah restart, tampilkan nilai yang dipulihkan sebelum pengguna memilih perubahan baru.

**API surface**

| Aksi internal | Masukan | Hasil | Jika gagal |
| --- | --- | --- | --- |
| Load | Profil dan mode peluncuran | Preferences, mode dan peringatan | Default aman menurut kelas error |
| ChangeStatus | Boolean baru | Proyeksi segera, dirty jika boleh tulis | Nilai aktif tetap pada kegagalan |
| Save atau Retry | Nilai aktif terkini dan izin | Konfirmasi commit | Pertahankan nilai dan peringatan, tanpa retry tak terbatas |

**Value sourcing**

| Aksi | Nilai keluaran | Sumber |
| --- | --- | --- |
| Mulai | Versi dan status | Dokumen valid profil, hasil migrasi tervalidasi atau default §4.2 |
| Tulis | Isi, jalur dan izin | State aktif, frame normal S10, identitas S02 dan mode hasil Load |
| Pulihkan setelah rename | Nilai terakhir terkonfirmasi atau default, status belum pasti | Backup dalam preferences.pending atau penanda belum ada data. Pertahankan sampai target terverifikasi dan direktori tersinkron. Catat tahap finalisasi di memori |
| Beri tahu | Pesan dan aksi | Kategori kegagalan baca atau tahap commit terakhir |

**Critical test scenarios**

- AC-20 · Mulai dengan nilai A terkonfirmasi. Simpan B lalu gagalkan SyncDir setelah rename. Catat hash backup A. Ulangi sekali dalam proses yang sama, lalu dalam skenario baru lakukan dua kegagalan dengan relaunch di antaranya. Pulihkan A, pilih B kembali, pastikan hash A tetap identik hingga retry sukses. Setelah sukses, cek pesan hilang, penanda bersih dan B pulih pada peluncuran berikut. Ulangi tanpa berkas awal serta dengan backup tak terbaca.
- AC-20 · Pisahkan kegagalan SyncDir setelah penghapusan penanda dari kegagalan setelah rename. Pada retry di proses yang sama, pastikan hanya direktori disinkronkan hingga sukses dan perubahan berikut tidak hilang. Simulasikan restart dengan penanda muncul kembali (A) dan tetap hilang (B). Uji pula kegagalan publikasi backup sebelum target disentuh.
- AC-03, AC-25 · Simpan toggle di R, buka U lalu buka kembali R dan cocokkan profil.
- AC-09, AC-20 · Uji data hilang, korup, versi asing, migrasi bila ada, gagal baca dan gagal tulis. Bandingkan hash asli dan backup. Pada default sementara catat nol operasi preferensi asli termasuk ketika keluar.

## Build plan

T1 memerlukan prasyarat di atas. Tiap langkah berikut memakai hasil langkah sebelumnya. Setelah perubahan, ulangi uji tahap terdampak.

1. **T1** · Hubungkan pemilihan profil, load dan toggle ke Beranda. Periksa default, perubahan langsung dan pemisahan R serta U (AC-03, AC-25)
2. **T2** · Pasang penulis atomik dengan injeksi U sebelum dan sesudah penggantian. Bandingkan berkas, dirty dan pesan sesudah retry (AC-03, AC-20)
3. **T3** · Tambahkan perlindungan skema dan backup sebelum menulis. Verifikasi byte asli, versi asing dan jalur gagal backup. Ulangi RC3 pada SyncDir gagal beruntun dengan dan tanpa relaunch serta kegagalan finalisasi (AC-09, AC-20)
4. **T4** · Hubungkan peluncuran sementara sebelum load. Buktikan tidak ada akses preferensi asli, catat langkah pemulihan dan ulangi peluncuran normal (AC-09, AC-25)

## Consequences

**Positive**

- Data asing dan nilai aktif tidak hilang karena penulisan yang gagal.

**Negative / tradeoffs**

- Backup dan konfirmasi tahap commit menambah operasi disk. Ukur dampaknya pada startup.

## Follow-up

- [x] Validasi format, argumen lokal dan perilaku AtomicFile sebelum mengunci resep pemulihan S17.
