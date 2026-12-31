# 0012. Sesi generik dan bukti AC-11

**Date**: 2026-12-31  
**Status**: Proposed

## Summary

Hubungkan satu ViewProvider sinkron khusus uji dengan Navigator dan ContentHost. Buktikan ID baru setelah build pada inti yang sama.

[S12](../../scope/integration.md#s12) · FEATURE · Tracer Bullet · Beta · [PRD v1.1](../../../plan/workpaces.md) §4.4, 5.1, 7.1, 7.2, 7.3, 7.4, 9.2  
SH-04, SH-05, SH-06, SH-07, SH-08, SH-10, SH-13, SH-14, SH-15, SH-17

**Dependencies**

[S11](../../scope/integration.md#s11) ([0011](../0011-app-source-snapshots/index.md)). Snapshot tepercaya, pembuatan ID saat runtime. Koordinasi opsional dengan [0010](../0010-window-restoration.md).

## Requirements

**User stories**

- Sebagai pengembang, saya ingin membuktikan satu binary uji dapat menerima ID yang belum ada saat kompilasi, tanpa menambahkan pengetahuan bisnis ke shell.

**Acceptance criteria**

G08a · bukti ID baru dan hitungan sesi. C dapat ditambah, diedit, dipindah dan dihapus pada binary yang sama. Nilai A dan B utuh dan pelepasan tepat sekali. Penggerak uji dapat mengganti data saat proses berjalan. Aktivasi lama tidak mengenai pendaftaran baru.

Kriteria lintas tahap di bawah diuji sejauh jalurnya tersedia. Bukti penuh mengikuti §10.

| ID | Build | Kriteria lulus PRD §9 |
| --- | --- | --- |
| AC-05 | U | Pemilihan ulang tidak mereset nilai. B pulih setelah panel ditutup. Nilai A tetap, hanya A yang aktif pada akhir uji. |
| AC-06 | U | ID valid pertama menang, ikon memakai inisial bila perlu, nama sama dapat dibedakan. Pilihan dan nilai mengikuti ID, revisi lama diabaikan. |
| AC-07 | U | Kasus pertama langsung ke Beranda. Kasus kedua mempertahankan panel sampai ditutup. Keduanya melepas sesi dan fokus lama. |
| AC-08 | U | Semua entri terjangkau dengan keyboard. Fokus terlihat dan pindah sesuai §5.2 tanpa mengubah pilihan aktif. + dan roda gigi tetap tersedia. |
| AC-11 | U | Tanpa restart, rebuild atau perubahan inti, C mempertahankan nilai dan fokus logisnya sampai dihapus. Nilai A dan B tidak terpengaruh. Beranda kembali dengan A dan B. Catat ID C dan identitas binary sebagai bukti. |
| AC-12 | U | B tetap aktif. Sesi A dilepas tepat sekali bersama fokus, aksi, timer dan langganannya. |
| AC-13 | U | SessionId baru, nilai awal bersih, event lama diabaikan. |
| AC-17 | U | Satu panel, satu tujuan kembali, satu Esc. Fokus pulih atau menuju kontrol pengganti yang valid. |
| AC-18 | U | Beranda pertama berstatus Ready, meminta pengguna memilih aplikasi dan menunjukkan jumlah 1 tanpa memilih B. Setelah B hilang muncul Beranda kosong. |
| AC-19 | U | Hanya tujuan terlihat yang merespons. Setiap event diproses satu kali. Nilai A tidak berubah dan penghitung kerja visual A tidak bertambah. |
| AC-22 | R/U | Selama proses hidup hanya ada satu jendela dan konteks tetap ada. Setiap jalur keluar melepaskan sesi sekali. Peluncuran baru mulai dari Beranda. |
| AC-23 | U | Total sesi yang dibuat tetap dua, masukan tetap responsif dan penghitung resource tidak terus bertambah. Laporkan tren memori. |
| AC-24 | U | Nol sesi, referensi fokus sesi dan langganan per sesi. Jumlah pelepasan sama dengan jumlah sesi yang dibuat, tanpa pelepasan ganda saat keluar. |
| AC-26 | R/U | Nama, peran, pilihan dan error terbaca. Fokus terlihat, urutan dua arah benar dan tampilan tersembunyi tidak terjangkau. |
| AC-27 | U | “Aplikasi tidak dapat dibuka” tampil dengan dua aksi yang berfungsi. Tidak ada sesi setengah jadi. Entri lain tetap dapat digunakan. |

## Decision

**Chosen option**: Option 1: Satu penyedia generik dan referensi sesi buram. (basis: PRD §4.4, 5.1, 7.1, 7.2, 7.3, 7.4, 9.2)

ContentHost menyediakan jalur tunggal untuk buka, aktifkan, jeda dan lepas. Hanya U memasang satu ViewProvider generik dengan field teks dan penghitung. A, B dan C adalah data masukan.

## Rationale

[Alasan dan pilihan yang dipertimbangkan](rationale.md).

## Feature design

**Data model sketch**

Entry dan ID mengikuti 0004. U menyimpan nilai awal teks kosong, kunci field, konfigurasi layout, penghitung input serta kerja visual di sisi penyedia. Shell hanya memegang pemetaan, focus key dan referensi buram. Ukur create, release, live, subscription, timer, fokus dan hasil sementara secara terpisah.

**State transitions**

Pemilihan pertama memindahkan Registered ke Opening. Minta satu hasil sinkron. Validasi token sebelum menerbitkan Active. Jika gagal bersihkan resource parsial dan tampilkan Failed sesuai 0014. Pemilihan ulang Active tidak mengubah apa pun. Beralih, ke Home atau panel memindahkan Active ke Inactive. Kembali memakai sesi sama. Pemilihan dari panel menghapus tujuan kembali.

**Key invariants**

Hanya ID terdaftar berhak dibuka. Untuk hidden hentikan input, animasi, rendering berkala, timer visual dan aksesibilitas. Hapus pencatatan handler visual, pertahankan nilai dan fokus logis. Tidak ada eviksi berbasis waktu. Setelah penghapusan sah atau keluar, putus rute, batalkan pekerjaan, hapus aksi, langganan, timer, referensi fokus termasuk asal, lepaskan handle tepat sekali dan akhiri generation. Tolak event yang tidak cocok dengan SessionId. Hasil yang dibuang tidak boleh melepaskan sesi sah yang lain.

**Security model**

Semua alat injeksi dan penghitung terperinci khusus U. Tidak ada jalur aktivasi dalam R. Artefak AC-11 terpisah dari log shell dan tidak merekam ketikan.

### RC4 · Penggerak skenario khusus U

Akar komposisi U memasang penggerak dalam proses. Urutan langkah uji lokal mengantrekan perubahan sumber, pengaturan penyedia atau pelepasan respons secara terpisah di sela tindakan UI. Tunggu kondisi teramati seperti revisi diterima atau fokus tujuan sebelum maju. Bila batas waktu langkah tercapai, tandai langkah gagal dan simpan urutannya. Aktivasi dan edit yang disyaratkan AC tetap melalui input sebenarnya. Penggerak tidak menulis Navigator atau sesi secara langsung.

| Perubahan U | Sasaran dan sumber | Hasil yang diizinkan |
|---|---|---|
| Keanggotaan, nama atau urutan | AppSource dalam memori, protokol [0011](../0011-app-source-snapshots/index.md) | Notifikasi dan pembacaan baru. Hanya hasil tepercaya yang mengubah daftar |
| Bentuk dan aksi | Peta konfigurasi privat ViewProvider per pasangan AppId dan generation setelah registrasi | Default Full. Context menyimpan pilihan sisi, label tambahan, satu kunci aksi dan teks status. Perbarui kontribusi sesi hidup tanpa mengubah revision atau SessionId |
| Kegagalan pembukaan | Aturan pengujian penyedia per pasangan AppId dan generation, mode normal, satu kali atau berulang | Tolak saat Open yang cocok. Hapus aturan satu kali sesudah dipakai |
| Penundaan respons | Antrean penggerak dan requestSeq atau token pembukaan asli | Lepas pesan yang sama untuk uji kedaluwarsa. Jangan mengubah token atau meminta hasil baru |

Jika pengaturan ditujukan ke entri yang sudah hilang, abaikan. Selama sesi Inactive, simpan konfigurasi untuk aktivasi berikut tanpa pekerjaan visual. Saat penghapusan, buang konfigurasi dan aturan milik generation lama. Jangan tambahkan field pengujian ke AppDescriptor, profil atau inti. Tidak ada penggerak, kanal eksternal atau sakelar simulasi dalam R.

### Protokol utama AC-11

1. Rekam identitas dan checksum binary U, revisi sumber inti, PID, waktu mulai, build dan lingkungan. Pastikan inspeksi MiniDock, Navigator dan ContentHost bebas literal ID, field bisnis dan cabang per aplikasi.
2. Sesudah build, buka `uji-a` dan `uji-b`. Isi nilai uji berbeda. Di proses itu hasilkan C dengan awalan `uji-` dan sufiks acak nonkosong dari huruf kecil ASCII dan angka. Jika berbenturan buat ulang. Rekam ID aktual dan waktu pembuatannya. Jangan mengubah berkas, rebuild atau restart.
3. Tambah C melalui penggerak RC4. Catat notifikasi, requestSeq dan penerimaan snapshot lengkap lebih baru. Buktikan tidak ada sesi baru sebelum dipilih. Buka dengan keyboard, edit dan simpan focus key logis field. Pindah ke A kemudian B.
4. Ubah nama dan urutan C ketika tersembunyi melalui pembacaan baru. Pastikan generation C tetap. Kembali dengan keyboard. Periksa SessionId C sama, fokus field pulih dan nilai A, B dan C cocok dengan pembanding dalam memori.
5. Hapus C saat aktif. Harapkan satu release C, Home Ready berjumlah dua tanpa pilihan otomatis, A dan B tetap hidup. Rekam hasil perbandingan, urutan revisi, penghitung, PID dan checksum akhir. Perubahan inti, proses atau binary membatalkan bukti.

### Regresi siklus

Jalankan semua urutan §4.4, hapus ID di balik panel dan tambahkan lagi sebelum Esc. Ulangi hide, minimize, Dock, sleep dan wake pada field terfokus sebelum tiga jalur keluar. Jalankan 1.000 perpindahan dari dua sesi yang sudah dibuka. S16 mengulang dengan pengukuran lengkap.

**API surface**

| Aksi internal | Masukan | Hasil | Jika gagal |
| --- | --- | --- | --- |
| Open | AppId, generation, selectionSeq | Referensi sesi sah atau Failed | Hasil usang dibersihkan tanpa commit |
| Activate atau Suspend | SessionId hidup dan fokus logis | Satu pemilik visual dan input | Event tanpa pemilik yang tepat diabaikan |
| Dispose | Generation, referensi opsional dan alasan | Tidak ada referensi sesi tersisa | Pemanggilan ganda tidak menambah release |
| GenerateId, hanya U | Awalan, alfabet dan himpunan ID saat ini | ID baru setelah build | Ulangi bila bertabrakan |

**Value sourcing**

| Aksi | Nilai keluaran | Sumber |
| --- | --- | --- |
| Buat | ID C dan buktinya | Generator runtime U, jam proses, identitas artefak dan PID yang sedang berjalan |
| Pertahankan | Nilai dan fokus | State penyedia per SessionId dan kunci Navigator berdasarkan ID |
| Ukur | Sesi hidup dan pekerjaan visual | Penghitung U saat create sukses, aktif, jeda dan release. Live sama dengan create dikurangi release |
| Tampilkan | Judul, jumlah dan aksi | Snapshot 0011 dan konten aktif, dilengkapi slot opsional pada S13 |

**Critical test scenarios**

- AC-11 · Simpan bukti lima langkah di atas. ID yang sudah ada saat build tidak memenuhi pengujian.
- AC-05, AC-07, AC-12, AC-13 · Edit, pilih ulang, pindah, hapus saat tersembunyi, daftar ulang dan kirim event lama. Harapkan nilai baru bersih.
- AC-19, AC-22, AC-23, AC-24 · Bandingkan penghitung saat tertutup panel, saat jendela tidak aktif dan setelah penghapusan lalu keluar.

## Build plan

T1 memerlukan prasyarat di atas. Tiap langkah berikut memakai hasil langkah sebelumnya. Setelah perubahan, ulangi uji tahap terdampak.

1. **T1** · Pasang penyedia generik U. Tempuh pilih, edit dan pilih ulang. Periksa satu create dan hasil gagal pada uji transisi tanpa sesi parsial. Injeksi penuh menyusul di S14 (AC-05, AC-06, AC-11, AC-27)
2. **T2** · Sambungkan aktivasi, jeda dan fokus ke Navigator, rel dan jendela. Ulangi matriks panel, keyboard dan visibilitas dengan dua sesi (AC-05, AC-07, AC-08, AC-17, AC-18, AC-19, AC-22, AC-26)
3. **T3** · Pasang jalur pelepasan bersama, hapus aktif, asal dan tersembunyi. Daftarkan ulang dan kirim aktivasi ikon generation lama sebelum membuka sesi baru, kemudian kirim event SessionId lama sesudahnya. Periksa penolakan RC2 dan bandingkan penghitung (AC-07, AC-12, AC-13, AC-18, AC-24)
4. **T4** · Jalankan protokol C lengkap melalui penggerak RC4 dan inspeksi tiga komponen inti. Simpan identitas binary serta jejak hasil tanpa konten field (AC-06, AC-11, AC-19)
5. **T5** · Ulangi tiga jalur keluar dan uji 1.000 perpindahan setelah pemanasan. Bandingkan tren memori dan jumlah sesi, fokus serta langganan saat daftar dikosongkan (AC-22, AC-23, AC-24)

## Consequences

**Positive**

- ID baru tidak memerlukan perubahan navigasi atau tampilan shell.

**Negative / tradeoffs**

- Jumlah sesi hidup mengikuti banyaknya entri yang pernah dibuka dan belum dihapus.

## Follow-up

- [ ] Pertahankan format bukti AC-11 untuk S16 dan buat ulang pada kandidat akhir S17.
