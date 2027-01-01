# 0002. Fondasi proyek dan bundle

**Date**: 2026-12-31  
**Status**: In Progress

## Summary

Siapkan proyek mandiri dengan dua identitas dan satu inti. Hanya build uji dapat menerima simulasi.

[S02](../../scope/foundation.md#s02) · ARCHITECTURE · Tracer Bullet · Beta · [PRD v1.1](../../../plan/workpaces.md) §2, 3, 7.5, 8.1  
SH-12, SH-19

**Dependencies**

[S01](../../scope/foundation.md#s01) ([0001](../0001-technical-feasibility/index.md)). Resep yang lolos G00a, O02 telah disetujui, bukti isolasi masih wajib.

## Requirements

**User stories**

- Sebagai pengembang, saya ingin menghasilkan dua bundle dari kode inti yang sama dan membukanya tanpa direktori sumber.

**Acceptance criteria**

G01a · bundle R dan U terpisah. Kedua bundle arm64 dapat dibuka dari luar checkout dengan profil terpisah dan resep build yang dapat diulang.

Kriteria lintas tahap di bawah diuji sejauh jalurnya tersedia. Bukti penuh mengikuti §10.

| ID | Build | Kriteria lulus PRD §9 |
| --- | --- | --- |
| AC-01 | R | Satu jendela, Beranda kosong, nol ikon aplikasi. + dan roda gigi tersedia di MiniDock. |
| AC-10 | R | Tidak ada Tables, Notes, library atau loader PoC, penyedia uji, data uji maupun path absolut ke checkout. |
| AC-25 | R | Shell mandiri, profil terpisah, nol upaya jaringan oleh shell dan nol proses Mini App. |

## Decision

**Chosen option**: Option 1: Dua titik masuk yang memilih penyedia saat build. (basis: PRD §2, 3, 7.5, 8.1, Apple Bundle.bundleIdentifier, Apple MacOS Library Directory Details)

Gunakan proyek Blood dengan dua akar komposisi dan bootstrap bersama. Pin G00a berlaku sebagai acuan build sementara. API dan batas OS final menunggu G00b. Keputusan O02. Pemilik produk mengonfirmasi namespace GitHub ojiepermana. Gunakan bundle identifier permanen io.github.ojiepermana.workspace untuk rilis dan io.github.ojiepermana.workspace.test untuk uji. Pada tahap 01 periksa keunikan dan isolasi keduanya terhadap satu sama lain dan PoC. Gunakan identitas dan direktori profil berbeda untuk rilis, pengujian dan PoC. Simpan data shell di Application Support milik pengguna, terpisah dari bundle. S02 memeriksa konflik terhadap PoC dan instalasi lain, CFBundleIdentifier aktual, lokasi Application Support, preferensi, pemulihan, log dan profil R serta U dua arah. Hentikan T1 jika namespace berbenturan.

## Rationale

[Alasan dan pilihan yang dipertimbangkan](rationale.md).

## Proposed stack

| Layer | Choice | Reason |
|---|---|---|
| Bahasa dan UI | Blood acuan 0.0.23 dan Blood Native UI sesuai G00a | Pin percobaan 0.0.23, minimum produk wajib diverifikasi di G00b |
| Struktur logis | Dua target R dan U → bootstrap bersama → modul shell → domain. Adapter hanya dipasang di akar | Tidak ada arah balik dari domain ke UI atau paket uji |
| Runtime | Satu proses, satu loop, tanpa server dan tanpa pencarian paket | Operasi sepenuhnya lokal |
| Penyedia | R menerima sumber kosong lokal S07, tanpa ViewProvider simulasi. U menerima sumber memori S11 dan penyedia S12 | Tanpa sakelar runtime atau cabang per ID di inti |
| Paket | Bundle .app dengan Contents/Info.plist, MacOS dan Resources. Kunci dependensi, target arm64 dan host resmi | Peluncuran terpisah dari lingkungan build |
| Profil | Application Support pengguna per bundle ID, preferensi dan log di luar bundle | Pengujian tidak mengubah profil rilis |

Organisasi yang diusulkan memakai paket inti bersama, target rilis, target uji dan direktori bukti terpisah. Turunkan lokasi fisik dari pola Blood teruji G00a. Host sistem bawaan Blood Native UI tercatat di daftar dependensi yang diizinkan. Larang loader Mini App, dependensi PoC langsung maupun transitif, sampel, kontrol Pasang dan jalur absolut checkout. S02 cukup membuka jendela teruji dari S01. Belum perlu memasang simulasi.

Resep bersih memuat versi compiler, CLT, OS, pin dan asal paket, langkah resolusi dependensi build, perintah build nyata, bundling, peluncuran, pengujian dan lokasi profil. Catat akses jaringan yang dibutuhkan saat resolusi terpisah dari uji runtime.

**Value sourcing**

| Aksi | Nilai keluaran | Sumber |
| --- | --- | --- |
| Paketkan | ID dan versi artefak, nama executable | Identitas terkonfirmasi dan metadata target S02 |
| Mulai | Profil pengguna | Application Support saat ini dan ID bundle yang dibaca dari target |
| Bandingkan | Kesamaan inti dan dependensi | Manifest terkunci, sidik sumber, graf dan laporan linker per target |

**Critical test scenarios**

- AC-01, AC-25 · Buka R lalu U dari luar pohon kerja dengan jaringan mati dan bandingkan profil. Beranda lengkap diuji pada S07.
- AC-10 · Periksa berkas paket, penautan dan dependensi teresolusi. Tolak referensi uji meskipun tidak terpanggil.

## Build plan

T1 memerlukan prasyarat di atas. Tiap langkah berikut memakai hasil langkah sebelumnya. Setelah perubahan, ulangi uji tahap terdampak.

1. **T1** · Turunkan struktur minimal dari G00a dan bekukan pin. Pastikan O02 unik terhadap PoC lalu verifikasi metadata lalu buka R arm64 dari lokasi terpisah (AC-01, AC-10)
2. **T2** · Sambungkan U ke bootstrap sama dengan identitas berbeda. Bandingkan graf dan buktikan tidak ada akses silang profil (AC-10, AC-25)
3. **T3** · Reproduksi kedua bundle dari salinan bersih dengan instruksi baru. Bandingkan daftar input, dependensi dan jalur runtime (AC-01, AC-10, AC-25)

## Consequences

**Positive**

- Penambahan simulasi kelak tidak memerlukan perubahan inti rilis.

**Negative / tradeoffs**

- Dua komposisi menambah pengujian kesetaraan tiap kali pin berubah.

## Follow-up

- [x] Rekam kedua ID O02, hasil uji isolasi, resep build teruji dan hasil pemeriksaan awal untuk S03. [Bukti dan resep](../../../plan/development-waves/S02/development-report.md)
