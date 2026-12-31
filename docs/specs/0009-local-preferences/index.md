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

G06a · data lama terlindung. Pilihan pulih saat mulai ulang. Data rusak diamankan, versi asing dan preferensi asli pada mode sementara tetap identik.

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

Perubahan toggle memperbarui UI lalu mencoba simpan segera. Tulis nilai terbaru yang valid ke temp unik, periksa write, sinkronisasi dan tutup sebelum penggantian atomik. Evaluasi `std.sys.AtomicFile` dan `commit_durable_staged` dari 0001. Pastikan temp satu direktori. Jika gagal sebelum rename, batalkan temp dan pertahankan berkas lama. Bila SyncDir gagal setelah rename, verifikasi ulang berkas dan jangan mengklaim rollback. Sebelum commit yang dapat mengganti data sah, siapkan satu salinan valid terakhir yang terverifikasi, terpisah dari backup data rusak. Jika gagal membuatnya, hentikan penulisan. Saat hasil akhir belum pasti, tandai belum terkonfirmasi, coba simpan lagi. Bila API tidak memenuhi perilaku, evaluasi temp dan rename eksplisit melalui std.sys dalam Blood dan ulangi kasus uji. Jangan hapus salinan terakhir yang valid. Tampilkan “Perubahan belum tersimpan” serta Coba Lagi di area tetap terlihat sekalipun status disembunyikan. Bersihkan pesan hanya setelah keberhasilan menyimpan nilai terbaru.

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
| Beri tahu | Pesan dan aksi | Kategori kegagalan baca atau tahap commit terakhir |

**Critical test scenarios**

- AC-03, AC-25 · Simpan toggle di R, buka U lalu buka kembali R dan cocokkan profil.
- AC-09, AC-20 · Uji data hilang, korup, versi asing, migrasi bila ada, gagal baca dan gagal tulis. Bandingkan hash asli dan backup. Pada default sementara catat nol operasi preferensi asli termasuk ketika keluar.

## Build plan

T1 memerlukan prasyarat di atas. Tiap langkah berikut memakai hasil langkah sebelumnya. Setelah perubahan, ulangi uji tahap terdampak.

1. **T1** · Hubungkan pemilihan profil, load dan toggle ke Beranda. Periksa default, perubahan langsung dan pemisahan R serta U (AC-03, AC-25)
2. **T2** · Pasang penulis atomik dengan injeksi U sebelum dan sesudah penggantian. Bandingkan berkas, dirty dan pesan sesudah retry (AC-03, AC-20)
3. **T3** · Tambahkan perlindungan skema dan backup sebelum menulis. Verifikasi byte asli, versi tidak dikenal dan jalur gagal backup (AC-09, AC-20)
4. **T4** · Hubungkan peluncuran sementara sebelum load. Buktikan tidak ada akses preferensi asli, catat langkah pemulihan dan ulangi peluncuran normal (AC-09, AC-25)

## Consequences

**Positive**

- Data asing dan nilai aktif tidak hilang karena penulisan yang gagal.

**Negative / tradeoffs**

- Backup dan konfirmasi tahap commit menambah operasi disk. Ukur dampaknya pada startup.

## Follow-up

- [ ] Validasi format, argumen lokal dan perilaku AtomicFile sebelum mengunci resep pemulihan S17.
