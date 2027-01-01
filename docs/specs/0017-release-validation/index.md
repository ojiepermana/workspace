# 0017. Validasi rilis mandiri

**Date**: 2026-12-31  
**Status**: Proposed

## Summary

Validasi bundle bersih, isolasi, operasi luring, regresi, pengukuran dan bukti penerimaan v1.

[S17](../../scope/quality.md#s17) · FEATURE · Tracer Bullet · GA · [PRD v1.1](../../../plan/workpaces.md) §2, 3, 8.1, 8.2, 9, 10  
SH-01 hingga SH-19

**Dependencies**

[S16](../../scope/quality.md#s16) ([0016](../0016-stability-accessibility.md)). G00b dan G09c harus lulus sebelum S17. Kandidat bersih dan alat pengukuran yang sudah dikalibrasi.

## Requirements

**User stories**

- Sebagai pemilik rilis, saya memerlukan bukti per syarat bahwa shell kosong berfungsi mandiri dan inti yang sama dapat melayani ID baru di U.

**Acceptance criteria**

G10 · paket penerimaan lengkap. Verifikasi kembali matriks native di pasangan akhir setelah G00b dan G09c. Seluruh SH, AC dan §8.1 lulus pada profil yang tepat, pengukuran §8.2 ditinjau dan paket bukti §10 lengkap. Bukti AC-02 tersedia per PID R dan U. Hasil waktu memakai alat yang lolos kalibrasi.

Seluruh kriteria di bawah wajib diuji pada kandidat akhir. R/U memerlukan dua hasil terpisah. Tidak ada pengecualian untuk jalur yang belum tersedia.

| ID | Build | Kriteria lulus PRD §9 |
| --- | --- | --- |
| AC-01 | R | Satu jendela, Beranda kosong, nol ikon aplikasi. + dan roda gigi tersedia di MiniDock. |
| AC-02 | R/U | Pesan sama, daftar tetap, fokus kembali ke pemicu yang benar. Tidak ada akses jaringan. |
| AC-03 | R | Pada pembukaan pertama, posisi baru dan pilihan bilah status pulih. Pada pembukaan kedua, ukuran normal baru juga pulih. Keduanya menampilkan Beranda tanpa panel lama. |
| AC-04 | U | Beranda berpindah dari menunggu ke kosong lalu berisi. Jumlah 0 → 1 → 2. Tidak ada sesi dibuka otomatis. |
| AC-05 | U | Pemilihan ulang tidak mereset nilai. B pulih setelah panel ditutup. Nilai A tetap, hanya A yang aktif pada akhir uji. |
| AC-06 | U | ID valid pertama menang, ikon memakai inisial bila perlu, nama sama dapat dibedakan. Pilihan dan nilai mengikuti ID, revisi lama diabaikan. |
| AC-07 | U | Kasus pertama langsung ke Beranda. Kasus kedua mempertahankan panel sampai ditutup. Keduanya melepas sesi dan fokus lama. |
| AC-08 | U | Semua entri terjangkau dengan keyboard. Fokus terlihat dan pindah sesuai §5.2 tanpa mengubah pilihan aktif. + dan roda gigi tetap tersedia. |
| AC-09 | U | Tampil kondisi gagal atau daftar tepercaya sesuai §4.1. Coba Lagi dapat memulihkan sumber dan tampilan. Preferensi rusak memakai default. |
| AC-10 | R | Tidak ada Tables, Notes, library atau loader PoC, penyedia uji, data uji maupun path absolut ke checkout. |
| AC-11 | U | Tanpa restart, rebuild atau perubahan inti, C mempertahankan nilai dan fokus logisnya sampai dihapus. Nilai A dan B tidak terpengaruh. Beranda kembali dengan A dan B. Catat ID C dan identitas binary sebagai bukti. |
| AC-12 | U | B tetap aktif. Sesi A dilepas tepat sekali bersama fokus, aksi, timer dan langganannya. |
| AC-13 | U | SessionId baru, nilai awal bersih, event lama diabaikan. |
| AC-14 | U | Dua hasil rusak tidak memajukan revisi atau membuang nilai A. Pemulihan berhasil. Hanya daftar kosong sah yang melepas A tepat sekali. |
| AC-15 | U | Pesan gagal hilang tanpa membuat ulang sesi. Kegagalan lama tidak menimpa keberhasilan revisi 8. |
| AC-16 | U | Konten, judul, aksi, fokus dan input tetap milik B. Tidak ada sesi tambahan atau resource sementara tersisa. |
| AC-17 | U | Satu panel, satu tujuan kembali, satu Esc. Fokus pulih atau menuju kontrol pengganti yang valid. |
| AC-18 | U | Beranda pertama berstatus Ready, meminta pengguna memilih aplikasi dan menunjukkan jumlah 1 tanpa memilih B. Setelah B hilang muncul Beranda kosong. |
| AC-19 | U | Hanya tujuan terlihat yang merespons. Setiap event diproses satu kali. Nilai A tidak berubah dan penghitung kerja visual A tidak bertambah. |
| AC-20 | U | Perubahan sesi bertahan, pesan terlihat, berkas lama valid. Setelah berhasil, pesan hilang dan preferensi pulih. Jalur keluar mengikuti §7.5. |
| AC-21 | R | Ukuran normal terakhir dipertahankan atau disesuaikan agar muat. Judul, kontrol macOS, + dan Pengaturan terjangkau. |
| AC-22 | R/U | Selama proses hidup hanya ada satu jendela dan konteks tetap ada. Setiap jalur keluar melepaskan sesi sekali. Peluncuran baru mulai dari Beranda. |
| AC-23 | U | Total sesi yang dibuat tetap dua, masukan tetap responsif dan penghitung resource tidak terus bertambah. Laporkan tren memori. |
| AC-24 | U | Nol sesi, referensi fokus sesi dan langganan per sesi. Jumlah pelepasan sama dengan jumlah sesi yang dibuat, tanpa pelepasan ganda saat keluar. |
| AC-25 | R | Shell mandiri, profil terpisah, nol upaya jaringan oleh shell dan nol proses Mini App. |
| AC-26 | R/U | Nama, peran, pilihan dan error terbaca. Fokus terlihat, urutan dua arah benar dan tampilan tersembunyi tidak terjangkau. |
| AC-27 | U | “Aplikasi tidak dapat dibuka” tampil dengan dua aksi yang berfungsi. Tidak ada sesi setengah jadi. Entri lain tetap dapat digunakan. |
| AC-28 | U | Tidak ada ruang kosong bekas sidebar atau inspector, aksi usang, teks status lama, atau fokus tersisa. Konteks yang dipulihkan benar. |

## Decision

**Chosen option**: Option 1: Pasangan kandidat bersih dengan bukti per build. (basis: PRD §2, 3, 8.1, 8.2, 9, 10, Apple Bundle.bundleIdentifier, Apple MacOS Library Directory Details)

Gunakan hasil setiap scope untuk memilih regresi selama development. Pada G10 ulangi semua AC pada R dan U sesuai PRD, pastikan syarat wajib terpenuhi dan dokumentasikan keputusan metrik. [Protokol pengukuran dan isolasi](verify.md) menjadi bagian gerbang.

## Rationale

[Alasan dan pilihan yang dipertimbangkan](rationale.md).

## Feature design

**Data model sketch**

Satu catatan per kandidat, profil, ID syarat dan pengulangan. Simpan hash artefak, revisi inti, versi lingkungan, alat, input uji, hasil aktual, pembanding, bukti, status, masalah dan peninjau. Satu AC R/U memerlukan hasil di keduanya.

**State transitions**

Belum diuji → berjalan → lulus, gagal atau terhalang. Koreksi mengubah kandidat. Bekukan ulang pasangan dan ulangi seluruh regresi pada kandidat akhir. Simpan hasil lama sebagai riwayat saja.

**Key invariants**

Semua SH dan AC wajib terpenuhi. Semua §8.1 harus lulus. Setiap §8.2 wajib diukur dan ditinjau. Penyimpangan memuat dampak, keputusan menerima atau memperbaiki, pemilik dan bukti uji ulang. G10 tertahan sampai bukti dan keputusan lengkap.

**Security model**

R dijalankan tanpa checkout, PoC dan profil pengembangan. Instrumen pengamatan eksternal harus dapat membedakan trafik proses shell dari sistem. Jangan menambahkan mode uji di R.

**API surface**

| Aksi internal | Masukan | Hasil | Jika gagal |
| --- | --- | --- | --- |
| InspectBundle | R dan laporan dependensi | Inventaris dan pengecualian terbukti | Ketergantungan tak terjelaskan menahan G10 |
| RunCase | ID, profil dan versi | Hasil terikat artefak | Profil keliru wajib diulang |
| ReviewMetric | Sampel dan kondisi | Ringkasan serta keputusan | Data hilang memerlukan pengukuran ulang |

**Value sourcing**

| Aksi | Nilai keluaran | Sumber |
| --- | --- | --- |
| Bandingkan | Bukti kesamaan inti | Revisi, pin, konfigurasi, daftar input dan checksum R serta U |
| Nilai kualitas | Hasil setiap gerbang | Protokol verify dan matriks SH, AC serta §8 |
| Terima | Status final | Hasil seluruh profil, daftar penyimpangan dan keputusan pemilik produk |

**Critical test scenarios**

- AC-02 · Terapkan [RC5](verify.md#rc5) pada R dan U. Simpan delapan jejak menurut profil, PID, pemicu dan cara kembali.
- AC-10, AC-25 · Uji lingkungan bersih dengan pemantauan upaya jaringan lalu ulangi tanpa jaringan. Periksa juga keterkaitan langsung.
- AC-11 · Ulangi protokol 0012 pada kandidat U dan inspeksi kode inti. Jangan gunakan ID uji lama sebagai C.
- AC-23, AC-24, AC-26, AC-28 · Lampirkan tren, penghitung nol, catatan VoiceOver dan tangkapan layar.

## Build plan

T1 memerlukan prasyarat di atas. Tiap langkah berikut memakai hasil langkah sebelumnya. Setelah perubahan, ulangi uji tahap terdampak.

1. **T1** · Reproduksi bundle R dan U dari checkout bersih. Periksa kesamaan inti, profil, arsitektur, hasil penautan dan alur mandiri. Kalibrasikan pengamat jaringan RC5 dan simpan bukti §8.1 (AC-01, AC-10, AC-25)
2. **T2** · Jalankan matriks §9 menurut profil termasuk delapan kombinasi AC-02 dan AC-11 sesudah build. Rekam bukti per kasus dan ulangi pemulihan, retensi dan perangkat §8.1 (AC-01, AC-02, AC-03, AC-04, AC-05, AC-06, AC-07, AC-08, AC-09, AC-11, AC-12, AC-13, AC-14, AC-15, AC-16, AC-17, AC-18, AC-19, AC-20, AC-21, AC-22, AC-23, AC-24, AC-26, AC-27, AC-28)
3. **T3** · Ulangi [kalibrasi RC6](verify.md#rc6) untuk pasangan akhir lalu ukur lima metrik dengan prosedur verify. Pisahkan jam observasi pasif dari waktu analisis. Rekam deviasi, putuskan tindakan dan ulangi setelah koreksi (AC-01, AC-05, AC-19, AC-23, AC-24)
4. **T4** · Lengkapi petunjuk build, uji, peluncuran bersih dan recovery. Lampirkan gambar Home kosong dan Pengaturan serta dua konfigurasi U berlabel simulasi. Periksa daftar SH, AC, §8 dan kegagalan terbuka sebelum keputusan G10 (AC-01, AC-10, AC-11, AC-20, AC-25, AC-26, AC-28)

## Consequences

**Positive**

- Pemilik produk dapat mengulang pemeriksaan dengan artefak yang tepat.

**Negative / tradeoffs**

- Perubahan kecil pada kandidat dapat memerlukan observasi ulang selama delapan jam.

## Follow-up

- [ ] Catat putusan akhir, minimum macOS, toolchain aktual dan lokasi semua bukti tanpa melakukan distribusi publik.
