# Timeline development Blood Workspace Shell

[Urutan dan dependency](development-order.md) · [Progres](development-progress.md) · [Keterlacakan](requirements-traceability.md) · [PRD v1.1](workpaces.md) §8 dan §10

**Proyeksi Realistic bersyarat** · 564 jam aktif (94 hari, 18,8 minggu). Dengan cadangan 24 jam, total 588 jam (98 hari, 19,6 minggu). [G01a](development-waves/S02/final-report.md), [G01b](development-waves/S03/final-report.md) dan [G02](development-waves/S04/final-report.md) lulus. S16 memerlukan G00b sebelum G09c. Tanggal selesai belum dapat dipastikan.

## Baseline historis sebelum keputusan build-first

[Percobaan pertama](../experiments/s01/README.md) membuktikan peluncuran luring. Menu bawaan berbeda, mask gerak tidak lengkap dan pemulihan dari minimize masih perlu bukti. Tambahan pengujian di S01 untuk semua skenario adalah 2 jam untuk pemasangan menu dan Edit, 2 jam untuk perubahan tema dan gerak serta 2 jam untuk mengisolasi pemulihan Dock dari aktivasi alat uji. Ini perkiraan pengulangan setelah koreksi host, di luar putaran awal. S01 berubah dari 40 / 54 / 78 menjadi 46 / 60 / 84 jam. Semua penerus bergeser satu hari efektif. Cadangan tetap. S02, S05, S06, S08 dan S10 belum memiliki dasar untuk perubahan biaya implementasi.

Angka DEV01 di atas mencatat proyeksi historis. Angka aktif di bawah mengikuti keputusan build-first. Waktu tunggu operator, layar tambahan dan perbaikan host tetap di luar jam kerja.

[DEV02](../experiments/s01/README.md#protokol-operator-untuk-rc1) menguji keputusan keluar lewat pesan Runner. [DEV03](../experiments/s01/README.md#hasil-rc1-d) menguji kedua pilihan lewat keyboard dan pemulihan fokus. Pengamatan log berjalan bersamaan dengan input. Durasi kerja aktif belum terukur. Estimasi T2 tetap 7 jam sampai V2 dan V3 lengkap. [DEV04](../experiments/s01/README.md#v3-pada-target-tersedia) menemukan guard yang gagal pada penyimpanan normal. Pengukuran input aplikasi belum menutup V2 sehingga estimasi tetap bersyarat. [DEV05](../experiments/s01/README.md#t2-tanpa-layar) menambah satu perintah pengulangan saat layar terkunci. Waktu operator dan sleep belum diukur. Jam rencana T2 dan lintasan penerus tetap. [DEV06](../experiments/s01/README.md#bukti-native-f) memasangkan fokus dan simpan pada F. Bantuan operator Dock dan penantian sleep alami belum masuk waktu aktif. T2 masih parsial. Kalibrasi DEV01 sampai DEV06 adalah riwayat sebelum keputusan baru. Catatan sesi dan bukti tetap berlaku.

## Asumsi dan metode

- Satu pengembang dibantu Codex, 5 hari per minggu, 6 jam efektif per hari, 30 jam per minggu. Day 1 mewakili awal S01. Kalender kerja belum tersedia. Hari kerja mencakup waktu review manusia dan koreksi hasil Codex. Tidak ada kapasitas pengembang kedua.
- Satuan dasar jam aktif. Development mencakup validasi teknis, implementasi, instrumen dan koreksi lokal. Review meliputi telaah perubahan, kontrak, kesetaraan R/U dan dokumentasi. Testing mencakup penulisan uji, pelaksanaan aktif, observasi perangkat, diagnosis dan regresi. Integration mencakup wiring, validasi antarbagian, perbaikan lintas modul, profiling terpadu dan konsolidasi bukti. Satu aktivitas dibebankan sekali. Persiapan dan pembacaan hasil uji pasif sudah ada di kolom aktif.
- Perkiraan dibangun dari pekerjaan tiap T pada Build plan. Jam development dipecah per T di tabel berikut. Review, testing dan integration diperkirakan sekali per scope karena beberapa T berbagi lingkungan dan suite. Uji terdampak masuk tiap scope. S16 menganggarkan pengulangan lintas fitur, S17 mengulang seluruh suite pada pasangan bersih.
- Optimistic memakai jalur pertama G00a dan satu putaran utama per kasus. Realistic mengizinkan koreksi lokal serta satu putaran integrasi ulang terarah. Conservative memasukkan perbandingan loop kedua, variasi event lebih luas dan pengulangan regresi setelah koreksi. Selisih per scope mengikuti risiko teknis pada tabel. Di luar tambahan tetap S01, pembagian komponen untuk kedua batas memakai proporsi Realistic, dibulatkan ke jam dan menempatkan sisa pada development. Angka bukan interval keyakinan statistik.
- Risk tinggi berarti kegagalan berpotensi mengubah kontrak, menunda integrasi native atau memaksa regresi berbiaya besar. Confidence rendah untuk perilaku host yang belum dibuktikan, sedang untuk integrasi berkontrak jelas tetapi belum diukur, tinggi untuk aturan lokal terdefinisi. Jika G00a atau G00b sesuai pemiliknya gagal, kegiatan yang bergantung padanya berhenti dan semua skenario perlu estimasi baru.

### Dampak [enam keputusan review](development-progress.md#review-rc)

Estimasi Realistic naik dari 540 menjadi 558 jam aktif. Tabel ini merinci tambahan yang sudah masuk ke estimasi per scope.

| Scope | Pekerjaan tambahan | Development (j) | Testing (j) | Integration (j) | Total (j) |
|---|---|---|---|---|---|
| S09 | RC3 · Backup lintas proses dan finalisasi | 3 | 2 | 1 | 6 |
| S13 | RC2 dan RC4 · Pemasangan ulang aksi dan konfigurasi U | 2 | 3 | 1 | 6 |
| S16 | RC6 · Kalibrasi waktu, frame dan input | 2 | 2 | 2 | 6 |
| Total | Realistic | 7 | 7 | 4 | 18 |

Tambahan per scope diperkirakan 4 jam pada Optimistic dan 10 jam pada Conservative, bergantung pada pengulangan yang diperlukan.

Kasus minimize, klik usang, notifikasi sumber dan pemantauan jaringan memakai matriks uji serta pengamat yang telah dianggarkan pada tahap terkait. Tidak ada tambahan scope, dependency atau cadangan. S09 berada di cabang profil. Tambahan S13 dan S16 memperpanjang jalur kritis Realistic sebesar 12 jam. Ketiga tambahan memperpanjang jadwal satu pengembang sebesar 18 jam.

## Dasar perhitungan menurut Build plan

Jam T mengikuti urutan dari kiri ke kanan. Contoh S12 memiliki lima tugas development dengan 5 + 6 + 6 + 4 + 3 = 24 jam, ditambah 4 jam review, 13 jam testing dan 7 jam integrasi. Hasilnya 48 jam aktif.

| Scope | Build plan | Dev per T, Realistic (j) | Total O / R / C (j) | Penggerak beban dan rentang |
| --- | --- | --- | --- | --- |
| [S01](../docs/scope/foundation.md#s01) | [0001](../docs/specs/0001-technical-feasibility/index.md) | T1 6, T2 7 | 28 / 30 / 42 | Pin, adopsi V1 dan penutupan normal dan gagal pada F. Batas sementara dan rollback. |
| [S02](../docs/scope/foundation.md#s02) | [0002](../docs/specs/0002-project-foundation/index.md) | T1 6, T2 4, T3 2 | 19 / 24 / 34 | Pin dan dua bundle. Ketersediaan host, aset serta penautan dari lokasi bersih. |
| [S03](../docs/scope/foundation.md#s03) | [0003](../docs/specs/0003-local-build-checks.md) | T1 2, T2 3, T3 1 | 10 / 12 / 16 | Pemeriksaan lokal atas graf dan artefak. Variasi format laporan linker. |
| [S04](../docs/scope/foundation.md#s04) | [0004](../docs/specs/0004-shell-domain-contracts/index.md) | T1 5, T2 5, T3 6, T4 2 | 29 / 36 / 48 | Aturan murni, transisi panel serta matriks token usang. Biaya terutama pada pengujian kombinasi. |
| [S05](../docs/scope/shell.md#s05) | [0005](../docs/specs/0005-window-lifecycle.md) | T1 5, T2 5, T3 6, T4 4 | 29 / 36 / 52 | Pemulihan jendela nyata, pembacaan frame dan fokus. Urutan event berubah menurut kondisi host. Uji pemulihan modal dari minimize dan Dock. |
| [S06](../docs/scope/shell.md#s06) | [0006](../docs/specs/0006-visual-controls.md) | T1 3, T2 4, T3 3 | 15 / 18 / 24 | Komponen bersama dan tema. Penyesuaian ukuran setelah observasi Retina. |
| [S07](../docs/scope/shell.md#s07) | [0007](../docs/specs/0007-empty-home.md) | T1 4, T2 6, T3 4 | 20 / 24 / 31 | Jalur kosong sampai kembali. Penyesuaian komposisi awal dan dua pemicu. Sertakan empat jejak jaringan per profil. |
| [S08](../docs/scope/shell.md#s08) | [0008](../docs/specs/0008-navigation-input/index.md) | T1 4, T2 6, T3 7, T4 5 | 33 / 42 / 61 | Lima menu, panel, fokus, Edit dan routing. Perlu menghilangkan aksi ganda pada host. |
| [S09](../docs/scope/preferences.md#s09) | [0009](../docs/specs/0009-local-preferences/index.md) | T1 4, T2 5, T3 8, T4 2 | 28 / 36 / 53 | Publikasi backup, dua kegagalan SyncDir lintas proses, pemulihan dan finalisasi. Uji juga mode sementara. |
| [S10](../docs/scope/preferences.md#s10) | [0010](../docs/specs/0010-window-restoration.md) | T1 4, T2 5, T3 5, T4 2 | 24 / 30 / 44 | Normalisasi layar, gabung write dan retry saat keluar. Siklus relaunch fisik berulang. |
| [S11](../docs/scope/integration.md#s11) | [0011](../docs/specs/0011-app-source-snapshots/index.md) | T1 4, T2 6, T3 4, T4 6 | 29 / 36 / 48 | Kandidat lengkap, perbandingan revisi dan lima ukuran daftar. Fokus dapat hilang saat reorder. Ikat hasil yang ditahan ke permintaan asal. |
| [S12](../docs/scope/integration.md#s12) | [0012](../docs/specs/0012-generic-sessions/index.md) | T1 5, T2 6, T3 6, T4 4, T5 3 | 38 / 48 / 68 | Retensi, pelepasan, ID baru dan 1.000 perpindahan. Risiko lifetime dan salah atribusi event. Termasuk penggerak U dan klik lama setelah pendaftaran ulang. |
| [S13](../docs/scope/integration.md#s13) | [0013](../docs/specs/0013-contextual-composition.md) | T1 4, T2 6, T3 2 | 19 / 24 / 35 | Dua konfigurasi U, rename saat panel aktif dan pemasangan ulang aksi dalam satu sesi. Ulangi pada minimum dan saat status tersembunyi. |
| [S14](../docs/scope/quality.md#s14) | [0014](../docs/specs/0014-failure-recovery.md) | T1 4, T2 4, T3 5, T4 1 | 24 / 30 / 42 | Injeksi dan replay hasil usang. Koreksi urutan error dan hasil parsial. |
| [S15](../docs/scope/quality.md#s15) | [0015](../docs/specs/0015-local-diagnostics.md) | T1 4, T2 5, T3 2, T4 1 | 20 / 24 / 32 | Filter, rotasi dan pemulihan silang. Kondisi batas jam dan volume data sintetis. |
| [S16](../docs/scope/quality.md#s16) | [0016](../docs/specs/0016-stability-accessibility.md) | T1 3, T2 3, T3 4, T4 4, T5 17 | 52 / 72 / 104 | Tambahkan matriks fisik V1–V6, koreksi host dan keputusan akhir di G00b. Kalibrasi RC6 dan regresi G09c tetap. |
| [S17](../docs/scope/quality.md#s17) | [0017](../docs/specs/0017-release-validation/index.md) | T1 2, T2 2, T3 3, T4 3 | 36 / 42 / 60 | Resep bersih, instrumen, regresi semua profil dan dokumentasi. Termasuk review GA dan stabilisasi kandidat. Ulangi kontrol RC5 dan RC6. |

## Tiga skenario

Semua kolom effort di bawah dalam jam. Cadangan menyatakan kapasitas yang disediakan bila diperlukan. Hari dan minggu merupakan ekuivalen kerja. Label akhir dibulatkan ke atas sekali, tanpa menjumlahkan pembulatan tiap scope.

| Skenario | Dev | Review | Test | Integrasi | Aktif | Cadangan | Total jam | Hari efektif | Minggu efektif | Selesai dengan cadangan |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Optimistic | 217 | 40 | 133 | 63 | 453 | 12 | 465 | 77,5 | 15,5 | Day 78 |
| Realistic | 273 | 51 | 163 | 77 | 564 | 24 | 588 | 98 | 19,6 | Day 98 |
| Conservative | 387 | 72 | 227 | 108 | 794 | 36 | 830 | 138,33 | 27,67 | Day 139 |

**Cadangan terpisah**. Siapkan 6, 12 atau 18 jam menurut skenario untuk menyiapkan ulang lingkungan bersih bila akses mesin atau konfigurasi pengukuran berubah di luar baseline, dan 6, 12 atau 18 jam untuk sinkronisasi perubahan eksternal pada artefak dan bukti setelah pembekuan. Total 12, 24 atau 36 jam. Jangan membebankan ulang bug, percobaan loop kedua, kalibrasi normal atau regresi rutin ke cadangan. Tunggu ketersediaan Mac, versi OS tambahan, persetujuan namespace atau perbaikan upstream menambah waktu kalender sesuai kejadian, tanpa asumsi tanggal.

## Jadwal per scope

Earliest start DAG adalah batas teoretis setelah seluruh pendahulu wajib selesai bila kapasitas bebas. Mulai 1 dev dan Estimated finish adalah hari pertama dan terakhir yang digunakan satu orang dalam [urutan resmi](development-order.md). Dua scope dapat berbagi hari apabila sebagian jam tersisa. Semua jam dicatat satu kali. Tabel hanya memuat dependency wajib.

### Optimistic

| Scope | Development (j) | Review (j) | Testing (j) | Integration (j) | Total (j) | Hari kerja | Earliest start DAG | Mulai 1 dev | Estimated finish | Dependency | Risk | Confidence |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| [S01](../docs/scope/foundation.md#s01) | 12 | 2 | 10 | 4 | 28 | 4,67 | Day 1 | Day 1 | Day 5 | ∅ | Tinggi | Rendah |
| [S02](../docs/scope/foundation.md#s02) | 9 | 2 | 4 | 4 | 19 | 3,17 | Day 5 | Day 5 | Day 8 | S01 | Sedang | Sedang |
| [S03](../docs/scope/foundation.md#s03) | 4 | 2 | 3 | 1 | 10 | 1,67 | Day 8 | Day 8 | Day 10 | S02 | Rendah | Tinggi |
| [S04](../docs/scope/foundation.md#s04) | 15 | 3 | 8 | 3 | 29 | 4,83 | Day 10 | Day 10 | Day 15 | S03 | Sedang | Tinggi |
| [S05](../docs/scope/shell.md#s05) | 17 | 2 | 6 | 4 | 29 | 4,83 | Day 15 | Day 15 | Day 20 | S04 | Tinggi | Rendah |
| [S06](../docs/scope/shell.md#s06) | 8 | 2 | 3 | 2 | 15 | 2,5 | Day 15 | Day 20 | Day 22 | S04 | Sedang | Sedang |
| [S07](../docs/scope/shell.md#s07) | 11 | 2 | 4 | 3 | 20 | 3,33 | Day 20 | Day 22 | Day 25 | S05, S06 | Sedang | Tinggi |
| [S08](../docs/scope/shell.md#s08) | 17 | 3 | 8 | 5 | 33 | 5,5 | Day 23 | Day 26 | Day 31 | S07 | Tinggi | Rendah |
| [S09](../docs/scope/preferences.md#s09) | 15 | 2 | 8 | 3 | 28 | 4,67 | Day 29 | Day 31 | Day 36 | S08 | Tinggi | Sedang |
| [S10](../docs/scope/preferences.md#s10) | 13 | 2 | 6 | 3 | 24 | 4 | Day 33 | Day 36 | Day 40 | S09, S05 | Tinggi | Sedang |
| [S11](../docs/scope/integration.md#s11) | 17 | 2 | 7 | 3 | 29 | 4,83 | Day 29 | Day 40 | Day 44 | S08 | Tinggi | Sedang |
| [S12](../docs/scope/integration.md#s12) | 19 | 3 | 10 | 6 | 38 | 6,33 | Day 33 | Day 45 | Day 51 | S11 | Tinggi | Sedang |
| [S13](../docs/scope/integration.md#s13) | 9 | 2 | 6 | 2 | 19 | 3,17 | Day 40 | Day 51 | Day 54 | S12 | Sedang | Sedang |
| [S14](../docs/scope/quality.md#s14) | 12 | 2 | 8 | 2 | 24 | 4 | Day 43 | Day 54 | Day 58 | S13 | Tinggi | Sedang |
| [S15](../docs/scope/quality.md#s15) | 9 | 2 | 6 | 3 | 20 | 3,33 | Day 40 | Day 58 | Day 61 | S10, S12 | Sedang | Sedang |
| [S16](../docs/scope/quality.md#s16) | 21 | 3 | 20 | 8 | 52 | 8,67 | Day 47 | Day 61 | Day 70 | S14, S15 | Tinggi | Sedang |
| [S17](../docs/scope/quality.md#s17) | 9 | 4 | 16 | 7 | 36 | 6 | Day 56 | Day 70 | Day 76 | S16 | Tinggi | Sedang |

Jam aktif 453 (75,5 hari, 15,1 minggu). Cadangan 12 jam. Batas proyeksi Day 78.

### Realistic

| Scope | Development (j) | Review (j) | Testing (j) | Integration (j) | Total (j) | Hari kerja | Earliest start DAG | Mulai 1 dev | Estimated finish | Dependency | Risk | Confidence |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| [S01](../docs/scope/foundation.md#s01) | 13 | 2 | 10 | 5 | 30 | 5 | Day 1 | Day 1 | Day 5 | ∅ | Tinggi | Rendah |
| [S02](../docs/scope/foundation.md#s02) | 12 | 2 | 5 | 5 | 24 | 4 | Day 6 | Day 6 | Day 9 | S01 | Sedang | Sedang |
| [S03](../docs/scope/foundation.md#s03) | 6 | 2 | 3 | 1 | 12 | 2 | Day 10 | Day 10 | Day 11 | S02 | Rendah | Tinggi |
| [S04](../docs/scope/foundation.md#s04) | 18 | 4 | 10 | 4 | 36 | 6 | Day 12 | Day 12 | Day 17 | S03 | Sedang | Tinggi |
| [S05](../docs/scope/shell.md#s05) | 20 | 3 | 8 | 5 | 36 | 6 | Day 18 | Day 18 | Day 23 | S04 | Tinggi | Rendah |
| [S06](../docs/scope/shell.md#s06) | 10 | 2 | 4 | 2 | 18 | 3 | Day 18 | Day 24 | Day 26 | S04 | Sedang | Sedang |
| [S07](../docs/scope/shell.md#s07) | 14 | 2 | 5 | 3 | 24 | 4 | Day 24 | Day 27 | Day 30 | S05, S06 | Sedang | Tinggi |
| [S08](../docs/scope/shell.md#s08) | 22 | 4 | 10 | 6 | 42 | 7 | Day 28 | Day 31 | Day 37 | S07 | Tinggi | Rendah |
| [S09](../docs/scope/preferences.md#s09) | 19 | 3 | 10 | 4 | 36 | 6 | Day 35 | Day 38 | Day 43 | S08 | Tinggi | Sedang |
| [S10](../docs/scope/preferences.md#s10) | 16 | 3 | 7 | 4 | 30 | 5 | Day 41 | Day 44 | Day 48 | S09, S05 | Tinggi | Sedang |
| [S11](../docs/scope/integration.md#s11) | 20 | 3 | 9 | 4 | 36 | 6 | Day 35 | Day 49 | Day 54 | S08 | Tinggi | Sedang |
| [S12](../docs/scope/integration.md#s12) | 24 | 4 | 13 | 7 | 48 | 8 | Day 41 | Day 55 | Day 62 | S11 | Tinggi | Sedang |
| [S13](../docs/scope/integration.md#s13) | 12 | 2 | 7 | 3 | 24 | 4 | Day 49 | Day 63 | Day 66 | S12 | Sedang | Sedang |
| [S14](../docs/scope/quality.md#s14) | 14 | 3 | 10 | 3 | 30 | 5 | Day 53 | Day 67 | Day 71 | S13 | Tinggi | Sedang |
| [S15](../docs/scope/quality.md#s15) | 12 | 2 | 7 | 3 | 24 | 4 | Day 49 | Day 72 | Day 75 | S10, S12 | Sedang | Sedang |
| [S16](../docs/scope/quality.md#s16) | 31 | 5 | 26 | 10 | 72 | 12 | Day 58 | Day 76 | Day 87 | S14, S15 | Tinggi | Sedang |
| [S17](../docs/scope/quality.md#s17) | 10 | 5 | 19 | 8 | 42 | 7 | Day 70 | Day 88 | Day 94 | S16 | Tinggi | Sedang |

Jam aktif 564 (94 hari, 18,8 minggu). Cadangan 24 jam. Batas proyeksi Day 98.

### Conservative

| Scope | Development (j) | Review (j) | Testing (j) | Integration (j) | Total (j) | Hari kerja | Earliest start DAG | Mulai 1 dev | Estimated finish | Dependency | Risk | Confidence |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| [S01](../docs/scope/foundation.md#s01) | 19 | 3 | 12 | 8 | 42 | 7 | Day 1 | Day 1 | Day 7 | ∅ | Tinggi | Rendah |
| [S02](../docs/scope/foundation.md#s02) | 17 | 3 | 7 | 7 | 34 | 5,67 | Day 8 | Day 8 | Day 13 | S01 | Sedang | Sedang |
| [S03](../docs/scope/foundation.md#s03) | 8 | 3 | 4 | 1 | 16 | 2,67 | Day 13 | Day 13 | Day 16 | S02 | Rendah | Tinggi |
| [S04](../docs/scope/foundation.md#s04) | 25 | 5 | 13 | 5 | 48 | 8 | Day 16 | Day 16 | Day 24 | S03 | Sedang | Tinggi |
| [S05](../docs/scope/shell.md#s05) | 29 | 4 | 12 | 7 | 52 | 8,67 | Day 24 | Day 24 | Day 32 | S04 | Tinggi | Rendah |
| [S06](../docs/scope/shell.md#s06) | 13 | 3 | 5 | 3 | 24 | 4 | Day 24 | Day 33 | Day 36 | S04 | Sedang | Sedang |
| [S07](../docs/scope/shell.md#s07) | 18 | 3 | 6 | 4 | 31 | 5,17 | Day 33 | Day 37 | Day 42 | S05, S06 | Sedang | Tinggi |
| [S08](../docs/scope/shell.md#s08) | 31 | 6 | 15 | 9 | 61 | 10,17 | Day 38 | Day 42 | Day 52 | S07 | Tinggi | Rendah |
| [S09](../docs/scope/preferences.md#s09) | 28 | 4 | 15 | 6 | 53 | 8,83 | Day 48 | Day 52 | Day 61 | S08 | Tinggi | Sedang |
| [S10](../docs/scope/preferences.md#s10) | 24 | 4 | 10 | 6 | 44 | 7,33 | Day 57 | Day 61 | Day 68 | S09, S05 | Tinggi | Sedang |
| [S11](../docs/scope/integration.md#s11) | 27 | 4 | 12 | 5 | 48 | 8 | Day 48 | Day 68 | Day 76 | S08 | Tinggi | Sedang |
| [S12](../docs/scope/integration.md#s12) | 34 | 6 | 18 | 10 | 68 | 11,33 | Day 56 | Day 76 | Day 87 | S11 | Tinggi | Sedang |
| [S13](../docs/scope/integration.md#s13) | 18 | 3 | 10 | 4 | 35 | 5,83 | Day 67 | Day 87 | Day 93 | S12 | Sedang | Sedang |
| [S14](../docs/scope/quality.md#s14) | 20 | 4 | 14 | 4 | 42 | 7 | Day 73 | Day 93 | Day 100 | S13 | Tinggi | Sedang |
| [S15](../docs/scope/quality.md#s15) | 16 | 3 | 9 | 4 | 32 | 5,33 | Day 67 | Day 100 | Day 105 | S10, S12 | Sedang | Sedang |
| [S16](../docs/scope/quality.md#s16) | 45 | 7 | 38 | 14 | 104 | 17,33 | Day 80 | Day 106 | Day 123 | S14, S15 | Tinggi | Sedang |
| [S17](../docs/scope/quality.md#s17) | 15 | 7 | 27 | 11 | 60 | 10 | Day 97 | Day 123 | Day 133 | S16 | Tinggi | Sedang |

Jam aktif 794 (132,33 hari, 26,47 minggu). Cadangan 36 jam. Batas proyeksi Day 139.

## Jalur kritis dan waktu berlalu

S01 → S02 → S03 → S04 → S05 → S07 → S08 → S11 → S12 → S13 → S14 → S16 → S17. Untuk setiap scope, ambil akhir maksimum pendahulu wajib, lalu tambah effort scope itu. Jalur terpanjang tetap sama dalam tiga skenario. Pada Realistic, S05 lebih lama dari S06, S11 dan S12 bertemu S15 setelah S10 selesai, dan S14 menutup cabang yang lebih panjang menuju S16. Durasi teknis ini mengabaikan batas tenaga kerja dan cadangan.

| Skenario | Jalur kritis (j) | Hari teknis | Minggu teknis | Rangkaian satu pengembang (j) | Akhir aktif | Batas termasuk cadangan |
| --- | --- | --- | --- | --- | --- | --- |
| Optimistic | 366 | 61 | 12,2 | 453 | Day 76 | Day 78 |
| Realistic | 456 | 76 | 15,2 | 564 | Day 94 | Day 98 |
| Conservative | 641 | 106,83 | 21,37 | 794 | Day 133 | Day 139 |

Delapan jam ketahanan U pada S17 adalah waktu dinding pasif. Jadwalkan sesudah persiapan kandidat dan sebelum review hasil, misalnya malam setelah Day 92 pada Realistic. Pastikan satu mesin tetap aktif. Tidak ada delapan jam tenaga kerja tambahan. Observasi idle lima menit memakai periode sama untuk CPU dan memori. Jika pengujian pasif tidak dapat berlangsung di luar jam efektif atau terputus, geser review sampai tersedia satu jendela delapan jam utuh. Tambahan R delapan jam bila dipilih memakai jendela terpisah. Catat elapsed aktual dan jam aktif secara terpisah.

## Milestone per fase

| Tahap | Scope | Milestone terencana | Optimistic | Realistic | Conservative |
| --- | --- | --- | --- | --- | --- |
| 00 | [S01](../docs/scope/foundation.md#s01) | G00a · dasar build sementara | Day 5 | Day 5 | Day 7 |
| 01 | [S02](../docs/scope/foundation.md#s02) | G01a · bundle proyek pertama dapat diluncurkan di luar checkout | Day 8 | Day 9 | Day 13 |
| 01 | [S03](../docs/scope/foundation.md#s03) | G01b · pemeriksaan proyek siap | Day 10 | Day 11 | Day 16 |
| 02 | [S04](../docs/scope/foundation.md#s04) | G02 · kontrak bersama | Day 15 | Day 17 | Day 24 |
| 03 | [S05](../docs/scope/shell.md#s05) | G03 · satu jendela dan siklus native | Day 20 | Day 23 | Day 32 |
| 04 | [S07](../docs/scope/shell.md#s07) | G04b · Beranda kosong dapat digunakan, buka panel dan kembali | Day 25 | Day 30 | Day 42 |
| 05 | [S08](../docs/scope/shell.md#s08) | G05 · jalur lokal navigasi dan menu diuji | Day 31 | Day 37 | Day 52 |
| 06 | [S10](../docs/scope/preferences.md#s10) | G06b · pemulihan antarpeluncuran | Day 40 | Day 48 | Day 68 |
| 07 | [S11](../docs/scope/integration.md#s11) | G07 · daftar dinamis tepercaya | Day 44 | Day 54 | Day 76 |
| 08 | [S12](../docs/scope/integration.md#s12) | G08a · modularitas AC-11 dapat dibuktikan | Day 51 | Day 62 | Day 87 |
| 08 | [S13](../docs/scope/integration.md#s13) | G08b · komposisi, rename dan masa berlaku aksi | Day 54 | Day 66 | Day 93 |
| 09 | [S16](../docs/scope/quality.md#s16) | G00b lalu G09c · host dan kalibrasi selesai | Day 70 | Day 87 | Day 123 |
| 10 | [S17](../docs/scope/quality.md#s17) | G10 · akhir aktif termasuk validasi rilis | Day 76 | Day 94 | Day 133 |

Jendela percobaan S01 hanya bukti kelayakan. Bundle proyek pertama di S02 dapat dibuka sebelum seluruh fungsi tersedia. Pada Realistic validasi rilis S17 dimulai Day 88, setelah G09c di Day 87.

## Timeline mingguan

| Minggu | Hari kerja | Pembagian jam aktif atau cadangan | Hasil saat akhir minggu |
| --- | --- | --- | --- |
| 1 | Day 1 s.d. Day 5 | S01 (30 j) | G00a |
| 2 | Day 6 s.d. Day 10 | S02 (24 j), S03 (6 j) | G01a |
| 3 | Day 11 s.d. Day 15 | S03 (6 j), S04 (24 j) | G01b |
| 4 | Day 16 s.d. Day 20 | S04 (12 j), S05 (18 j) | G02 |
| 5 | Day 21 s.d. Day 25 | S05 (18 j), S06 (12 j) | G03 |
| 6 | Day 26 s.d. Day 30 | S06 (6 j), S07 (24 j) | G04a, G04b |
| 7 | Day 31 s.d. Day 35 | S08 (30 j) | Lanjut S08 |
| 8 | Day 36 s.d. Day 40 | S08 (12 j), S09 (18 j) | G05 |
| 9 | Day 41 s.d. Day 45 | S09 (18 j), S10 (12 j) | G06a |
| 10 | Day 46 s.d. Day 50 | S10 (18 j), S11 (12 j) | G06b |
| 11 | Day 51 s.d. Day 55 | S11 (24 j), S12 (6 j) | G07 |
| 12 | Day 56 s.d. Day 60 | S12 (30 j) | Lanjut S12 |
| 13 | Day 61 s.d. Day 65 | S12 (12 j), S13 (18 j) | G08a |
| 14 | Day 66 s.d. Day 70 | S13 (6 j), S14 (24 j) | G08b |
| 15 | Day 71 s.d. Day 75 | S14 (6 j), S15 (24 j) | G09a, G09b |
| 16 | Day 76 s.d. Day 80 | S16 (30 j) | Lanjut S16 |
| 17 | Day 81 s.d. Day 85 | S16 (30 j) | Lanjut S16 |
| 18 | Day 86 s.d. Day 90 | S16 (12 j), S17 (18 j) | G00b lalu G09c |
| 19 | Day 91 s.d. Day 95 | S17 (24 j), Cadangan (6 j) | G10 |
| 20 | Day 96 s.d. Day 98 | Cadangan (18 j) | Batas proyeksi |

### Perbandingan beban tiap minggu

| Minggu | Optimistic | Realistic | Conservative |
| --- | --- | --- | --- |
| 1 | S01, S02 | S01 | S01 |
| 2 | S02, S03, S04 | S02, S03 | S01, S02 |
| 3 | S04, S05 | S03, S04 | S02, S03 |
| 4 | S05, S06 | S04, S05 | S03, S04 |
| 5 | S06, S07 | S05, S06 | S04, S05 |
| 6 | S08 | S06, S07 | S05 |
| 7 | S08, S09 | S08 | S05, S06 |
| 8 | S09, S10, S11 | S08, S09 | S06, S07 |
| 9 | S11, S12 | S09, S10 | S07, S08 |
| 10 | S12 | S10, S11 | S08 |
| 11 | S12, S13, S14 | S11, S12 | S08, S09 |
| 12 | S14, S15 | S12 | S09 |
| 13 | S15, S16 | S12, S13 | S09, S10 |
| 14 | S16, S17 | S13, S14 | S10, S11 |
| 15 | S17 | S14, S15 | S11 |
| 16 | S17, Cadangan | S16 | S11, S12 |
| 17 | Selesai | S16 | S12 |
| 18 | Selesai | S16, S17 | S12, S13 |
| 19 | Selesai | S17, Cadangan | S13, S14 |
| 20 | Selesai | Cadangan | S14, S15 |
| 21 | Selesai | Selesai | S15 |
| 22 | Selesai | Selesai | S16 |
| 23 | Selesai | Selesai | S16 |
| 24 | Selesai | Selesai | S16 |
| 25 | Selesai | Selesai | S16, S17 |
| 26 | Selesai | Selesai | S17 |
| 27 | Selesai | Selesai | S17, Cadangan |
| 28 | Selesai | Selesai | Cadangan |

## Gantt relatif

Diagram memakai hari kerja berurutan. Nilai awal numerik hanya titik nol teknis untuk indeks ordinal Mermaid. Day 001 berarti Day 1. Jadwal memakai hari relatif. Tabel jam menjadi acuan jika renderer tidak menampilkan sumbu ordinal.

```mermaid
gantt
    title Realistic dalam hari kerja efektif
    dateFormat X
    axisFormat Day %j
    tickInterval 5day
    todayMarker off
    section Fondasi
    S01 G00a :crit, t1, 43200, 5d
    S02 Bundle :crit, t2, after t1, 4d
    S03 Pemeriksaan :crit, t3, after t2, 2d
    S04 Kontrak :crit, t4, after t3, 6d
    section Shell
    S05 Jendela :crit, t5, after t4, 6d
    S06 Token visual :t6, after t5, 3d
    S07 Beranda :crit, t7, after t6, 4d
    S08 Navigasi :crit, t8, after t7, 7d
    section Profil
    S09 Preferensi :t9, after t8, 6d
    S10 Pemulihan :t10, after t9, 5d
    section Integrasi
    S11 Snapshot :crit, t11, after t10, 6d
    S12 Bukti AC-11 :crit, t12, after t11, 8d
    S13 Komposisi :crit, t13, after t12, 4d
    section Ketahanan
    S14 Error :crit, t14, after t13, 5d
    S15 Log :t15, after t14, 4d
    S16 G00b lalu G09c :crit, t16, after t15, 12d
    section Rilis
    S17 Validasi :crit, t17, after t16, 7d
    Cadangan :t18, after t17, 4d
```

<a id="revisi-sesudah-g00"></a>

## Revisi sesudah G00a

S01 lulus G00a. Durasi aktif per kategori belum terukur. Sisa rencana Realistic mencakup 534 jam aktif untuk S02 sampai S17 dan 24 jam cadangan. S16 menuntaskan posisi, fullscreen, reopen, input tersembunyi, sleep dan wake, menu Indonesia, VoiceOver, tema, input dan penundaan keluar. Hitung ulang jam yang tersisa jika pin atau adapter berubah. Tinjau dampak pada S02, S05, S06, S08, S10 dan S15. Keputusan akhir berada pada G00b sebelum G09c.

## Pemindahan anggaran native

Perubahan mandat mengalihkan sebagian beban dari S01 ke S16 tanpa menambah scope atau menghapus AC. Angka pindahan dev, review, test dan integrasi adalah 10 + 1 + 5 + 2 jam pada Optimistic, 17 + 2 + 8 + 3 jam pada Realistic dan 24 + 3 + 11 + 4 jam pada Conservative. Sebanyak 17 jam development Realistic untuk V2 dan verifikasi ulang, T3 dan T4 lama serta keputusan final masuk S16 T5. T2 S01 tetap memerlukan penilaian risiko dan pemulihan API sementara. Durasi aktif realistis S01 turun dari 60 ke 30 jam dan S16 naik dari 42 ke 72 jam. Kedua scope berada di jalur kritis. Semua skenario mempertahankan total dan cadangan. Hasil G00a membuka S02 pada Day 6 Realistic. Penutupan G00b wajib sebelum G09c dan S17.
