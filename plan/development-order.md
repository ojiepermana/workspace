# Urutan development Blood Workspace Shell

**Sumber urutan pengerjaan** · [PRD v1.1](workpaces.md) §10 · [Scope](../docs/scope/index.md) · [Gelombang](development-waves.md) · [Timeline](development-timeline.md) · [Progres](development-progress.md) · [Keterlacakan](requirements-traceability.md)

**Urutan build-first.** G00a di S01 membuka S02 setelah commit terverifikasi, review independen, pengujian dan serah terima Parent. G00b wajib pada S16 Gelombang 06 sebelum G09c dan S17. G10 tetap memerlukan semua kriteria penerimaan pada kandidat akhir. [Protokol](../docs/specs/0001-technical-feasibility/verify.md). R berarti rilis dan U berarti uji.

## Execution plan

Urutan serial untuk satu pengembang mengikuti nomor fitur di scope. Phase adalah tahap PRD. Hard Dependencies wajib selesai, Soft Dependencies membantu integrasi tanpa menahan awal. ∅ berarti tidak ada. P0 menandai fondasi, pertemuan cabang atau penghalang bukti utama. P1 tetap wajib untuk v1. Kompleksitas mempertimbangkan jumlah transisi, permukaan native dan kesulitan mengulang kegagalan.

| Execution Order | Phase | Scope ID | Scope Name | Scope Reference | Spec Reference | Hard Dependencies | Soft Dependencies | Priority | Complexity | Parallel Group | Required Verification | Completion Gate |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 01 | 00 | S01 | Kelayakan teknis Blood Native UI | [S01](../docs/scope/foundation.md#s01) | [0001](../docs/specs/0001-technical-feasibility/index.md) | ∅ | ∅ | P0 | Tinggi | A | Pin, V1, jalur simpan normal dan gagal serta RC1 F | G00a · layak membangun |
| 02 | 01 | S02 | Fondasi proyek dan bundle | [S02](../docs/scope/foundation.md#s02) | [0002](../docs/specs/0002-project-foundation/index.md) | S01 | ∅ | P0 | Tinggi | A | Dua artefak, tautan dan peluncuran luar checkout | G01a · bundle R dan U terpisah |
| 03 | 01 | S03 | Standar kode dan pemeriksaan lokal | [S03](../docs/scope/foundation.md#s03) | [0003](../docs/specs/0003-local-build-checks.md) | S02 | ∅ | P0 | Rendah | A | Kontrol positif dan negatif pada pemeriksaan dependensi | G01b · pemeriksaan dapat diulang |
| 04 | 02 | S04 | Kontrak domain dan kepemilikan state | [S04](../docs/scope/foundation.md#s04) | [0004](../docs/specs/0004-shell-domain-contracts/index.md) | S03 | ∅ | P0 | Tinggi | A | Tabel transisi, event lama, efek ganda. RC2 · token generation dan mountSeq sebelum dispatch | G02 · kontrak tunggal stabil |
| 05 | 03 | S05 | Siklus jendela tunggal | [S05](../docs/scope/shell.md#s05) | [0005](../docs/specs/0005-window-lifecycle.md) | S04 | ∅ | P0 | Tinggi | B | Kontrak siklus dengan event terkontrol, tiga jalur dan RC1. Regresi native lokal wajib. Matriks host di S16 G00b | G03 · satu jendela dan satu keluar |
| 06 | 04 | S06 | Token visual dan kontrol dasar | [S06](../docs/scope/shell.md#s06) | [0006](../docs/specs/0006-visual-controls.md) | S04 | S05 | P1 | Sedang | B | Kontrol Blood UI, fokus, tema dan gerak terkontrol. Regresi native lokal wajib. Matriks host di S16 G00b | G04a · primitif dapat dipakai |
| 07 | 04 | S07 | Beranda kosong dan Tambah Aplikasi | [S07](../docs/scope/shell.md#s07) | [0007](../docs/specs/0007-empty-home.md) | S05, S06 | ∅ | P0 | Sedang | C | AC-01, AC-02 pada dua pemicu. RC5 · empat jejak per profil R dan U | G04b · perjalanan kosong lengkap |
| 08 | 05 | S08 | Navigasi, menu dan fokus | [S08](../docs/scope/shell.md#s08) | [0008](../docs/specs/0008-navigation-input/index.md) | S07 | ∅ | P0 | Tinggi | C | Lima menu melalui adapter, Edit, fokus dan pemicu tunggal. Regresi native lokal wajib. Matriks host di S16 G00b | G05 · shell dapat dioperasikan |
| 09 | 06 | S09 | Preferensi lokal dan perlindungan berkas | [S09](../docs/scope/preferences.md#s09) | [0009](../docs/specs/0009-local-preferences/index.md) | S08 | ∅ | P1 | Tinggi | D1 | Matriks skema dan hash berkas terlindung. RC3 · backup setelah dua kegagalan SyncDir dan restart, lalu finalisasi | G06a · data lama terlindung |
| 10 | 06 | S10 | Pemulihan jendela dan keluar aman | [S10](../docs/scope/preferences.md#s10) | [0010](../docs/specs/0010-window-restoration.md) | S09, S05 | ∅ | P1 | Tinggi | D1 | Pemulihan dua peluncuran dengan fixture perubahan layar. Regresi native lokal wajib. Matriks host di S16 G00b | G06b · pemulihan dua peluncuran |
| 11 | 07 | S11 | Snapshot AppSource dan MiniDock dinamis | [S11](../docs/scope/integration.md#s11) | [0011](../docs/specs/0011-app-source-snapshots/index.md) | S08 | S09 | P0 | Tinggi | D2 | AC-04, AC-06 bagian daftar, AC-08, §7.3. RC4 · notifikasi perubahan, requestSeq dan respons tertunda untuk AC-11 | G07 · daftar dinamis tepercaya |
| 12 | 08 | S12 | Sesi generik dan bukti AC-11 | [S12](../docs/scope/integration.md#s12) | [0012](../docs/specs/0012-generic-sessions/index.md) | S11 | S10 | P0 | Tinggi | D2 | AC-11 lengkap dan AC-05 hingga AC-08, AC-12, AC-13, AC-17 hingga AC-19, AC-22 hingga AC-24. RC2 dan RC4 · daftarkan ulang, lepas klik lama dan periksa konfigurasi U | G08a · bukti ID baru dan hitungan sesi |
| 13 | 08 | S13 | Komposisi tampilan kontekstual | [S13](../docs/scope/integration.md#s13) | [0013](../docs/specs/0013-contextual-composition.md) | S12 | ∅ | P0 | Sedang | E1 | AC-28, masukan pada panel dan fokus. RC2 dan RC4 · rename AC-06, ganti layout dalam satu sesi, tolak aksi lama | G08b · dua konfigurasi pulih |
| 14 | 09 | S14 | Pemulihan sumber dan sesi | [S14](../docs/scope/quality.md#s14) | [0014](../docs/specs/0014-failure-recovery.md) | S13 | S10 | P0 | Tinggi | E1 | AC-09 bagian sumber dan sesi, AC-14 hingga AC-16, AC-27. RC4 · injeksi per permintaan dan pendaftaran | G09a · kegagalan terisolasi |
| 15 | 09 | S15 | Diagnostik lokal dan kegagalan simpan | [S15](../docs/scope/quality.md#s15) | [0015](../docs/specs/0015-local-diagnostics.md) | S10, S12 | S14 | P1 | Tinggi | E2 | AC-09, AC-20, AC-22, AC-24, retensi. RC1 dan RC3 · modal, backup dan pelepasan sesi sekali | G09b · kegagalan simpan aman |
| 16 | 09 | S16 | Stabilitas sesi dan aksesibilitas | [S16](../docs/scope/quality.md#s16) | [0016](../docs/specs/0016-stability-accessibility.md) | S14, S15 | ∅ | P0 | Tinggi | F | V1–V6 terintegrasi, AC-23, AC-24, AC-26 dan matriks visual. RC6 · kalibrasi waktu, frame dan input sebelum G00b | G00b sebelum G09c · siap validasi rilis |
| 17 | 10 | S17 | Validasi rilis mandiri | [S17](../docs/scope/quality.md#s17) | [0017](../docs/specs/0017-release-validation/index.md) | S16 | ∅ | P0 | Tinggi | F | Sesudah G00b dan G09c. Regresi 28 AC, §8.1, §8.2, §10. RC5 dan RC6 · delapan jejak AC-02 dan pengukuran kandidat terkalibrasi | G10 · paket penerimaan lengkap |

## Dependency dan milestone

Garis tebal menandai jalur kritis berdasarkan effort Realistic. Garis panah biasa menandai ketergantungan wajib lain, panah putus menunjukkan saran integrasi. Label hijau menyatakan hasil penting pada simpul yang terhubung, tanpa menambah pekerjaan atau durasi.

```mermaid
flowchart TD
    S01["S01 · Kelayakan teknis Blood Native UI"]
    S02["S02 · Fondasi proyek dan bundle"]
    S03["S03 · Standar kode dan pemeriksaan lokal"]
    S04["S04 · Kontrak domain dan kepemilikan state"]
    S05["S05 · Siklus jendela tunggal"]
    S06["S06 · Token visual dan kontrol dasar"]
    S07["S07 · Beranda kosong dan Tambah Aplikasi"]
    S08["S08 · Navigasi, menu dan fokus"]
    S09["S09 · Preferensi lokal dan perlindungan berkas"]
    S10["S10 · Pemulihan jendela dan keluar aman"]
    S11["S11 · Snapshot AppSource dan MiniDock dinamis"]
    S12["S12 · Sesi generik dan bukti AC-11"]
    S13["S13 · Komposisi tampilan kontekstual"]
    S14["S14 · Pemulihan sumber dan sesi"]
    S15["S15 · Diagnostik lokal dan kegagalan simpan"]
    S16["S16 · Stabilitas sesi dan aksesibilitas"]
    S17["S17 · Validasi rilis mandiri"]
    S01 --> S02
    S02 --> S03
    S03 --> S04
    S04 --> S05
    S04 --> S06
    S05 --> S07
    S06 --> S07
    S07 --> S08
    S08 --> S09
    S09 --> S10
    S05 --> S10
    S08 --> S11
    S11 --> S12
    S12 --> S13
    S13 --> S14
    S10 --> S15
    S12 --> S15
    S14 --> S16
    S15 --> S16
    S16 --> S17
    S05 -.-> S06
    S09 -.-> S11
    S10 -.-> S12
    S10 -.-> S14
    S14 -.-> S15
    S01 --- G0{"G00a · Jalur build sementara"}
    S04 --- G2{"G02 · Kontrak stabil"}
    S07 --- M1(["Alur kosong berfungsi"])
    S08 --- M2(["Menu dan navigasi"])
    S10 --- M3(["Pemulihan"])
    S12 --- G8{"G08a · Bukti AC-11"}
    S16 --- GB{"G00b · Host terintegrasi"} --> G9{"G09c · Siap validasi"}
    S17 --- G10{"G10 · Penerimaan"}
    classDef critical fill:#fce9d7,stroke:#a53e06,color:#532409,stroke-width:2px
    classDef side fill:#e3efff,stroke:#2866a0,color:#10395f
    classDef gate fill:#def5ea,stroke:#187054,color:#0e4537
    class S01,S02,S03,S04,S05,S07,S08,S11,S12,S13,S14,S16,S17 critical
    class S06,S09,S10,S15 side
    class G0,GB,G2,G8,G9,G10,M1,M2,M3 gate
    linkStyle 0,1,2,3,5,7,11,12,13,14,17,19 stroke:#b45016,stroke-width:3px
```

**Jalur kritis teknis** · S01 → S02 → S03 → S04 → S05 → S07 → S08 → S11 → S12 → S13 → S14 → S16 → S17. Durasi dihitung dari jam setiap Build plan pada [timeline](development-timeline.md). Semua pekerjaan tetap dijadwalkan satu demi satu pada baseline. Penundaan cabang di luar jalur kritis juga menggeser akhir bila waktu satu pengembang habis.

| Grup | Kapan pekerjaan bisa dipisah | Titik penyatuan dan risiko |
|---|---|---|
| A | S01 sampai S04 berurutan. S02 menggunakan resep dan pin sementara setelah G00a | S02 wajib memeriksa O02 pada setiap artefak |
| B | S05 dan S06 sesudah S04. Kontrol dasar dapat diperiksa pada jendela S02 | S07 memerlukan keduanya agar ukuran, fokus dan close sesuai host |
| C | S07 lalu S08 membentuk jalur kosong melalui Navigator yang dipakai seterusnya | G05 menutup interaksi dasar sebelum cabang profil dan sumber |
| D1 serta D2 | Sesudah S08, S09 → S10 dapat dipisahkan dari S11 → S12. S11 memakai profil S02, S12 dapat menguji sesi tanpa persistence | S15 menunggu S10 dan S12. Jalur keluar dengan kegagalan simpan serta sesi hidup perlu diuji bersama |
| E1 serta E2 | Setelah S12, S13 → S14 dapat berjalan bersamaan dengan S15 bila S10 tersedia | S15 boleh menguji pesan dari masukan sintetis. S16 mengulang kegagalan lintas kategori pada alur lengkap |
| F | S16 menunggu S14 dan S15. S16 memerlukan G00b untuk G09c. S17 sesudah keduanya | Penyesuaian kandidat membatalkan hasil terdampak. G10 meminta regresi lengkap pada pasangan akhir |

## Prasyarat dan risiko perubahan urutan

[RC1 sampai RC6](development-progress.md#review-rc) memperinci pengujian pada urutan yang ada. Tanda RC menunjuk ke keputusan review. Rujukan ke tahap berikutnya menunjukkan kapan uji terintegrasi diulang. Contohnya, S08 menguji intent lama dengan data terkendali dan S12 mengulang dengan pendaftaran U yang sesungguhnya.

Setiap gate menahan konsumen langsungnya. Jika urutan berubah, periksa juga konsumen transitif sebelum mencatat ulang jadwal. Semua scope mengulang regresi bagian yang sudah tersedia dan merekam lingkungan, hasil, kegagalan dan bukti di tiap sesi.

| Scope | Prasyarat lokal | Dapat menahan langsung | Risiko mendahului prasyarat |
| --- | --- | --- | --- |
|  [S01](../docs/scope/foundation.md#s01) | Mac arm64 dan CLT, pin lokal serta arsip V1 dan F | S02 lewat G00a | Gagal simpan atau pelepasan berulang menghalangi S02. |
| [S02](../docs/scope/foundation.md#s02) | G00a dan O02 disetujui dengan uji unik serta profil wajib | S03 | Pergantian identitas memutus pemulihan profil. |
| [S03](../docs/scope/foundation.md#s03) | Manifest dan paket aktual | S04 | Pemeriksaan menebak konfigurasi sehingga bisa meloloskan kebocoran. |
| [S04](../docs/scope/foundation.md#s04) | Konvensi dan jalur uji tanpa jendela | S05, S06 | Perbedaan makna ID memaksa perubahan semua konsumen. |
| [S05](../docs/scope/shell.md#s05) | Model proses dan exit, jalur host teruji | S07, S10 | Sinyal tutup ganda membuang sesi sebelum keputusan simpan. |
| [S06](../docs/scope/shell.md#s06) | Aturan interaksi dan bukti native S01 | S07 | Penyesuaian kontrol berulang merusak target klik dan fokus. |
| [S07](../docs/scope/shell.md#s07) | Jendela dan kontrol dasar siap | S08 | Risiko membuat Navigator pengganti dan memindahkan ownership. |
| [S08](../docs/scope/shell.md#s08) | Satu alur pulang yang berfungsi | S09, S11 | Pintasan dapat dikonsumsi dua kali oleh panel dan menu. |
| [S09](../docs/scope/preferences.md#s09) | Aksi visibilitas dan profil valid | S10 | Penulisan awal dapat menimpa berkas asing. |
| [S10](../docs/scope/preferences.md#s10) | Geometri normal dan izin menulis diketahui | S15 | Fullscreen atau monitor hilang dapat merusak posisi sesi berikut. |
| [S11](../docs/scope/integration.md#s11) | Navigator, rel, fokus dan U siap | S12 | Daftar parsial dapat dianggap penghapusan. |
| [S12](../docs/scope/integration.md#s12) | Snapshot tepercaya, pembuatan ID saat runtime | S13, S15 | Sesi bisa melekat ke indeks atau menerima hasil masa hidup lama. |
| [S13](../docs/scope/integration.md#s13) | Penyedia dan ownership sesi terbukti | S14 | Sisa aksi atau slot lama tidak terdeteksi dengan sumber kosong. |
| [S14](../docs/scope/quality.md#s14) | Dua komposisi dan antrean uji terkontrol | S16 | Tanpa aksi kontekstual, hasil lama yang merebut toolbar bisa luput. |
| [S15](../docs/scope/quality.md#s15) | Jalur keluar dengan sesi dan profil tersimpan | S16 | Log atau retry dapat menghapus pesan lain dan memicu pelepasan ganda. |
| [S16](../docs/scope/quality.md#s16) | Injeksi kesalahan, penghitung stabil dan pengamat eksternal, dua layar, operator VoiceOver dan semua V1–V6 | G00b → G09c → S17 | Bukti memori bisa bias sebelum semua resource tersedia. |
| [S17](../docs/scope/quality.md#s17) | Kandidat bersih dan alat pengukuran yang sudah dikalibrasi | Penerimaan v1 | Perubahan sesudah pengukuran membatalkan bukti kandidat. |

## Alasan dan batas keputusan

- S01 sampai S04 memisahkan apa yang dapat dibaca di API, apa yang dibuktikan di perangkat dan apa yang dipilih sebagai kontrak. Standar proyek S03 baru diambil setelah scaffold tersedia.
- S07 menarik alur AddApps dari tahap 05 supaya satu perjalanan riil terbukti pada tahap 04. S08 melengkapinya dengan Settings dan menu. S11 memvalidasi daftar sebelum S12 membuka sesi. Tidak ada Navigator sementara.
- Pengujian per tahap mengurangi biaya umpan balik. Kriteria seperti AC-09 memotong sumber, tampilan dan preferensi. Bukti awal tidak menutup skenario yang masih menunggu integrasi. AC-11 wajib dibuktikan pada S12 dan diulang di S17.
- Identitas aplikasi, sesi, pilihan dan revisi mengacu ke [0004](../docs/specs/0004-shell-domain-contracts/index.md). Semua nama operasi dalam spec adalah kontrak internal kecuali API paket yang dijelaskan di [bukti statis](../docs/specs/0001-technical-feasibility/rationale.md).
- G10 meminta seluruh §8.1 lulus dan semua hasil §8.2 ditinjau, termasuk keputusan penyimpangan. Tidak ada pekerjaan Mini App, instalasi, pemuatan dinamis, layanan daring atau distribusi publik.

## Batas dependensi native

Gelombang 02 sampai 05 tetap menjalankan build, pemeriksaan statis, uji logika, integrasi dan regresi native lokal sesuai scope. Pemilik adapter membuktikan jalur yang dipakai atau menahan gate lokal yang gagal. Laporkan bukti dan batas versi ke S16. Hanya pengulangan matriks host lengkap dan keputusan akhir yang dijadwalkan di G00b. G00a membuka fondasi hanya selama pin bisa dipulihkan. Bukti gagal seperti menu V5 tetap tercatat dan wajib ditindaklanjuti di S08 sebelum uji ulang S16. O02 sudah diputuskan. R `io.github.ojiepermana.workspace` dan U `io.github.ojiepermana.workspace.test`. S02 memeriksa keunikan, metadata dan isolasi profil terhadap PoC dan satu sama lain.

## Kriteria host sesuai tahap

S05 G03 menahan kegagalan pada urutan keluar dan lifecycle lokal melalui event terarah, S06 G04a pada kontrol dengan tema dan gerak terkendali, S08 G05 pada lima deklarasi menu, pemilik Edit dan keyboard di adapter dengan fixture, S10 G06b pada pemulihan dua peluncuran serta monitor sintetis. Periksa setiap regresi host yang tersedia sekarang. Uji fisik terintegrasi lintas perangkat, aksesibilitas penuh dan instalasi menu lengkap yang terhambat di pin awal tetap terbuka sampai S16. Wajib memperbaiki V5 dan membuktikannya sebelum keluar dari S16. Gunakan [peta bukti](requirements-traceability.md#pemisahan-bukti-per-gate-lokal).
