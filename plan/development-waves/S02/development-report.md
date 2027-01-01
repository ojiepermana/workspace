# S02 · Dua bundle dari inti Workspace

Leader Gelombang 02, main, basis `29aff51889d5`. Parent memeriksa G00a dan SHA remote sebelum menyerahkan sesi. Desain tercentang di [fondasi](../../../docs/scope/foundation.md#s02). Leader Sol high menulis kode lewat develop, menjalankan pengujian Blood dan memeriksa aplikasi lewat check verify.

## Keputusan O02

| Target | Bundle | CFBundleIdentifier dan nama profil |
| --- | --- | --- |
| R | Workspace.app | `io.github.ojiepermana.workspace` |
| U | WorkspaceTest.app | `io.github.ojiepermana.workspace.test` |

Sebelum peluncuran pertama, kedua ID absen dalam dump LaunchServices. Pembacaan 146 Info.plist dari /Applications, /System/Applications dan Applications pengguna memberi nol konflik dan nol berkas gagal dibaca. Periksa ulang sebelum memasang pada host lain. Untuk tiap ID, periksa Application Support, Preferences, Saved Application State, Logs, Caches dan Containers di Library pengguna. Semua lokasi terkait kosong saat pemeriksaan awal. Hentikan pemakaian target bila pemilik bundle atau profil berbeda.

K02 memakai bukti tidak langsung. Pemilik mengingat bahwa ia mungkin belum membuat PoC. Folder dari PRD §3, registrasi LaunchServices, pencarian instalasi dan arsip lokal tidak menghasilkan artefak yang dapat diperiksa. Probe S01 memakai `local.feasibility.s01` dan profil sementara sendiri. Tidak ada benturan pada instalasi yang tersedia. Identitas historis PoC belum diketahui. Periksa kembali bila artefak muncul.

## Build di luar checkout

Mac arm64, macOS 27.3.1, CLT 27.3.0.0.1796019205, SDK 27.3. Mach O mencatat minos 15.0. G00b menentukan batas dukungan produk. Blood 0.0.23, compiler d1b78d0b, store ce5d0f30. [Lock](../../../app/package.lock) identik dengan G00a, SHA256 `6d64c775894d3166baa8347ece9fbce0757e01801367459d4b907cd643880a75`. Delapan paket resmi di revisi `f3fc22cb0beab5bef698feaf274a7d472deb61af` termasuk ui dan ui.app 0.1.0. Gunakan Blood dengan cache tersebut. Pada mesin kosong, resolusi sumber Git memerlukan jaringan saat menyiapkan paket.

Jalankan dari akar repo atau salin direktori app ke direktori bersih. Setiap perintah mencetak direktori kerja unik di baris pertama. Simpan dua lokasi hasil build sebagai R dan U.

```sh
export DEVELOPER_DIR=/Library/Developer/CommandLineTools
sh app/build.sh R --test
sh app/build.sh U --test
sh app/build.sh R
sh app/build.sh U
sh app/smoke.sh "$R" "$U"
```

[Resep](../../../app/build.sh) memilih satu akar, manifest, lock dan tiga berkas inti. `blood check` menginisialisasi store lokal, `cmp` memeriksa lock dan `blood build --frozen --release` menghasilkan executable. `plutil`, `lipo` dan `codesign` memeriksa plist, arm64 dan tanda tangan ad hoc. Uji memakai staging sendiri dengan `BLOOD_NO_VERDICT_CACHE=1 blood test --frozen`. Paket uji tidak ikut bundling.

[Peluncuran terisolasi](../../../app/smoke.sh) memakai HOME baru di luar checkout. Setiap proses berjalan dengan akses jaringan, pembacaan repo, penulisan ke Application Support asli serta akses ke profil tetangga ditolak. Pengamat CoreGraphics menyaring PID, lapisan nol dan jendela yang terlihat. NSRunningApplication memeriksa ID dan meminta keluar untuk PID itu saja. Peluncuran manual biasa memakai `open "$R/Workspace.app"` atau `open "$U/WorkspaceTest.app"` setelah memeriksa namespace.

## Verifikasi pengembangan

| Kriteria | Harapan | Hasil terukur | Perintah | Exit |
| --- | --- | --- | --- | --- |
| T1 · AC-01 | R arm64, satu jendela | Workspace 0.1.0 build 1, 960 × 640, terminasi 0, direktori luar checkout | build R dan peluncuran terisolasi R | 0 |
| T1 · AC-10 | Sumber dan dependensi rilis mandiri | Info.plist, executable dan CodeResources. Empat belas tautan macOS. Pencarian byte PoC, path repo, staging dan berkas tes kosong | `file`, `otool -L`, `strings -a`, pemeriksaan isi | 0 |
| T2 · AC-25 | Profil R dan U mandiri | Kedua ID cocok menurut plist dan NSRunningApplication. Sandbox menolak akses ke tetangga. Penanda preferensi, Recovery dan Logs tetap sesuai tiap ID saat diluncurkan ulang | smoke R, U, R, U | 0 |
| T2 · AC-10 | Satu inti terkunci | Di masing masing direktori source, graf 27 baris sama, skipped 0. Enam berkas input hanya berbeda pada main.blood | `blood map --deps --frozen`, `cmp`, `diff -qr` | 0 |
| T3 | Ulang dari salinan baru | R dan U masing masing 3 dari 3 uji MemFs dijalankan. Hasil salinan R dan U berhasil dibuka ulang empat kali dengan uji isolasi | salin app, build, test, smoke | 0 |

Reproduksi arm64 menghasilkan SHA256 executable yang sama pada dua lokasi. R `8418fc1342dd78157ede1ed6ff5f202849287847b38d5f90b80b70cac85e71bb` dan U `18d02323b65ebde9da028dda36aefdf7c073c7e74db7a9e3ae6bf340cf004d5a`. Graf paket R dan U memiliki SHA256 `c6d44d2cb3bbe02424d82bda56ee04e639c8cab7be2fb03ce9fbd8ee74fddade`.

Satu percobaan awal menghitung permukaan host yang tersembunyi. Pengamat final memakai flag onscreen dan mencocokkan bundle aktif. Dua rangkaian smoke sesudah koreksi menghasilkan delapan terminasi normal. Probe S01 tetap pasif.

## Penguatan pemeriksaan host

Parent meminta tindak lanjut dua temuan tinjauan di revisi awal. [BUG-001](bugs/BUG-001.md) menutup inisialisasi ulang di putaran kedua. [BUG-002](bugs/BUG-002.md) membatasi penantian keluar per PID. S02-dev04 menunggu kedua sesi investigasi dan memeriksa kontrol sesudah perbaikan. Leader memegang penulisan inline. Jalankan `sh app/tests/smoke_controls.sh` sebelum [uji peluncuran](../../../app/smoke.sh). Hasil kontrol utuh 0, penanda hilang 2, proses gagal 7 dan proses tertahan 124. Skrip kontrol keluar 0. Empat peluncuran baru R U R U keluar normal dengan masing masing ID benar. Penanda hanya disiapkan pada putaran pertama.

## Batas dan pemulihan

Profil ada di `~/Library/Application Support/<ID>`. S02 menyiapkan root, Recovery dan Logs. Uji memakai penanda sintetis di direktori sementara. Penyimpanan preferensi, pemulihan isi dan retensi log mengikuti S09, S10 dan S15. Deret penuh AC-01 menunggu S07. Pemeriksaan negatif graf dan profil milik S03. Pengukuran percobaan jaringan per PID, siklus produk dan kandidat akhir mengikuti S16 dan S17. Sandbox menguji operasi luring pada jendela awal.

Untuk rollback, hentikan target yang diuji dan gunakan kembali bundle terverifikasi beserta lock yang cocok. Pertahankan kedua profil. Saat pin atau adapter berubah, ulangi build, profil dan peluncuran host sebelum menerima bukti baru.

## Sesi dan kepemilikan

Satu repo di main. Parent memberikan mandat commit lokal. Penulis sumber Leader Sol. Semua sesi Developer merupakan delegated helper baca saja, penempatan upstream di Leader. S02-dev01 memetakan pin dan bukti K02. S02-dev02 membangun ulang pada salinan kedua. Keduanya selesai sebelum pembaruan status dokumen dan adopsi ulang desain. S02-dev03 memeriksa artefak terpadu. Rute dan tanda terima Codex lokal tersimpan pada riwayat scope. Commit pengembangan memakai trailer Scope-Id S02, Stage develop dan Task-Id bundle.
