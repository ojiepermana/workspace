# S05 · Pengujian independen G03

**PASS untuk kontrak lokal tanpa layar.** S05-test01, 1 Januari 2027, sesi Codex gpt-6.3-astra medium sesuai verifikasi Leader. Eksekusi sesudah persetujuan [review03](review-report.md).

## Sumber dan perintah

Branch main, basis `de9057dbf7b28475a8620949d7616d3c5729d45b`, HEAD `5bf3f9ee003e008d325b8e367a7fba43d5f84a82`, tree app `8a13ebf951e32c53a9566245d695199a2819ccaa`. Rentang memuat tujuh berkas aplikasi. Pemeriksaan awal dan akhir dengan `git status --short --untracked-files=all` dan `git rev-parse HEAD HEAD:app` menemukan hanya perubahan laporan review sebelum penulisan laporan ini. Tidak ada input aplikasi di luar Git. `git diff --exit-code HEAD -- app` dan `git diff --check de9057d..HEAD -- app` keluar 0.

Dari akar proyek di Darwin arm64 dengan `DEVELOPER_DIR=/Library/Developer/CommandLineTools`, `sh app/check.sh` keluar 0. Kedua target melewati pemeriksaan lock, `blood check`, `blood test --frozen` tanpa cache vonis, `blood build --frozen --release`, pemeriksaan bundle dan perbandingan graf. Masing masing memiliki 126 baris peta, 8 paket, 10 sisi dan 14 pustaka.

| Target | Lulus | SHA256 executable |
| --- | --- | --- |
| R | 53/53 | `7ab7ff902435ae74e123075d04e8b1a675402064cb55397de54dc4369df8bd1d` |
| U | 53/53 | `4844938c3637affde5a4a42263f41be1995b308c8d3062760097d189e9185de2` |

Kontrol negatif AC-10 dan AC-25 ditolak dengan kode 1. Pengamat proses mengembalikan 0 untuk intact, 2 untuk missing, 7 untuk failed dan 124 untuk hung sesuai harapan. G01b lulus.

## Kontrak yang diuji

| Tahap | Bukti dari [tes siklus jendela](../../../app/tests/lifecycle_tests.blood) |
| --- | --- |
| T1 · AC-01, AC-22 | Handle nol mengakhiri startup. Reopen mempertahankan handle dan panel. Runner headless memeriksa jumlah jendela satu selama aktif dan nol setelah ditutup. |
| T2 · AC-19, AC-22 | Blur memblokir input saja. Hide, minimize dan sleep menjeda sesi. Adapter menolak sampel lama dan menunggu layar sah serta fokus setelah pemulihan. Input berikutnya dikirim sekali. |
| T3 · AC-03, AC-21 | Posisi berubah pada ukuran tetap. Dua sampel normal stabil memperbarui frame. Transisi, fullscreen terkendali, layar di luar jangkauan dan sleep menjaga frame terakhir. Skala baru diterima setelah stabil. |
| T4 · AC-20, AC-22 | Close, Cmd+W dan Quit melalui satu prosedur, termasuk tanpa sesi. Sinyal ganda ditahan. Satu Release per sesi dan bootstrap berikutnya bersih. |
| RC1 | Gagal simpan setelah minimize menunggu keputusan. Shift+Tab dini dan Enter saat belum siap tidak memilih keluar. Coba Lagi mendapat fokus awal. Tab, Shift+Tab, Enter dan Spasi bekerja di modal. Opsi kedua tetap terpilih setelah reopen, aktivasi atau wake. Kegagalan ulang memerlukan keputusan baru. |

Regresi S04 G02 di [sessions_tests.blood](../../../app/tests/sessions_tests.blood#L523) lulus pada R dan U. Penggantian kontribusi di balik Pengaturan menjaga fokus panel. Escape mengaktifkan kembali sesi sekali. Fokus berpindah ke kontrol baru. Input dan fokus dari pemasangan lama ditolak.

## Kontrol independen

Dua perubahan terpisah di salinan sementara diuji dengan `sh app/build.sh U --test`. Setiap percobaan menjalankan 53 tes tanpa melewati kasus. Kedua kegagalan berikut memang diharapkan. Perintah persiapan pertama sempat keluar 1 karena nama variabel zsh hanya baca. Eksekusi tes dilanjutkan dengan variabel berbeda.

| Perubahan tunggal | Exit | Hasil |
| --- | --- | --- |
| Hapus syarat fokus dari Lifecycle.interactive | 1 | 51 lulus, dua gagal pada lifecycle_tests.blood baris 32 dan 387, mencakup reducer dan adapter saat blur |
| Pulihkan Lifecycle lalu hapus ui.DISABLED dari modal yang belum siap | 1 | 51 lulus, dua gagal di modal_sequence baris 185 saat Shift+Tab dini |

## Batas bukti

Leader menangani pengujian jendela native secara terpisah. Sesi ini tidak membuka layar. Pin hanya memasok perubahan fokus pada on_change. Sinyal hide, minimize, sleep, wake dan reopen diuji lewat injeksi. Klasifikasi fullscreen menggunakan ukuran. S10 memverifikasi penulisan nyata, S12 menggunakan sesi produk dan S16 G00b mengukur Dock, keyboard modal native, sleep alami serta geometri dua monitor. Hasil ini mencakup kontrak S05 yang tersedia pada kedua build.
