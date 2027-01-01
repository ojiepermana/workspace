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
