# Serah terima S04 · Gelombang 02

**G02 lulus untuk kontrak tanpa jendela.** Pada main, basis S03 `f144533c867a94e86271329319b04db961540978` lulus [G01b](../S03/final-report.md). Penyatuan seluruh perubahan teknis diuji pada `77056b60793a381f51754639f920fa700530bc58` dengan tree app `41a29a40499fc905bd31ccb42f2a50fa7f102a60`. [Pengembangan dan verifikasi](development-report.md), [review independen](review-report.md) dan [pengujian terpisah](test-report.md) mendukung keputusan ini. Scope menguji domain murni tanpa nilai bisnis.

## Kriteria G02

| Tahap | Hasil yang diamati | Bukti |
| --- | --- | --- |
| T1 | Sumber membedakan daftar yang belum diperoleh dari daftar sah kosong. Baris cacat, duplikasi, permintaan dan revisi lama mengikuti aturan 0011 | [Enam tes sumber](../../../app/tests/source_tests.blood) dan [pengembangan](development-report.md#t1) |
| T2 | Tujuan tunggal memegang satu panel dan satu asal. Saat asal dihapus panel tetap terpasang, penutupan kembali ke tujuan valid | [Tes navigasi](../../../app/tests/navigation_tests.blood) dan [proyeksi](../../../app/core/navigation.blood) |
| T3 | RC2 menolak binding ikon sebelum perubahan tujuan dan aksi pemasangan lama sebelum pengiriman. Sesi lama dilepas sekali, sesi saat ini mempertahankan pemilik | [Kepemilikan](../../../app/core/sessions.blood) dan [pengujian sesi](../../../app/tests/sessions_tests.blood) |
| T4 | Bandingkan efek berurutan dan proyeksi setelah setiap pesan pada empat urutan hasil terlambat. Semua pasangan identik, sumber rusak mempertahankan daftar tepercaya | [Replay](../../../app/tests/replay_tests.blood) dan [verifikasi per AC](development-report.md#verifikasi-eksekusi) |

## Verifikasi terpadu

Pada tree di atas, `sh app/build.sh R --test`, `sh app/build.sh U --test`, `git diff --check` dan `sh app/check.sh` lulus dengan exit 0 di akar. Developer dan Leader mengulang setiap kasus sesudah perbaikan. Reviewer independen mengulang perintah repository pada revisi yang sama. Kedua target menjalankan 36 tes masing masing. Peta 125 baris, 8 paket, 10 relasi dan 14 pustaka host per target konsisten dengan G01b. Sebelas kontrol menyimpang tepat sesuai diagnosis yang diminta. Kontrol timeout membedakan exit 0, 2, 7 dan 124. [Catatan perbaikan terakhir](development-report.md#navigasi) menunjukkan urutan penutupan.

**Status pemeriksaan** · Review 03 menyetujui hasil dengan satu saran pembuktian tambahan. Baca [uji penggantian saat tertutup panel](test-report.md) saat mengintegrasikan komposisi. S04-test01 memeriksanya pada salinan sementara. Perubahan selama panel aktif mempertahankan proyeksi panel. Tombol tutup mengembalikan fokus ke kontrol utama, satu aktivasi dengan pemasangan baru di sesi semula, dan pengiriman input sah sekali. R dan U masing masing menjalankan 37 tes termasuk kasus ini. Contoh dapat dijalankan lagi dari laporan penguji. Dalam salinan lain, bypass pemeriksaan pemasangan memicu lima kegagalan dan pengabaian generasi ikon memicu dua kegagalan. Kedua profil memberikan hasil yang sama dengan exit 1 pada sumber yang sengaja diganggu. Simulasi G02 tetap berjalan tanpa membuka jendela. G01a dan G01b tetap menjadi acuan untuk pemisahan dua bundle pada host.

## Bukti dan keputusan

S04-dev01 menjalankan implementasi terkoordinasi atas [keputusan 0004](../../../docs/specs/0004-shell-domain-contracts/index.md). Leader menangani pemeriksaan sebelum serah terima. Bukti mencakup pemeriksaan tipe serta tes Blood pada staging terpisah R dan U. [Pemeriksa](../../../app/check.sh) menilai lock, peta sumber, paket, staging, identitas, pustaka sistem dan kontrol negatif. Lihat exit code dan cakupan tes akhir pada [bukti penguji](test-report.md). Tabel [keterlacakan](../../requirements-traceability.md) menghubungkan setiap kriteria dengan fase integrasi produk. Perbaikan dan pengujian regresi didokumentasikan dalam [BUG-001](bugs/BUG-001.md) [BUG-002](bugs/BUG-002.md) [BUG-003](bugs/BUG-003.md) [BUG-004](bugs/BUG-004.md) [BUG-005](bugs/BUG-005.md).

| SHA revisi lokal | Kelompok perubahan |
| --- | --- |
| `9e807fe915279dfbc6ed95429f6f17760dd7ad62` | feat(s04): validasi identitas dan rekonsiliasi hasil baca berdasarkan urutan permintaan |
| `f2893a46bc451e23ec420ed820fdfcc142bfe2bc` | feat(s04): proyeksikan satu tujuan beserta panel dan fokus yang masih valid |
| `2a3d346f72d10f44db50a56c9a4161c821dd92fd` | feat(s04): batasi input ke sesi dan pemasangan aktif serta lepaskan sesi sekali |
| `3d9d2a5db896398b6a013996bd0cfb236d06d6c6` | test(s04): putar ulang hasil terlambat dan periksa pemilik input pada setiap pesan |
| `4806cf03eb9922cb028ca85608b35d0608352304` | fix(s04): ikat fokus ke pemasangan dan pemulihan Beranda ke tiket pembukaan |
| `77056b60793a381f51754639f920fa700530bc58` | fix(s04): ikat tombol ke panel aktif dan jaga fokus rel selama rekonsiliasi |
| Penutupan | Leader mengintegrasikan laporan, papan, scope, spesifikasi dan lima berkas portabel Graphify. `git log -1 --format=%H -- plan/development-waves/S04/final-report.md` memberikan SHA |

Tugas contracts mencakup `app/checks/inputs.txt`, `app/core/navigation.blood`, `app/core/sessions.blood`, `app/core/source.blood`, `app/tests/navigation_tests.blood`, `app/tests/replay_tests.blood`, `app/tests/sessions_tests.blood`, `app/tests/source_tests.blood`. Seluruh commit pada repo yang sama dan urutan di atas memuat Stage serta Task-Id. Leader menjadi satu pemegang index. Penulisan teknis memakai keluarga Astra. Reviewer Sol pertama menahan persetujuan pada dua kasus input terlambat. Reviewer kedua memastikan status kedua kasus lalu meminta koreksi input dan fokus rel. Lima debugger Astra menguji salinan mandiri secara bergiliran. S04-dev02 dan S04-dev03 menunggu pengembalian hak tulis serta mengulangi kasus masing masing. Reviewer Sol baru memeriksa rentang penuh S04 setelah perbaikan. Tester Astra terpisah menjalankan pengujian setelah review lulus. Host Codex mencatat identitas efektif sesi teknis terdelegasi yang bekerja langsung dengan Leader. Koordinasi, laporan dan grafik tetap mengikuti kepemilikan Gelombang 02.

| Worker | Model efektif | Effort |
| --- | --- | --- |
| S04-dev01 | gpt-6.3-astra | high |
| S04-review01 | gpt-6.2-sol | high |
| S04-dev02 | gpt-6.3-astra | high |
| S04-review02 | gpt-6.2-sol | high |
| S04-dev03 | gpt-6.3-astra | high |
| S04-review03 | gpt-6.2-sol | high |
| S04-test01 | gpt-6.3-astra | medium |

## Batas bukti dan pemulihan

Kontrol domain mengamati urutan adopsi, aktivasi, fokus, dispatch dan pelepasan. Nilai penyedia dan penghitung visual nyata, waktu, pemakaian memori, geometri, ikon grafis serta interaksi native memerlukan pengukuran pada integrasi produk. S11 dan S12 mengulang kontrak saat penyedia diikat. S13 menguji ulang kontribusi. Saat mengikat event, adapter harus menyimpan identitas lokal dari kontrol asal. Pesan Back membawa identitas panel pada saat klik. Escape dan menu Beranda menggunakan jalur global. S08 menguji pemetaan perangkat serta satu kali konsumsi per event. G00b tetap di S16. [G01a](../S02/final-report.md) mencatat batas bukti PoC dan pemulihan profil. [G01b](../S03/final-report.md) menjelaskan pemeriksaan lock dan build dari lokasi berbeda.

Jika kontrak berubah, mulai dari `sh app/check.sh` di akar repo dan ulangi replay bersama pemeriksaan tiap profil. Bila ada perbedaan, tahan G02, laporkan urutan pesan minimal dan pengaruhnya, lalu uji kembali sumber terakhir yang lulus dari salinan terpisah sebelum mengintegrasikan perbaikan. Parent memegang pemeriksaan SHA lokal, publikasi dan keputusan tahap berikut. Gelombang 02 berakhir pada serah terima lokal di main.
