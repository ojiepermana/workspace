# 0011. Snapshot AppSource dan MiniDock dinamis

**Date**: 2026-12-31  
**Status**: Proposed

## Summary

Hubungkan daftar uji dalam memori ke empat keadaan Beranda dan rel berdasarkan ID. Pertahankan daftar terakhir saat pembaruan bermasalah.

[S11](../../scope/integration.md#s11) · FEATURE · Tracer Bullet · Beta · [PRD v1.1](../../../plan/workpaces.md) §4.1, 5.2, 7.2, 7.3  
SH-02, SH-03, SH-04, SH-07, SH-08, SH-10, SH-11, SH-13, SH-15

**Dependencies**

[S08](../../scope/shell.md#s08) ([0008](../0008-navigation-input/index.md)). Navigator, rel, fokus dan U siap. Koordinasi opsional dengan [0009](../0009-local-preferences/index.md).

## Requirements

**User stories**

- Sebagai pengguna, saya ingin melihat daftar yang dapat dipercaya, termasuk ketika pembaruan gagal atau ikon berubah urutan.

**Acceptance criteria**

G07 · daftar dinamis tepercaya. Revisi, duplikasi, urutan, ikon dan jumlah benar. Keyboard menjangkau 100 entri dan perubahan daftar tidak membuka sesi. Setiap perubahan sumber U meminta pembacaan baru melalui jalur yang sama dengan startup dan retry.

Kriteria lintas tahap di bawah diuji sejauh jalurnya tersedia. Bukti penuh mengikuti §10.

| ID | Build | Kriteria lulus PRD §9 |
| --- | --- | --- |
| AC-04 | U | Beranda berpindah dari menunggu ke kosong lalu berisi. Jumlah 0 → 1 → 2. Tidak ada sesi dibuka otomatis. |
| AC-06 | U | ID valid pertama menang, ikon memakai inisial bila perlu, nama sama dapat dibedakan. Pilihan dan nilai mengikuti ID, revisi lama diabaikan. |
| AC-08 | U | Semua entri terjangkau dengan keyboard. Fokus terlihat dan pindah sesuai §5.2 tanpa mengubah pilihan aktif. + dan roda gigi tetap tersedia. |
| AC-09 | U | Tampil kondisi gagal atau daftar tepercaya sesuai §4.1. Coba Lagi dapat memulihkan sumber dan tampilan. Preferensi rusak memakai default. |
| AC-11 | U | Tanpa restart, rebuild atau perubahan inti, C mempertahankan nilai dan fokus logisnya sampai dihapus. Nilai A dan B tidak terpengaruh. Beranda kembali dengan A dan B. Catat ID C dan identitas binary sebagai bukti. |
| AC-14 | U | Dua hasil rusak tidak memajukan revisi atau membuang nilai A. Pemulihan berhasil. Hanya daftar kosong sah yang melepas A tepat sekali. |
| AC-15 | U | Pesan gagal hilang tanpa membuat ulang sesi. Kegagalan lama tidak menimpa keberhasilan revisi 8. |
| AC-18 | U | Beranda pertama berstatus Ready, meminta pengguna memilih aplikasi dan menunjukkan jumlah 1 tanpa memilih B. Setelah B hilang muncul Beranda kosong. |
| AC-26 | R/U | Nama, peran, pilihan dan error terbaca. Fokus terlihat, urutan dua arah benar dan tampilan tersembunyi tidak terjangkau. |

## Decision

**Chosen option**: Option 1: Validasi sebelum commit penuh. (basis: PRD §4.1, 5.2, 7.2, 7.3)

Gunakan satu permintaan aktif. AppSource U dikendalikan data dalam memori. R mempertahankan implementasi kosong 0007. Semua hasil melewati aturan yang sama sebelum MiniDock menerima proyeksi.

## Rationale

[Alasan dan pilihan yang dipertimbangkan](rationale.md).

## Feature design

**Data model sketch**

Gunakan SourceState 0004. Respons membawa requestSeq, hasil sukses dengan snapshot dan tanda lengkap atau gagal dengan kategori. Simpan trusted terurut dan indeks AppId. Ikon opsional berupa kunci aset lokal, gunakan grafem pertama nama setelah trim bila tak tersedia.

**State transitions**

Permintaan baru membatalkan pendahulu. Untuk U yang menahan hasil, usulan timeout 5 detik dengan jam yang dapat dikendalikan uji. Timeout menutup permintaan sebagai gagal. Retry selalu memakai requestSeq baru. Tanpa trusted tampilkan Loading lalu Error atau hasil sah. Jika trusted ada, biarkan daftar serta tujuan sambil menampilkan kegagalan dan Coba Lagi.

**Key invariants**

Health sumber terpisah dari revisi. Bandingkan isi kanonik terurut termasuk nama dan kunci ikon setelah validasi. Revisi baru boleh melompati nomor. Jangan majukan revisi saat ditolak. Revisi yang belum diterapkan dapat dikirim ulang sesudah perbaikan.

**Security model**

Hanya U boleh menahan, mengganti dan merusak respons. Tolak referensi URL atau executable. Tidak ada pembacaan sumber jaringan atau registry.

### RC4 · Pemicu pembacaan dalam proses

Pada startup shell meminta hasil pertama. Saat data berubah, penggerak skenario U memutakhirkan daftar sumber di memori, lalu AppSource memberi satu notifikasi perubahan kepada shell melalui antrean lokal. Notifikasi tidak membawa daftar yang dapat langsung diterapkan. Shell meminta pembacaan baru. Gunakan jalur yang sama untuk startup, perubahan dan Coba Lagi. Setiap pemicu mengalokasikan requestSeq baru, menggantikan permintaan aktif dan membatalkan timeout lama. Hasil sukses tidak memicu pembacaan lain dengan sendirinya. R tidak memasang penggerak dan sumber kosongnya tidak menerbitkan notifikasi perubahan.

Saat pembacaan dimulai, ikat hasil dan revisi sumber pada requestSeq tersebut. Penggerak U dapat menahan atau melepaskan respons bernomor itu tanpa membuat permintaan baru. Hasil yang ditahan tetap mewakili data awalnya sekalipun sumber berubah. Bedakan penahanan dari perubahan data. Hentikan langganan dan batalkan pengiriman saat keluar. Tata letak dan injeksi kegagalan pembukaan berada di sisi penyedia U sesuai [0012](../0012-generic-sessions/index.md).

### Keputusan satu respons

| Urutan | Kondisi | Hasil |
|---|---|---|
| 1 | Permintaan bukan yang aktif, sudah kedaluwarsa atau revisi lebih tua | Abaikan tanpa mengubah status atau trusted. Untuk respons tua pada permintaan terkini, akhiri permintaan tanpa menghapus pesan yang masih berlaku |
| 2 | Gagal baca, parsial atau batas waktu | Tolak, laporkan kegagalan dan pertahankan snapshot |
| 3 | Kandidat lengkap | Lewati descriptor cacat saat menyusun kandidat. Untuk ID ganda gunakan kemunculan valid pertama. Nama sama boleh. Ikon hilang saja tidak merusak keanggotaan |
| 4 | ID tidak bisa dikenali, atau ID sah kehilangan seluruh descriptor wajib yang valid | Keanggotaan meragukan, tolak seluruh kandidat termasuk bila tidak tersisa entri valid. Descriptor cacat dengan ID sah boleh dilewati jika ID itu juga diwakili descriptor valid. Ini tafsir konservatif §7.3 |
| 5 | Revisi sama, isi sama | Pulihkan health tanpa membuka ulang atau memindahkan fokus |
| 6 | Revisi sama, isi berbeda | Gagal sumber, pertahankan data, tawarkan pembacaan ulang |
| 7 | Pertama atau lebih baru dan lengkap | Terima selisih, termasuk daftar kosong eksplisit. Satukan jumlah, pilihan, tujuan, fokus dan komposisi dalam satu putaran |

ID baru menjadi Registered tanpa sesi. Rename dan reorder memperbarui judul aktif tanpa mengganti SessionId. Hapus yang aktif menuju Home Ready atau Empty, tanpa memilih tetangga. Asal yang hilang di balik panel mengikuti 0008. Hapus yang tersembunyi tanpa mengganggu tujuan lain. S11 menghasilkan perintah pelepasan berdasarkan kontrak 0004. S12 mengikatnya ke sesi generik. Sebelum ada penyedia U, periksa pemilihan pada transisi murni dan jangan membuat tampilan pengganti.

### MiniDock

Satu ikon per ID sesuai urutan. Ikat setiap aktivasi ke AppId dan generation dari Entry yang dirender menurut RC2 di [0004](../0004-shell-domain-contracts/index.md). Jika ada entri, tampilkan separator. Untuk daftar pendek tempatkan + sesudah ikon terakhir. Saat meluap hanya area ikon bergulir. + tetap tepat di bawah area tersebut dan Pengaturan di dasar rel. Gunakan tooltip dan nama aksesibilitas, sertakan ID untuk nama sama. Fokus mengikuti ID sewaktu reorder. Gulir sekadar menampakkan target. Bila ikon berfokus hilang, pilih penerus yang bertahan dalam urutan lama, lalu pendahulu, lalu +, tanpa aktivasi. Bila fokus semula di konten yang hilang gunakan fallback tujuan 0008. Jaga fokus panel ketika asal dihapus.

**API surface**

| Aksi internal | Masukan | Hasil | Jika gagal |
| --- | --- | --- | --- |
| Read | Startup, notifikasi perubahan atau retry, requestSeq baru | Hasil terikat ke permintaan | Timeout atau kegagalan memicu retry manual |
| Reconcile | Respons, trusted dan state lama | Keputusan dan diff terurut | Kandidat tidak tepercaya ditolak seluruhnya |
| RenderDock | Metadata sah, fokus, pilihan dan ruang | Ikon serta scroll | Aset hilang memakai inisial |

**Value sourcing**

| Aksi | Nilai keluaran | Sumber |
| --- | --- | --- |
| Mulai permintaan | requestSeq, snapshot atau kegagalan terikat | Penghitung shell dan keadaan sumber saat permintaan dimulai |
| Baca | Loading, Error atau pemberitahuan | Keberadaan trusted, hasil dan urutan permintaan |
| Terapkan | Jumlah, urutan, penghapusan dan judul | Selisih AppId dan metadata dua snapshot tepercaya |
| Fokus | Target berikut dan offset | Urutan lama, ID yang bertahan, posisi baru dan tinggi area ikon |

**Critical test scenarios**

- AC-04, AC-11, AC-15 · Setelah sukses, ubah data U termasuk penambahan C pascabuild. Cocokkan satu notifikasi dengan satu pembacaan baru. Lepas respons lama setelah hasil terbaru. Pastikan tidak ada pembacaan berulang, perubahan trusted oleh pesan lama atau restart.
- AC-04, AC-18 · Tahan hasil lalu kirim kosong, A, A+B. Harapkan 0, 1, 2 tanpa pembukaan otomatis. Ulangi penghapusan aktif pada S12.
- AC-06, AC-08, AC-26 · Uji 0, 1, 8, 30 dan 100 pada minimum. Duplikat, nama sama, ikon gagal, scroll, reorder dan hapus fokus nonaktif.
- AC-09, AC-14, AC-15 · Kirim parsial dan korup total, perbaiki revisi sama yang belum terpakai, uji revisi sama berbeda isi dan hasil lama.

## Build plan

T1 memerlukan prasyarat di atas. Tiap langkah berikut memakai hasil langkah sebelumnya. Setelah perubahan, ulangi uji tahap terdampak.

1. **T1** · Hubungkan U ke kontrak pembacaan dengan penahanan dan timeout terkontrol. Uji pemicu RC4, Loading, retry, urutan jumlah dan ID baru melalui satu jalur (AC-04, AC-09, AC-11)
2. **T2** · Terapkan tabel keputusan dengan uji kandidat termasuk duplikat cacat dan hasil lama. Bandingkan trusted dan health sebelum dan sesudah (AC-06, AC-14, AC-15)
3. **T3** · Komit diff ke Navigator dan Beranda dalam satu putaran. Periksa judul, jumlah dan ketiadaan pemilihan otomatis (AC-04, AC-06, AC-18)
4. **T4** · Lengkapi rel bergulir, inisial dan nama aksesibel. Rekam setiap ukuran daftar, pemulihan fokus dan posisi kontrol tetap (AC-06, AC-08, AC-26)

## Consequences

**Positive**

- Satu keputusan dapat menjaga semua sesi yang masih sah.

**Negative / tradeoffs**

- Kandidat ambigu dapat menunda pembaruan daftar yang sebagian berguna.

## Follow-up

- [ ] Konfirmasi tafsir descriptor ambigu dengan kasus AC-14 dan ulangi pengujian menggunakan sesi hidup di S14.
