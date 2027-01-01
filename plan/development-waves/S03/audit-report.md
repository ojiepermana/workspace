# Audit S03 · konvensi scaffold

**T1 lulus pada salinan tanpa keluaran build.** Leader menjalankan audit pengisian celah dari revisi S02 di main. Akar memiliki [aturan Blood](../../../AGENTS.md). Proyek memiliki 17 commit pada baseline, satu manifest aplikasi beserta lock, dua titik masuk dan eksperimen S01 yang berdiri sendiri. Aplikasi dibangun lewat staging per target.

## Aturan teramati

Aturan Bloodlang, Blood Native UI dan Graphify konsisten dengan [entry rilis](../../../app/release/main.blood), [entry uji](../../../app/test/main.blood) dan [host jendela](../../../app/core/window.blood). Tidak ada petunjuk bertingkat untuk paket baru. Leader membuat [panduan app](../../../app/AGENTS.md) dan penunjuk area. Aturan build serta pemulihan memakai sumber dan perintah yang benar benar dijalankan.

* Namespace workspace, bootstrap tunggal, inti bersama, satu entry di setiap staging. Nama tipe memakai PascalCase, konstanta memakai huruf kapital dan fungsi memakai snake_case. [Jalur profil](../../../app/core/profile.blood) memakai Option untuk HOME tidak sah serta lstat untuk menolak tautan. Pengembalian 1 pada [startup](../../../app/core/bootstrap.blood) mencegah peluncuran bila profil belum siap.
* Pin G00a memakai [manifest](../../../app/package.blood) dan [lock](../../../app/package.lock) dari S02. Perbandingan lock dengan S01 identik. Daftar paket berisi abi, ui, ui.app, ui.authority, ui.doc, ui.handoff, ui.render_plan dan ui.tokens. S01 merekam [host sistem](../../../experiments/s01/evidence/binaries.txt). Build pembanding memberi empat belas tautan sistem yang sama.
* Skrip di app hanya mengatur build dan bukti host. Semua kode aplikasi ditulis dalam Blood. Nama file uji berada di [tests](../../../app/tests/). Build memilih sumber tes lewat opsi terpisah dan menjalankan tes tanpa cache vonis. CLT dipilih per proses. ID target dan judul berasal dari titik masuk masing masing.

## Verifikasi T1

Gunakan `git archive 32c6648 app` dan ekstrak dengan tar ke dua direktori baru. Jalankan dari akar hasil ekstraksi. Bandingkan hash dengan [bukti tester G01a](../S02/test-report.md#uji-final-setelah-perbaikan--s02-test02). Lokasi hasil dicetak di baris pertama keluaran build. Semua langkah dalam tabel dijalankan di Mac arm64 pada Blood 0.0.23 dengan cache pin G00a dan CLT yang telah terpasang.

| Pemeriksaan | Hasil aktual | Exit |
| --- | --- | --- |
| `sh app/build.sh R --test` dan U | Check, lock dan tiga dari tiga uji untuk masing masing target | 0 dan 0 |
| `sh app/build.sh R` dan U | Dua Mach O arm64, plist dan verifikasi tanda tangan valid. Kedua SHA256 executable cocok dengan hasil S02 | 0 dan 0 |
| `blood map --deps --frozen` dalam tiap direktori source | Dua peta 27 baris sama dengan bukti G01a | 0 dan 0 |
| `blood map --deps --frozen --limit 10000` | Dua peta lengkap 125 baris memuat modul internal tambahan. Hasil cocok antar target pada opsi yang sama | 0 dan 0 |
| `sh app/tests/smoke_controls.sh` | Kontrol utuh 0, penanda hilang 2, proses gagal 7 dan proses tertahan 124 | 0 |

Pemeriksaan awal salah membandingkan hash keluaran map dengan batas berbeda. Assertion gagal. Mengulang pada opsi yang sama memberi satu graf unik per batas dan kedua hash executable tetap cocok. Gunakan batas eksplisit untuk reproduksi pemeriksaan sumber. Scope S03 menambahkan pemeriksaan yang memerlukan graf lengkap. Peluncuran native S02 berada pada [bukti host](../S02/development-report.md). Audit ini berjalan tanpa layar.
