# Review 03, main, 2027-01-01

**Reviewed by**: gpt-6.2-sol (penulis teknis gpt-6.3-astra)
**Scope**: 24 berkas, branch main terhadap HEAD~6, S04-review03, contracts T1–T4 dan dua putaran perbaikan
**Verdict**: Approve with nits

## Summary

Saya meninjau enam commit dari basis sekaligus merge base G01b `f144533c867a94e86271329319b04db961540978` sampai `77056b60793a381f51754639f920fa700530bc58`. Kontrak Blood memisahkan keanggotaan daftar, nomor pilihan, sesi hidup dan pemasangan kontrol. Kelima regresi terdahulu tertutup pada jalur domain G02. Satu kombinasi penggantian kontribusi dan pemulihan fokus masih perlu bukti langsung.

## Minor

### 🟡 Pergantian kontribusi selama panel menutupi sesi belum diuji, `app/tests/sessions_tests.blood:217`

**Problem**: Kasus Replace mencakup sesi aktif dan pesan dari sesi yang telah dilepas. Tes panel di baris 57 memulihkan kontribusi yang sama. Kombinasi perubahan kontribusi saat sesi masih hidup di balik panel belum dijalankan.

**Why it matters**: Menurut 0012 dan 0013, kontribusi terbaru menentukan fokus saat kembali. Jika tombol yang dahulu berfokus hilang selama panel terbuka, kunci asal panel dan memori sesi perlu divalidasi bersama. Tes saat ini dapat tetap lulus jika penggantian itu kelak memasang aksi terlalu awal atau hilang saat sesi diaktifkan kembali.

**Suggested fix**: Fokuskan aksi toolbar A, buka Pengaturan melalui pintasan lalu ganti kontribusi A ke kontrol utama saja. Periksa proyeksi dan fokus panel serta efek kosong. Sesudah Esc, periksa satu aktivasi, SessionId yang sama, pemasangan baru, fokus kontrol utama dan penolakan aksi lama. Penelusuran statis pada `app/core/sessions.blood:179` menunjukkan jalur tersebut menyimpan perubahan sampai aktivasi berikut.

## Strengths

- Validasi mount yang sama melindungi fokus dan dispatch. Ticket pembukaan serta binding panel memisahkan tombol lokal dari perintah menu dan Esc.
- Replay membandingkan proyeksi dan efek berurutan. Pengamat memeriksa pemilik visual dan sesi hidup, serta membedakan pembersihan hasil sementara dari pelepasan sesi yang sudah diadopsi.

## Test coverage

R dan U lulus 36 dari 36. Replay mencakup empat kombinasi hasil terlambat yang masing-masing dijalankan dua kali. Pemeriksaan pelepasan mencakup penghapusan sesi tersembunyi, pendaftaran ulang, hasil setelah keluar dan 1.000 perpindahan. Tinjauan ini memeriksa kontrak tanpa layar sesuai 0004.

| Temuan | Status | Bukti pada HEAD di atas |
| --- | --- | --- |
| BUG-001 | Tertutup | `app/tests/sessions_tests.blood:254` menolak fokus toolbar dan kontrol lama sesudah kunci kembali. Input sah dikirim sekali. |
| BUG-002 | Tertutup | Baris 91, 124 dan 152 menguji tiket gagal, pilihan lain, panel, host tersembunyi dan pendaftaran ulang. |
| BUG-003 | Tertutup | Baris 353 dan 387 menolak tombol, fokus dan toggle dari panel sebelumnya. Binding panel bertahan ketika asalnya dihapus. |
| BUG-004 | Tertutup | Baris 416 dan 451 menolak ikon dan pemicu lokal ketika host tersembunyi. Tombol sah saat terlihat dan perintah global diperiksa terpisah. |
| BUG-005 | Tertutup | Baris 468 dan 498 menjaga fokus ikon sah, penerus atau pendahulu tanpa pemilihan otomatis dan memeriksa pelepasan sesi asal. |

## Bukti pemeriksaan

| Perintah dari akar checkout | Exit | Hasil |
| --- | --- | --- |
| `git branch --show-current`, `git rev-parse HEAD HEAD~6`, `git log -1 --format=%H -- plan/development-waves/S03/final-report.md` | 0 masing-masing | main, basis sesuai commit penutupan S03 |
| `git diff --name-only HEAD~6 HEAD`, `git diff HEAD~6 HEAD`, `git diff --check HEAD~6 HEAD` | 0 masing-masing | 24 berkas cocok dengan HEAD sebelum penulisan laporan. Pemeriksaan spasi lulus |
| `python3 -` dengan pathlib, json, hashlib, re, collections dan subprocess | 0 | Kedua hash pada 89 entri manifest cocok dengan isi sumber. Semua sumber dalam delta terwakili pada graf. JSON dan HTML sesuai untuk 653 simpul, 2618 sisi dan 19 hyperedge. Seluruh rujukan simpul valid. Label 17 komunitas, legenda, ringkasan dan basis graf sesuai commit induk `4806cf03` |
| `DEVELOPER_DIR=/Library/Developer/CommandLineTools sh app/check.sh` | 0 | R dan U arm64 masing-masing 36/36. Peta 125 baris, 8 paket, 10 relasi dan 14 pustaka per target. Sebelas kontrol negatif menghasilkan exit 1. Pengamat menghasilkan 0, 2, 7 dan 124 sesuai skenario |

Review independen mode session menggunakan aturan repo dan aplikasi, Gelombang 2, S04, 0004 beserta rationale, PRD §4, §5, §7 dan §9 serta 0008 dan 0011–0014. Dua review terdahulu tersimpan utuh di bawah.

---

# Review 02, main, 2027-01-01

**Reviewed by**: gpt-6.2-sol (penulis teknis gpt-6.3-astra)
**Scope**: 21 berkas, branch main terhadap HEAD~5, S04-review02, tugas contracts, T1–T4 dan kedua perbaikan
**Verdict**: Changes requested

## Summary

Saya meninjau lima commit dari basis dan merge base G01b `f144533c867a94e86271329319b04db961540978` sampai `4806cf03eb9922cb028ca85608b35d0608352304`. BUG-001 dan BUG-002 tertutup pada jalur domain. Dua jalur klik shell masih dapat mengubah tujuan saat input sudah kehilangan pemilik. Rekonsiliasi juga menimpa fokus rel saat aplikasi aktif dihapus.

## Major

### 🟠 Tombol Kembali lama dapat menutup panel pengganti, `app/core/navigation.blood:186`

**Problem**: Tombol Kembali dan Esc hanya mempunyai intent `Dismiss`. Navigator mengambil overlay yang ada saat pesan diproses. Pesan tombol Kembali kehilangan identitas panel ketika dibuat.

**Why it matters**: G02 dan 0004 mewajibkan penolakan klik usang sebelum perubahan state. Klik dari panel Tambah Aplikasi dapat menutup Pengaturan yang baru dibuka, mengaktifkan kembali sesi asal dan mengubah rute input AC-17 dan AC-19.

**Reproduksi statis**: Aktifkan A, buka Tambah Aplikasi, simpan klik Kembali lalu ganti panel menjadi Pengaturan. Kirim `Navigate(.Dismiss)` dari klik pertama. Cabang Dismiss menghapus Pengaturan, menaikkan selection_seq dan mengeluarkan Activate untuk A. Ulangi dengan menutup lalu membuka lagi jenis panel yang sama.

**Suggested fix**: Bedakan Esc global dari klik lokal. Sertakan identitas pemasangan panel saat tombol dibuat dan validasi sebelum navigasi. Uji dua urutan tadi dengan pembandingan state utuh dan efek kosong, lalu pastikan klik terkini mengembalikan fokus dan sesi sekali.

### 🟠 Aktivasi ikon lolos ketika jendela tersembunyi, `app/core/navigation.blood:166`

**Problem**: Select memeriksa pendaftaran ikon dan tujuan yang sama. Jalur Navigate pada `app/core/sessions.blood:248` langsung memanggil Navigator. Jendela yang sudah menerima Visible(false) masih dapat memproses klik ikon tertahan.

**Why it matters**: RC2 dan AC-19 meminta pemeriksaan pemilik input saat dispatch. Walaupun host menahan efek Activate, klik tersebut dapat mengganti tujuan, menutup panel dan meminta sesi baru saat rel sudah tersembunyi.

**Reproduksi statis**: Saat A aktif, simpan binding ikon B yang terdaftar dan belum pernah dibuka. Kirim Visible(false), lalu Navigate(Select(binding B)). Urutan pilihan naik, pemasangan A dicabut, B masuk Opening dan efek Open diterbitkan. Setelah Visible(true) pengguna dapat kembali ke B tanpa aktivasi baru.

**Suggested fix**: Terapkan pemeriksaan visibilitas sebelum mutasi dari input ikon dan pemicu panel yang berasal dari klik. Uji klik tertahan ketika host tersembunyi dengan dan tanpa panel, kemudian uji aktivasi baru setelah jendela kembali terlihat. Pertahankan jalur perintah global yang sah.

## Minor

### 🟡 Penghapusan tujuan aktif menimpa fokus ikon rel, `app/core/navigation.blood:255`

**Problem**: Kondisi `lost` selalu meminta pemulihan fokus ketika panel tertutup. Langkah ini menimpa ikon lain yang tetap sah maupun hasil successor yang baru dihitung.

**Why it matters**: PRD §5.2 dan 0011 membedakan pilihan aktif dari fokus keyboard. Pengguna kehilangan posisi di rel sesudah perubahan data yang menghapus konten aktif.

**Reproduksi statis**: Daftarkan A, B, C. Aktifkan A dan pindahkan fokus ke ikon B. Terapkan daftar B, C. Tujuan berpindah ke Beranda dan fokus pindah ke Plus walaupun B tetap ada. Jika daftar baru hanya C, successor telah memilih C sebelum pemulihan menimpanya.

**Suggested fix**: Pertahankan fokus rel yang valid dan hasil pencarian tetangga. Gunakan fallback Beranda saat kontrol konten asal hilang. Uji kedua urutan dengan verifikasi tujuan Beranda, satu pelepasan A dan tanpa aktivasi ikon lain.

## Strengths

- Pemeriksaan active_key memvalidasi pemasangan, pemilik sesi, izin, visibilitas serta jenis kontrol untuk fokus dan pengiriman. Fokus logis tetap dapat pulih lintas panel.
- Replay memeriksa kepemilikan sesi, urutan efek, tujuan, pemasangan dan pelepasan pada tiap pesan. Pemisahan Cleanup dari Release menjaga hasil sementara terpisah dari sesi yang diadopsi.

## Test coverage

**BUG-001 tertutup.** Regresi `app/tests/sessions_tests.blood:250` menahan event toolbar dan kontrol, mengembalikan kunci yang sama pada pemasangan baru, lalu membandingkan seluruh state dan efek. Pengiriman kontrol yang benar tetap berhasil. Replay juga menolak event lama dan tes panel memulihkan fokus logis.

**BUG-002 tertutup.** Kasus pada `app/tests/sessions_tests.blood:91`, baris 124 dan 152 mengikat Retry, ReturnHome dan kedua event fokus ke tiket proyeksi. Pesan lama ditolak setelah B aktif, pergantian pilihan, panel, pendaftaran ulang dan saat tersembunyi. Pemulihan terkini dan Beranda global tetap berfungsi.

Kedua target lulus 30/30. Ketiga reproduksi di atas berasal dari penelusuran statis. Tes visibilitas yang ada mengirim kontrol dan aksi penyedia. Kasus tetangga memakai Beranda sebagai tujuan awal. Tes panel memproses Dismiss pada panel yang dituju. Tiga urutan tambahan perlu pengujian regresi.

## Bukti pemeriksaan

| Perintah dari akar proyek | Exit | Hasil |
| --- | --- | --- |
| `git branch --show-current`, `git rev-parse HEAD HEAD~5`, `git log -1 --format=%H -- plan/development-waves/S03/final-report.md` | 0 masing-masing | main dan basis cocok dengan penutupan S03 |
| `git diff --name-only HEAD~5 HEAD`, `git diff HEAD~5 HEAD`, `git diff --check HEAD~5 HEAD` | 0 masing-masing | 21 berkas. Diff bersih dari galat spasi |
| `python3 -` memakai pathlib, subprocess, json dan hashlib | 0 | Seluruh berkas cocok byte demi byte dengan HEAD sebelum laporan. Seluruh 86 entri manifest cocok dengan kedua hash. JSON graf dan data HTML berisi 639 simpul serta 2494 relasi. Seluruh ujung relasi dan anggota 17 hyperedge merujuk simpul sah. Semua sumber delta di luar keluaran graf terwakili |
| `DEVELOPER_DIR=/Library/Developer/CommandLineTools sh app/check.sh` | 0 | R dan U arm64 masing-masing 30/30. Peta 125 baris, 8 paket, 10 sisi, 14 pustaka. Sebelas kontrol negatif ditolak. Kontrol pengamat menghasilkan 0, 2, 7 dan 124 |

Review independen mode session tanpa layar. Acuan AGENTS.md, aturan aplikasi, Gelombang 2, S04, 0004 beserta rationale, PRD §4.4, §5, §7, §9, 0008 serta 0011–0014. Riwayat pertama dipertahankan utuh di bawah.

---

# Review, main, 2027-01-01

**Reviewed by**: gpt-6.2-sol (penulis teknis gpt-6.3-astra)
**Scope**: 18 berkas, branch main terhadap HEAD~4, S04-review01, tugas contracts, T1–T4
**Verdict**: Blocked

## Summary

Basis dan merge base G01b adalah `f144533c867a94e86271329319b04db961540978`. HEAD yang ditinjau adalah `3d9d2a5db896398b6a013996bd0cfb236d06d6c6`. Empat commit menambahkan validasi sumber, navigasi, siklus sesi dan replay domain Blood tanpa jendela. G02 tertahan karena pesan fokus lama dapat merebut fokus setelah pergantian kontribusi dan aksi pemulihan Beranda kehilangan identitas layar gagal.

## Blockers

### 🔴 Pesan fokus lama lolos saat kunci dipakai kembali, `app/core/sessions.blood:234`

**Problem**: `Focus` hanya membawa kunci logis. Saat dispatch, pemeriksaan visibilitas dan keanggotaan kontrol pada sesi saat ini menerima kunci yang sama setelah pemasangan berubah. Cabang ini menulis fokus Navigator dan memori fokus sesi. Jalur input pada baris 181–194 sudah memeriksa identitas pemasangan.

**Why it matters**: RC2 pada 0004 dan AC-19 serta AC-28 mewajibkan penolakan pesan usang sebelum fokus berubah. Perpindahan fokus ke toolbar juga membuat input kontrol utama yang sah ditolak karena pemeriksaan fokus pada baris 191.

**Reproduksi statis**: Buka A dengan kontrol utama dan aksi toolbar. Tahan pesan fokus untuk aksi pada pemasangan pertama. Ganti kontribusi menjadi kontrol utama saja, kemudian pulihkan susunan awal dalam sesi yang sama. Pastikan fokus pada kontrol utama. Kirim pesan tertahan. Kunci aksi dan ID sesi cocok kembali sehingga fokus pindah ke toolbar. Input kontrol utama dengan pemasangan terkini kehilangan rute.

**Suggested fix**: Bedakan kunci logis tersimpan dari bukti asal event fokus kontrol atau toolbar. Ikat event ke pemasangan ketika dibuat, validasi pemasangan aktif sebelum mutasi dan pertahankan pemulihan logis lintas panel. Uji pesan fokus lama dan baru pada sesi yang sama, termasuk pemeriksaan state utuh dan dispatch kontrol setelah penolakan.

## Major

### 🟠 Tombol Beranda pada layar gagal kehilangan identitas pembukaan, `app/core/navigation.blood:148`

**Problem**: Jalur pemulihan dari kegagalan memakai `Navigate(.Home)` tanpa tiket sebagaimana terlihat pada `app/tests/sessions_tests.blood:88`. Cabang Home menerima perintah ini dari semua tujuan. Jalur retry di `app/core/sessions.blood:223` sudah memeriksa pendaftaran dan nomor pilihan.

**Why it matters**: Menurut 0004 dan 0014, tindakan pemulihan terikat ke pendaftaran dan pilihan yang menghasilkan kegagalan. Jika klik lama masuk setelah pengguna pindah ke B, shell memindahkan tujuan ke Beranda, mencabut pemasangan B dan menjeda sesi yang benar. Panel aktif juga bisa tertutup.

**Reproduksi statis**: Gagalkan pembukaan A lalu tahan klik Beranda dari pesan gagal. Pilih dan selesaikan pembukaan B. Lepaskan klik itu melalui jalur yang dipakai uji kegagalan. Transisi Home menaikkan urutan pilihan dan mengeluarkan efek jeda untuk B. Ulangi setelah panel terbuka untuk mengamati hilangnya panel.

**Suggested fix**: Beri aksi Beranda dari pesan gagal tiket asal seperti retry. Periksa identitas, nomor pilihan dan fase gagal sebelum menavigasi. Pertahankan perintah Beranda global melalui intent tersendiri. Uji klik lama ketika B aktif, panel terbuka dan A gagal kembali setelah pendaftaran ulang. Pastikan klik terkini tetap berhasil.

## Strengths

- Penerimaan daftar membandingkan isi kanonik pada revisi sama dan mempertahankan sesi saat keanggotaan meragukan.
- Pengamat replay melacak sesi hidup, pemilik input dan urutan efek secara independen sesudah setiap pesan. Jalur penghapusan dan keluar memakai fungsi pelepasan yang sama.

## Test coverage

Kedua target menjalankan 27 dari 27 tes. Replay meliputi urutan hasil baca dan buka terlambat, penghapusan serta pendaftaran ulang, pergantian kontribusi dengan kunci aksi yang kembali, retry dan keluar. Pengujian fokus lama saat panel masih menutupi sesi melewatkan kasus pemasangan baru ketika kontrol kembali terlihat. Pengujian Beranda menjalankan pemulihan langsung saat A masih gagal. Kedua jejak pada temuan berasal dari penelusuran cabang kode dan belum dijalankan sebagai uji regresi.

## Bukti pemeriksaan

| Perintah dari akar checkout | Exit | Hasil |
| --- | --- | --- |
| `git branch --show-current` dan `git rev-parse HEAD HEAD~4` | 0 tiap perintah | main dan dua SHA di atas |
| `git --no-optional-locks status --short` | 0 | Bersih sebelum laporan |
| `git diff --name-only HEAD~4 HEAD` dan `git diff HEAD~4 HEAD` | 0 tiap perintah | 18 berkas termasuk keluaran graf portabel |
| `git diff --check HEAD~4 HEAD` | 0 | Bersih |
| `DEVELOPER_DIR=/Library/Developer/CommandLineTools sh app/check.sh` | 0 | R dan U arm64 masing-masing 27/27, peta 125 baris, 8 paket, 10 sisi, 14 pustaka. Sebelas kontrol negatif ditolak, kontrol pengamat menghasilkan 0, 2, 7, 124. |

Peninjauan independen mode session pada Codex delegated helper, tanpa layar. Acuan mencakup aturan repo dan aplikasi, rencana Gelombang 2, S04, 0004 beserta rationale, PRD §4.4, §5, §7, §9 dan kontrak terkait 0008 serta 0011–0014.
