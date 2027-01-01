# 0016. Stabilitas sesi dan aksesibilitas

**Date**: 2026-12-31
**Status**: Proposed

## Summary

Uji beban pergantian, pembersihan resource dan alur keyboard dengan VoiceOver pada shell lengkap.

[S16](../scope/quality.md#s16) · FEATURE · Tracer Bullet · Beta · [PRD v1.1](../../plan/workpaces.md) §3.1, 4.3, 5.4, 7.4, 8.1, 9.3
SH-01, SH-04, SH-06, SH-10, SH-14, SH-17, SH-18 · AC-08, AC-11, AC-12, AC-19, AC-22, AC-23, AC-24, AC-26, AC-28 · Alihan S01 juga mencakup SH-09, SH-12 dan AC-01, AC-03, AC-10, AC-20, AC-21

**Dependencies**

[S14](../scope/quality.md#s14) ([0014](0014-failure-recovery.md)), [S15](../scope/quality.md#s15) ([0015](0015-local-diagnostics.md)). Injeksi kesalahan dan penghitung stabil.

## Context

Penghitung yang tetap tidak cukup untuk membuktikan aksesibilitas. Tampilan tersembunyi bisa saja masih menerima aksi atau dibacakan.

Pengukuran memori tanpa pemanasan dan jumlah sesi awal tidak dapat dibandingkan.

## Requirements

**User stories**

- Sebagai penguji, saya ingin membedakan kebocoran sesi dari variasi memori dan membuktikan semua alur utama bisa diselesaikan tanpa mouse.

**Acceptance criteria**

G09c · wajib sesudah G00b, siap validasi rilis. Sesudah 1.000 perpindahan hanya dua sesi pernah dibuat. Setelah penghapusan seluruh referensi sesi nol. Alur utama dapat diselesaikan tanpa mouse. Sebelum G09c, kalibrasi membedakan frame terlihat dari input yang sudah diterima.

Kriteria lintas tahap di bawah diuji sejauh jalurnya tersedia. Bukti penuh mengikuti §10.

| ID | Build | Kriteria lulus PRD §9 |
| --- | --- | --- |
| AC-01 | R | Satu jendela, Beranda kosong, nol ikon aplikasi. + dan roda gigi tersedia di MiniDock. |
| AC-03 | R | Pada pembukaan pertama, posisi baru dan pilihan bilah status pulih. Pada pembukaan kedua, ukuran normal baru juga pulih. Keduanya menampilkan Beranda tanpa panel lama. |
| AC-08 | U | Semua entri terjangkau dengan keyboard. Fokus terlihat dan pindah sesuai §5.2 tanpa mengubah pilihan aktif. + dan roda gigi tetap tersedia. |
| AC-10 | R | Tidak ada Tables, Notes, library atau loader PoC, penyedia uji, data uji maupun path absolut ke checkout. |
| AC-11 | U | Tanpa restart, rebuild atau perubahan inti, C mempertahankan nilai dan fokus logisnya sampai dihapus. Nilai A dan B tidak terpengaruh. Beranda kembali dengan A dan B. Catat ID C dan identitas binary sebagai bukti. |
| AC-12 | U | B tetap aktif. Sesi A dilepas tepat sekali bersama fokus, aksi, timer dan langganannya. |
| AC-19 | U | Hanya tujuan terlihat yang merespons. Setiap event diproses satu kali. Nilai A tidak berubah dan penghitung kerja visual A tidak bertambah. |
| AC-20 | U | Perubahan sesi bertahan, pesan terlihat, berkas lama valid. Setelah berhasil, pesan hilang dan preferensi pulih. Jalur keluar mengikuti §7.5. |
| AC-21 | R | Ukuran normal terakhir dipertahankan atau disesuaikan agar muat. Judul, kontrol macOS, + dan Pengaturan terjangkau. |
| AC-22 | R/U | Selama proses hidup hanya ada satu jendela dan konteks tetap ada. Setiap jalur keluar melepaskan sesi sekali. Peluncuran baru mulai dari Beranda. |
| AC-23 | U | Total sesi yang dibuat tetap dua, masukan tetap responsif dan penghitung resource tidak terus bertambah. Laporkan tren memori. |
| AC-24 | U | Nol sesi, referensi fokus sesi dan langganan per sesi. Jumlah pelepasan sama dengan jumlah sesi yang dibuat, tanpa pelepasan ganda saat keluar. |
| AC-26 | R/U | Nama, peran, pilihan dan error terbaca. Fokus terlihat, urutan dua arah benar dan tampilan tersembunyi tidak terjangkau. |
| AC-28 | U | Tidak ada ruang kosong bekas sidebar atau inspector, aksi usang, teks status lama, atau fokus tersisa. Konteks yang dipulihkan benar. |

## Options considered

### Option 1: Jejak siklus deterministik dan pengujian perangkat

Gabungkan penghitung U dengan pengamatan VoiceOver serta pengukuran proses. (basis: PRD §4.3, 5.4, 7.4, 8.1, 9.3 dan Pengujian siklus berulang dan observasi perangkat)

**Pros**

- Menangkap masalah state dan perilaku host.

**Cons**

- Memerlukan operator dan lingkungan terkendali.

### Option 2: Pengamatan proses dan pengujian manual saja

Catat memori dan respons setelah perjalanan panjang. (basis: alternatif desain untuk PRD §4.3, 5.4, 7.4, 8.1, 9.3)

**Pros**

- Sedikit instrumentasi.

**Cons**

- Sulit mengidentifikasi referensi dan langganan yang tidak dilepas.

## Decision

**Chosen option**: Option 1: Jejak siklus deterministik dan pengujian perangkat. (basis: PRD §4.3, 5.4, 7.4, 8.1, 9.3, Apple NSScreen.visibleFrame)

Jalankan dua rangkaian terpisah. U mengukur siklus internal, R dan U memeriksa pengalaman nyata. Gunakan pembanding lingkungan yang sama sebelum G10.

## Rationale

AC-23 dan AC-24 mensyaratkan jumlah persis, sementara AC-26 memerlukan pembacaan native. Kedua bukti saling melengkapi.

## Feature design

**Data model sketch**

Rekaman U mengikat identitas build, langkah, create, release, live, focusRefs, subscriptions, timer, event per tujuan, physical footprint dan respons. Sampel visual mencatat tema, skala, ukuran serta izin input.

**State transitions**

Profil segar → buka dua ID → pemanasan tanpa sesi baru → 1.000 perpindahan → kosong sah → keluar. Pisahkan uji hapus tersembunyi, penambahan ulang serta percobaan keluar langsung agar tidak mencampur baseline.

**Key invariants**

Tepat dua create sampai pengosongan. Tidak ada pertumbuhan resource berkelanjutan dan tidak ada kerja visual hidden. Setelah pengosongan live, referensi fokus sesi, aksi, timer dan langganan sesi nol. Release sama dengan create dan tidak berubah saat keluar. Catat tren footprint tanpa menetapkan ambang baru.

**Security model**

Penghitung berada di U. R diperiksa secara eksternal. Gunakan data sintetis dan tangkapan layar U berlabel simulasi.

**RC6 · Prasyarat pengukuran**

Sebelum G00b dan G09c, uji [protokol pengukuran 0017](0017-release-validation/verify.md#rc6) pada pasangan R dan U. Rekam waktu mulai, frame yang benar-benar terlihat, dan konfirmasi input pada tujuan yang sesuai. Amati R dari luar. Gunakan kontrol U terpisah untuk memisahkan dua kejadian terakhir. Cocokkan PID dengan sampel CPU dan physical footprint. Lampirkan jejak, ketelitian waktu dan hasil kontrol. Jika kejadian tidak dapat dibedakan, tahan G09c dan perbaiki cara ukur. Jalankan kembali kalibrasi pada kandidat G10.

**Matriks perangkat**

Uji Retina, minimum, fullscreen, perubahan monitor, sleep, wake, pergantian tema dan Reduce Motion. Pada tiap profil telusuri Home, lima menu, panel, tindakan pemulihan dan, bila tersedia, daftar serta field. Ulangi dengan Tab dua arah, Enter, Spasi, Cmd+, dan Esc. Bandingkan nama, peran, pilihan, pesan kesalahan, urutan dan fokus terlihat. Pastikan tidak ada kontrol wajib terpotong, fokus pada node hilang atau akses ke tampilan lama. Periksa konsistensi saat hide dan minimize.

**API surface**

| Aksi internal | Masukan | Hasil | Jika gagal |
| --- | --- | --- | --- |
| Sample | Langkah dan identitas U | Penghitung serta footprint | Sampel hilang membatalkan kesimpulan tren |
| Inspect | Fokus, tujuan dan konfigurasi Mac | Peran, label dan tindakan nyata | Ketidakcocokan ditautkan ke langkah reproduksi |

**Value sourcing**

| Aksi | Nilai keluaran | Sumber |
| --- | --- | --- |
| Hitung | Jumlah hidup dan selisih pelepasan | Ledger per SessionId dan hitungan independen referensi ContentHost |
| Profil | Tren setelah pemanasan | Pembacaan physical footprint proses dari pengamat macOS per PID pada awal, tiap 100 perpindahan dan akhir |
| Nilai akses | Urutan dan keterbacaan | Observasi VoiceOver, screenshot dan jejak keyboard |

**Critical test scenarios**

- AC-23, AC-24 · Ulangi rangkaian bila tren terus naik. Cari sisa referensi dan ukur ulang setelah perbaikan.
- AC-19, AC-26 · Ketik, klik, tekan Spasi dan shortcut saat A tersembunyi. Pantau event dan kerja visual A serta pohon aksesibilitas.

## Build plan

T1 memerlukan prasyarat di atas. Ambil hasil T1 sampai T4 sebagai masukan T5. Bila temuan T5 membutuhkan perubahan, buka kembali pemiliknya dan ulangi T1 sampai T5 yang terpengaruh sebelum menilai G09c. Setelah perubahan, ulangi uji tahap terdampak.

1. **T1** · Kalibrasi ledger dengan AC-11 dan penghapusan tersembunyi. Mulai profil baru dua sesi dan ambil baseline sesudah pemanasan (AC-11, AC-12, AC-19, AC-23)
2. **T2** · Jalankan 1.000 pergantian dan catat sampel. Kosongkan sah lalu keluar. Cocokkan hitungan dan jejak visual (AC-19, AC-23, AC-24)
3. **T3** · Kalibrasikan pengamatan RC6. Jalankan matriks perangkat R dan U, termasuk kegagalan lintas kategori S14 serta S15. Khusus U, uji kedua layout dan daftar 100 entri. Rekam hasil aksesibilitas dan geometri (AC-08, AC-22, AC-26, AC-28)
4. **T4** · Reproduksi penyimpangan, perbaiki pada pemilik terkait dan ulangi rangkaian terdampak termasuk kontrol kalibrasi untuk masukan G00b dan G09c (AC-19, AC-23, AC-24, AC-26)

5. **T5** · G00b · Ulangi V1–V6 terintegrasi, tuntaskan celah host, tetapkan API serta batas macOS sebelum G09c (AC-01, AC-03, AC-10, AC-20, AC-21, AC-22, AC-26)

<a id="g00b"></a>

## Gerbang host G00b

Gelombang 06 menyalin tanggung jawab S01 lama secara utuh. Sesudah S14 dan S15 serta tugas stabilitas, S16 memiliki [V1 sampai V6](0001-technical-feasibility/verify.md#g00b) pada produk R dan U menurut profil. S16 menutup seluruh baris sebelum G09c. S17 perlu G00b dan G09c. Periksa ulang keputusan API dan minimum produk untuk rilis. Bila bukti wajib gagal, kembalikan pekerjaan ke scope pemilik untuk koreksi lalu ulangi pengukuran terdampak.

| Sisa dari S01 | Pengukuran pada host terintegrasi | Pemilik koreksi |
|---|---|---|
| T1 dan T2, V1 dan V3 | Bangun ulang luring arm64, satu jendela dan profil terisolasi. Ulangi tiga pemicu, tahan tulis lalu gagalkan. Uji ulang RC1 dari minimize dengan Dock, fokus dan kedua keputusan, data nyata dan pelepasan tunggal | S02, S05, S15 |
| T2, V2 | Buka ulang saat aktif, hide, minimize, Dock dan sleep sistem lalu wake. Pertahankan PID, handle, sesi dan fokus, tolak input terarah yang tidak mengaktifkan jendela tersembunyi. Pantau host secara pasif dan buktikan tepat satu aksi setelah pulih | S05, S08 |
| T3, V4 | Drag tanpa resize, fullscreen, layar Retina dan layar kedua, pindah skala, cabut saat hidup lalu saat wake dan buka kembali | S05, S10 |
| T4, V5 | V5 gagal pada probe. Ulangi host, lima menu Indonesia, Edit, pintasan, drag dan ukuran minimum. Laporkan celah ke Blood UI, uji perbaikan pada pin baru | S06, S08 |
| T4, V6 | Uji fokus, urutan keyboard, nama dan peran VoiceOver, tema langsung dan Reduce Motion | S06, S08, S16 |
| T5 | Bila perlu bandingkan opsi kedua. Tetapkan adapter, API akhir dan macOS minimum terverifikasi. Catat bukti OS tertua, matriks per pin dan profil, risiko dan regresi sesudah koreksi | S16 |

Catat satu baris per hasil dan versi dengan [panduan native](../../experiments/s01/native-session.md). Kondisi tertahan termasuk tes input yang membangunkan target, layar tambahan belum ada dan host baru mengunci layar. Bukti probe tetap historis. Hasil yang belum diuji atau gagal menahan G00b. Pertahankan kalibrasi RC6, beban, diagnostik dan seluruh syarat G09c.

## Consequences

**Positive**

- Membedakan regresi sumber daya, input dan aksesibilitas.

**Negative / tradeoffs**

- Inspeksi VoiceOver tidak dapat diganti dengan snapshot pohon saja.

## Follow-up

- [ ] Simpan baseline sesudah perbaikan dan serahkan lingkungan terukur untuk S17.

## References

**Project sources**

- [Blood Workspace Shell PRD v1.1](../../plan/workpaces.md) §3.1, 4.3, 5.4, 7.4, 8.1, 9.3 dan §9.

**Practices & standards**

- Pengujian siklus berulang dan observasi perangkat.

**Links**

- [Apple · NSScreen.visibleFrame](https://developer.apple.com/documentation/appkit/nsscreen/visibleframe) · Periksa kembali area terlihat saat konfigurasi berubah, termasuk ruang Dock dan menu.

Rujukan Apple memberi konteks macOS. Dukungan Blood Native UI tetap memerlukan pembuktian G00b pada S16.
