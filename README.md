# Blood Workspace Shell

Blood Workspace Shell dirancang sebagai ruang kerja satu jendela untuk **macOS Apple Silicon (arm64)**. Pengguna dapat membuka Workspace tanpa internet atau akun, mengatur preferensi lokal, lalu melanjutkan pekerjaan dengan posisi dan ukuran jendela yang dipulihkan.

**Urutan build-first disetujui.** [Jendela luring V1 dan pemulihan fokus F](experiments/s01/README.md#bukti-native-f) mendasari keputusan build. G00a di S01 membuka S02 setelah commit terverifikasi, review independen, pengujian dan serah terima Parent. G00b wajib pada S16 Gelombang 06 sebelum G09c dan S17. G10 tetap memerlukan semua kriteria penerimaan pada kandidat akhir. Lihat [progres](plan/development-progress.md) untuk hasil tiap tahap.

## Pengalaman pertama di v1

Saat Workspace pertama kali dibuka, MiniDock hanya menampilkan tombol **Tambah Aplikasi** dan **Pengaturan**. Beranda menjelaskan mengapa daftar aplikasi masih kosong. Pengguna dapat membuka panel, mengubah preferensi, lalu kembali ke Beranda menggunakan mouse atau keyboard.

Versi pertama berfokus pada navigasi, aksesibilitas, penyimpanan lokal, dan pemulihan jendela. **Pemasangan dan eksekusi Mini App berada di luar cakupan v1.**

| Target | Perilaku yang direncanakan |
| --- | --- |
| Rilis (R) | Menampilkan daftar kosong dan tampilan bawaan shell. Data simulasi tidak disertakan. |
| Pengujian (U) | Mensimulasikan perubahan daftar aplikasi untuk menguji perpindahan sesi, pemulihan, dan penanganan kegagalan. |

Kedua target menggunakan kode inti dan navigasi yang sama. [Uji modularitas AC-11](docs/specs/0012-generic-sessions/index.md) akan memeriksa apakah ID aplikasi baru dapat ditambahkan setelah build dan nilai sesi tetap tersimpan saat pengguna berpindah tampilan.

## Mulai pengembangan

Gunakan **Bloodlang** untuk logika aplikasi dan **Blood UI (Blood Native UI)** untuk seluruh antarmuka native. Eksperimen S01 menggunakan Blood 0.0.23. Versi minimum macOS untuk produk belum ditetapkan.

1. Baca [aturan repositori](AGENTS.md) dan [spesifikasi kelayakan teknis S01](docs/specs/0001-technical-feasibility/index.md).
2. Periksa [bukti F](experiments/s01/README.md#bukti-native-f) serta [protokol G00a](docs/specs/0001-technical-feasibility/verify.md#g00a). Ikuti [urutan pengembangan](plan/development-order.md) saat memulai S02. O02 sudah diputuskan. R `io.github.ojiepermana.workspace` dan U `io.github.ojiepermana.workspace.test`. S02 memeriksa keunikan, metadata dan isolasi profil terhadap PoC dan satu sama lain.
3. Catat batas adapter dan jalankan regresi di setiap scope. Menu V5 masih gagal. S16 menuntaskan [G00b](docs/specs/0001-technical-feasibility/verify.md#g00b), termasuk semua bagian V2, layar kedua dan aksesibilitas.

## Peta dokumentasi

| Jika ingin memahami… | Mulai dari |
| --- | --- |
| Tujuan produk dan batas rilis | [PRD v1.1](plan/workpaces.md) |
| Target, urutan dan bukti selesai per gelombang | [Rencana tujuh gelombang](plan/development-waves.md) |
| Pembagian pekerjaan dan spesifikasi | [Indeks 17 lingkup pekerjaan](docs/scope/index.md) · [Spesifikasi teknis](docs/specs/) |
| Alur pengguna | [Jendela dan navigasi](docs/scope/shell.md) · [Preferensi dan pemulihan](docs/scope/preferences.md) |
| Perilaku sesi dan kesiapan rilis | [Integrasi internal](docs/scope/integration.md) · [Ketahanan dan penerimaan](docs/scope/quality.md) |
| Dependensi dan estimasi waktu | [Urutan pengembangan](plan/development-order.md) · [Estimasi dan jadwal](plan/development-timeline.md) |
| Hubungan antara persyaratan dan pengujian | [Matriks keterlacakan](plan/requirements-traceability.md) |

## Menjelajahi proyek dengan Graphify

Setelah clone, buka [graphify-out/graph.html](graphify-out/graph.html) di browser untuk menelusuri hubungan antardokumen. Visualisasi memuat pustaka dari CDN sehingga mungkin memerlukan koneksi internet. [Laporan Graphify](graphify-out/GRAPH_REPORT.md) dan [data graph](graphify-out/graph.json) dapat dibaca secara luring.

Sebelum setiap commit, jalankan skill `/graphify . --update` dari root repositori. Periksa hasilnya dan sertakan perubahan file graph portabel dalam commit yang sama sesuai [panduan kontribusi](AGENTS.md).
