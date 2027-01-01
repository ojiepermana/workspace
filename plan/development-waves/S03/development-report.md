# S03 · Pemeriksaan lokal dua target

Leader Gelombang 02 mengadopsi desain 0003 yang telah tercentang dan [hasil G01a](../S02/final-report.md). Basis main `32c66483304a17ab7a1fa551509078cdd02e9fd0`. S03-dev01 Astra high memegang implementasi tooling dan tes melalui tugas terkoordinasi terpisah. Leader Sol menjalankan [audit](audit-report.md), menulis konteks dan laporan, mengintegrasikan perubahan serta memeriksa bukti. Sumber aplikasi tetap Blood dan UI native menggunakan pin G00a.

## T1 dan T2

[Aturan paket](../../../app/AGENTS.md) menghubungkan perintah ke artefak. [Pemeriksaan lokal](../../../app/check.sh) memilih tepat satu akar, membandingkan salinan staging dan mewajibkan daftar tes yang benar-benar dijalankan. Build uji dan build aplikasi memakai direktori terpisah. Dependensi perlu tersimpan lokal lebih dahulu. Jalankan dari akar proyek pada host arm64 dengan Command Line Tools dan pin 0.0.23.

```sh
export DEVELOPER_DIR=/Library/Developer/CommandLineTools
sh app/check.sh
```

Pemeriksaan berhenti pada kegagalan pertama. Baca keluaran target terakhir dan alasan kontrol yang ditolak. [Peta graf](../../../app/checks/graph.awk) memakai hash pada lock untuk menyatukan modul dalam paket yang sama. Sepuluh sisi wajib menghubungkan akar dengan dua paket langsung dan penutupan delapan paket resmi. [Daftar pustaka](../../../app/checks/host-libraries.txt) mengacu pada blok pertama bukti G00a. [Inspeksi bundle](../../../app/checks/bundle.sh) memeriksa struktur, metadata, tautan, path dan tanda tangan. Untuk meninjau perubahan pin atau input, gunakan [prosedur audit](../../../app/AGENTS.md#meninjau-perubahan-pin).

## T3 dan verifikasi

Salin app ke direktori baru dengan spasi. Masuk ke direktori baru, lalu jalankan perintah identik. Ini menguji ketergantungan pada direktori eksperimen, sumber lain dan penulisan path checkout.

| Bukti | Hasil proyek | Lokasi kedua | Exit kedua lokasi |
| --- | --- | --- | --- |
| R arm64 · Blood dan paket | 4 dari 4, 8 paket, 10 sisi, 14 tautan | Sama | 0 |
| U arm64 · Blood dan paket | 4 dari 4, 8 paket, 10 sisi, 14 tautan | Sama | 0 |
| `blood map --deps --frozen --limit 10000` | R dan U identik, 125 baris | Sama | 0 |
| [Kontrol terisolasi](../../../app/tests/check_controls.sh) | Enam penolakan sesuai pesan | Sama | 0 untuk keseluruhan |
| [Kontrol proses](../../../app/tests/smoke_controls.sh) | Utuh 0, hilang 2, gagal 7, macet 124 | Sama | 0 untuk keseluruhan |

Graf SHA256 `0275c960a3a6d928a2e13a3d35fda8f80c832c6c91328edb6b33b05c9a011818`. Executable R `8418fc1342dd78157ede1ed6ff5f202849287847b38d5f90b80b70cac85e71bb`. Executable U `18d02323b65ebde9da028dda36aefdf7c073c7e74db7a9e3ae6bf340cf004d5a`. Hasil lintas lokasi cocok dengan S02 pada versi lock, target dan sumber produk yang sama.

| Kriteria | Mutasi pada salinan | Hasil |
| --- | --- | --- |
| AC-10 | Sisi menuju penyedia uji melalui ui dan graf tanpa akar | Masing masing keluar 1 dengan diagnosis graf terpisah |
| AC-10 | Tambahan aset, path checkout pada metadata dan penyedia simulasi | Masing masing keluar 1 karena temuan yang diharapkan |
| AC-25 | U tetap memiliki ID sendiri tetapi diarahkan ke root R | Pengujian MemFs U gagal dengan penanda tiap ID dan exit 1 |

Kontrol tambahan pada salinan oleh S03-dev01 menolak sumber Blood tak dikenal, perubahan manifest, pustaka hilang atau berubah, peta kosong dan bukti peta terpotong. Semua gagal pada pemeriksaan yang dituju. Panggilan percobaan terpisah langsung ke helper kontrol dari root tanpa masukan nyata keluar 2 saat lock belum tersedia. Panggilan melalui check.sh menetapkan direktori app dan memakai hasil build R valid. Kedua pengulangan lengkap lulus.

S03-dev01 dan S03-dev02 bertugas dalam sesi Codex delegated helper. Setelah audit menambah penunjuk konteks root, Leader meninjau ulang hash dokumen dan mengadopsi lagi kotak desain yang sudah disahkan. Worker pertama berhenti sebelum S03-dev02 memvalidasi masukan terpadu. Leader mengulang pemeriksaan tanpa layar dari kedua lokasi. Tidak ada perintah pemasangan, CI atau perubahan sistem.

## Batas

S03 menguji AC-10 dan AC-25 menurut jalur yang sudah tersedia. Daftar input, peta, simbol dan literal menguji bukti statis. Instrumentasi upaya jaringan per PID dan bukti siklus lengkap mengikuti S16 dan S17. Pin yang berubah memerlukan verifikasi ulang host dan daftar izin berdasarkan [0003](../../../docs/specs/0003-local-build-checks.md). Jika aturan baru salah menolak target, tahan G01b, rekam reproduksi di direktori sementara, bandingkan acuan resmi dan ulangi kontrol.
