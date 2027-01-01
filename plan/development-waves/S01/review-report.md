# Review, main, 2027-01-01

## S01 T1 · Adopsi V1 untuk G00a

**Reviewed by**: Astra high (sesi independen `S01-T1-review01`, perubahan T2 oleh Sol)
**Scope**: 46 berkas dalam diff terarah main terhadap origin/main, `80845087cc18e22c12393c507ee6e92ea6b75467...0e323fa32131e2708f754038138183aaf3fb96bd`. Putusan terbatas pada pin, arsitektur dan kontrak V1.
**Verdict**: Approve

### Summary

Bukti A dan B mendukung adopsi V1 untuk bagian teknis AC-01 dan AC-10 sesuai [0001](../../../docs/specs/0001-technical-feasibility/verify.md#g00a). Manifest, lock, resep bundle, metadata A/B dan jejak luring B identik dengan basis. Tidak ada temuan yang menghalangi T1. Keputusan ini hanya mencakup probe pada macOS 27.3.1.

### Strengths

- [Manifest](../../../experiments/s01/package.blood) dan [lock](../../../experiments/s01/package.lock) sesuai dengan CLI Blood 0.0.23, revisi d1b78d0b, store ce5d0f30. Delapan dependensi termasuk ui dan ui.app mengacu ke `f3fc22cb0beab5bef698feaf274a7d472deb61af`. SHA256 lock `6d64c775894d3166baa8347ece9fbce0757e01801367459d4b907cd643880a75` cocok dengan arsip headless. Host terkonfirmasi arm64, CLT 27.3.0.0.1796019205 dan SDK 27.3.
- [Metadata A dan B](../../../experiments/s01/evidence/binaries.txt) baris 1–29 dan 30–58 menunjukkan dua Mach-O arm64 bertanda tangan valid dengan tautan sistem saja. [Hasil V1](../../../experiments/s01/README.md#hasil-a-dan-b-pada-31-desember-2026-menurut-versi-blood-0023) memisahkan peluncuran A lewat open dari B dengan jaringan dan akses checkout ditolak. [Log B](../../../experiments/s01/evidence/offline.log) mempertahankan handle 4294967297 sampai keputusan. Pengamatan satu jendela AX dan exit 0 berasal dari laporan peluncuran.

### Test coverage

Review baca-saja mencocokkan arsip, hash, versi CLI dan resep frozen. Tidak ada peluncuran GUI ulang. [Hasil headless](../../../experiments/s01/evidence/t2-headless.log) mencatat 10 tes dijalankan dan lulus. Keempat belas header SHA pada jejak F cocok dengan identitas F yang dicatat terpisah dari executable CLI dan A/B. Putusan T2 memerlukan penilaian jejak V3 dan RC1 tersendiri.

[S02](../../../docs/specs/0002-project-foundation/index.md) tetap harus membuktikan keunikan O02, isolasi R/U dari PoC, build bersih dan profil terpisah. [S16 T5](../../../docs/specs/0016-stability-accessibility.md#g00b) wajib mengulang V1–V6 terintegrasi, termasuk RC1, input tersembunyi, minimize, Dock, sleep dan wake alami, dua layar, perbaikan menu V5, Edit, VoiceOver, tema serta Reduce Motion. API dan minimum macOS final menunggu G00b sebelum G09c dan S17. Nilai minos 15.0 hanya metadata binary.

## S01 T2 · Simpan dan keluar pada F untuk G00a

**Reviewed by**: Astra high (sesi independen `S01-T2-review02`, penulis Sol)
**Scope**: 46 berkas pada main terhadap origin/main, `80845087cc18e22c12393c507ee6e92ea6b75467...0e323fa32131e2708f754038138183aaf3fb96bd`. Putusan terbatas pada bagian teknis AC-20 dan AC-22.
**Verdict**: Approve with nits

### Summary

Sembilan kasus V3 dan tiga proses RC1 pada F mendukung [G00a](../../../docs/specs/0001-technical-feasibility/verify.md#g00a). Masing-masing memakai PID berbeda, keputusan manual, satu handle stabil, satu pelepasan sesudah keputusan dan exit 0. Dua mutasi melalui stdin memperlihatkan batas validator. Kedua penyimpangan itu absen pada dua belas arsip yang ditinjau.

### Minor

#### 🟡 Fokus latar sesudah pilihan awal, `experiments/s01/trace.awk:44–54`

**Problem**: Sesudah fokus awal, pemeriksa mengizinkan kontrol latar saat modal aktif. Mengubah `control=skip` menjadi `control=settings` pada baris 25 salinan `rc1-f-skip.log` tetap menghasilkan exit 0 dari `sh rc1.sh trace skip -`.

**Why it matters**: Perpindahan fokus ke Pengaturan ketika permintaan keempat tiba dapat lolos replay meskipun penghitung aksi tetap.

**Suggested fix**: Tolak `select` dan `settings` saat modal aktif. Pertahankan penanganan transisi aktivasi arsip D dan tambahkan mutasi fokus latar ke kontrol negatif.

#### 🟡 Hitungan dapat naik kembali dari nol di replay, `experiments/s01/trace.awk:29–33`

**Problem**: Pemeriksa hanya menyimpan nilai tick positif. Mengganti `ticks: 2,` dengan `ticks: 0,` dalam salinan `v3-f-red.log` menciptakan urutan 3 → 0 → 1 → 0 yang tetap diterima `sh rc1.sh trace normal -` dengan exit 0.

**Why it matters**: Replay dapat melewatkan penundaan yang dimulai lagi tepat sebelum hasil tulis pertama.

**Suggested fix**: Sejak permintaan pertama, bandingkan dengan sampel sebelumnya termasuk nol. Tambahkan kontrol negatif untuk kenaikan ini dan pertahankan nol sebelum permintaan pertama sebagai keadaan awal yang sah.

### Strengths

- [Probe](../../../experiments/s01/main.blood) menahan keputusan sampai hasil tulis tersedia. Ia mengembalikan slot Runner sebelum menghitung jendela dan mengarahkan fokus ke Coba Lagi setelah kontrol tersedia tanpa menimpa pilihan kedua.
- [Peluncur](../../../experiments/s01/rc1.sh) mengisolasi profil dan memeriksa byte 01 atau ketiadaan berkas. Mode collect memerlukan pemeriksaan tindakan terpisah dan tidak dapat menyamar sebagai RC1 ketat.

### Test coverage

Sembilan checksum sumber [arsip headless](../../../experiments/s01/evidence/t2-headless.log) cocok. Arsip mencatat 10 tes Blood dijalankan dan lulus. Saya menjalankan `sh trace_tests.sh` dari direktori eksperimen dengan hasil 48 mutasi ditolak serta kontrol guard lama dan tiga scope collect ditolak sebagaimana diharapkan. Saya memeriksa terpisah keenam log ketat dan enam log collect dari [matriks F dan RC1](../../../experiments/s01/README.md#bukti-native-f), SHA256 `b8618bb748aa0f5e8c5f6604ba6b793ed5238c878e43b5bf9e4aeb11f866bce6`. Ketiga pemicu normal menunjukkan satu tulis sukses. Kesembilan jalur gagal menunjukkan fokus pertama Coba Lagi, navigasi dua arah dan satu keputusan akhir. Lima jalur retry memperlihatkan gagal ulang lalu sukses. Empat jalur skip selesai tanpa retry. Setiap log berakhir dengan `runner_closed remaining=0 handle=0` lalu `exit=0`.

Bukti byte dan tindakan berasal dari peluncuran asli. Klik Dock saat modal tertunda berasal dari laporan operator. Minimize didukung urutan input dan pengamatan, tanpa flag AXMinimized pasif. Pengulangan lintas pemicu saat kontrol berbagi menutupi tombol merah sah untuk G00a. Review ini tidak membuka GUI. [S16 T5](../../../docs/specs/0016-stability-accessibility.md#g00b) tetap harus mengulang V1–V6 terintegrasi termasuk RC1, pengulangan pemicu asli, pelepasan sesi produk, input tersembunyi, sleep dan wake alami, dua layar, menu, Edit, VoiceOver, tema serta Reduce Motion. API dan versi minimum macOS masih sementara.

## Bukti rute Codex

Leader memeriksa metadata model dan reasoningEffort dari read_thread melalui ID sesi anak pada subAgentActivity. Mode session, penempatan delegated helper.

| Worker | ID host | Rute permintaan dan runtime | Hasil |
|---|---|---|---|
| /root/review01 | 01a2d0f5-76a2-7b01-83a6-cf0322c20033 | gpt-6.3-astra · high | cocok |
| /root/review02 | 01a2d0f6-8eea-72f1-a5d0-539822ad4762 | gpt-6.3-astra · high | cocok |

Leader menerima dua temuan minor untuk arsip ini sesudah memeriksa semua 12 profil secara terpisah. Pemeriksaan tambahan pada setiap sampel sejak permintaan pertama menunjukkan ticks hanya turun atau tetap, termasuk setelah nol. Selama modal tampil, seluruh kontrol berada di luar select dan settings, aksi latar tetap nol. Fokus aktif pertama adalah retry. Dua celah validator berdiri sendiri. Pemilik pengulangan S16 T5 perlu menambah kedua kontrol negatif sebelum memakai validator pada bukti baru. G00a memakai arsip yang sudah diperiksa langsung.
