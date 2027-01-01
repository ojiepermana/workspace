# Pengujian S01

## T1

**Lulus untuk integrasi T2 pada G00a.** Sesi S01-T1-test01 memakai V1 yang diadopsi pada main `0e323fa32131e2708f754038138183aaf3fb96bd`. Semua perintah berikut dijalankan dari akar repo. Jalur bukti relatif terhadap [eksperimen S01](../../../experiments/s01/README.md).

| Perintah | Exit | Hasil |
|---|---:|---|
| `git diff --exit-code origin/main..HEAD -- experiments/s01/package.lock experiments/s01/package.blood experiments/s01/build.sh experiments/s01/evidence/binaries.txt experiments/s01/evidence/offline.log` | 0 | Manifest, lock, build dan arsip V1 identik. |
| `blood --version`, `pkgutil --pkg-info=com.apple.pkg.CLTools_Executables`, `xcrun --show-sdk-version` | 0 masing-masing | Blood 0.0.23 #d1b78d0b, store #ce5d0f30, CLT 27.3.0.0.1796019205, SDK 27.3. Pin ui dan ui.app 0.1.0 mengikuti v0.0.23 pada delapan dependensi dengan commit `f3fc22cb0beab5bef698feaf274a7d472deb61af`. |
| `git show 8084508:experiments/s01/package.lock \| shasum -a 256` dan `shasum -a 256 experiments/s01/package.lock` | 0 keduanya | SHA256 arsip dan checkout sama dengan [rekaman tanpa layar](../../../experiments/s01/evidence/t2-headless.log), `6d64c775894d3166baa8347ece9fbce0757e01801367459d4b907cd643880a75`. |
| `codesign --verify --strict --verbose=2 <app>`, `file <bin>`, `otool -L <bin>`, `otool -l <bin>` | 0 tiap artefak | A, B dan F valid, Mach-O arm64, minos 15.0. Masing-masing menautkan 14 dependensi sistem di /System/Library atau /usr/lib. |
| `python3 -` dengan pembandingan SHA256, pin, dependensi dan minos di memori | 0 | A dan B cocok dengan [binaries.txt](../../../experiments/s01/evidence/binaries.txt). F cocok dengan 14 header proses F, SHA256 `b8618bb748aa0f5e8c5f6604ba6b793ed5238c878e43b5bf9e4aeb11f866bce6`. Dua pemeriksaan awal keluar 1 karena menghitung 15 berkas termasuk catatan host v2-f-host.log yang hanya memuat observasi. |

Artefak lokal A, B dan F memakai direktori sementara terpisah. Gunakan `S01.app` dan executable `Contents/MacOS/S01` di dalamnya. Direktori sementara dapat kedaluwarsa.

[Log B](../../../experiments/s01/evidence/offline.log) menunjukkan satu handle 4294967297, fokus aktif, retry sukses dan release=1. Catatan V1 mencakup peluncuran terpisah A serta penolakan jaringan dan akses checkout untuk B. Batas sandbox dan exit shell berasal dari catatan peluncuran. Pemeriksaan ini membaca arsip dan bundle tanpa menjalankan GUI atau membangun ulang. S16 mengulang V1 terintegrasi di G00b. Nilai minos hanya metadata target.

## T2

**Lulus pada probe F untuk G00a.** Sesi independen S01-T2-test02 menguji bagian AC-20 dan AC-22 sesuai [verifikasi S01](../../../docs/specs/0001-technical-feasibility/verify.md#g00a). Target main `0e323fa32131e2708f754038138183aaf3fb96bd` terhadap `origin/main..HEAD`. Indeks kosong. Perubahan lokal mencakup centang S01 dan laporan pengembangan, review serta pengujian. `git diff --exit-code HEAD -- experiments/s01` keluar 0.

### Eksekusi tanpa layar

Host macOS 27.3.1 arm64, Blood 0.0.23 dengan lock yang sama dengan T1. Perintah dari akar repo. Tidak ada peluncuran GUI atau input ke proses lama.

| Perintah | Exit | Harapan dan hasil |
|---|---:|---|
| `sh experiments/s01/headless.sh` | 0 | `blood check` dan `BLOOD_NO_VERDICT_CACHE=1 blood test --frozen` lulus. 10 dipilih, 10 dijalankan, 10 lulus. Nol cache, gagal, lewati dan penolakan. Sembilan replay historis lulus, 48 mutasi ditolak, guard historis dan tiga kontrol scope sesuai ekspektasi. Build frozen menghasilkan Mach-O arm64 di direktori sementara. |
| `sh experiments/s01/rc1.sh trace <mode> <log>` | 0 × 6 | Tiga normal V3 dan tiga RC1 ketat sesuai pilihan manual. |
| `sh experiments/s01/rc1.sh collect-trace <mode> <log>` | 0 × 6 | Semua kegagalan V3 dari depan menghasilkan `COLLECTED_NEEDS_NATIVE_REVIEW`. Pemeriksaan ketat atas keenam log yang sama keluar 1 sesuai harapan. |
| `python3 -` dengan pemeriksaan urutan setiap sampel secara terpisah | 0 | 12 PID berbeda, satu SHA F sesuai README. Sesudah permintaan pertama, ticks hanya turun atau tetap termasuk sesudah nol. Selama modal, tidak ada fokus ke select atau settings. Actions dan settings tetap nol. |

### Rekonsiliasi bukti F

Gunakan [arsip](../../../experiments/s01/evidence/) dengan pola `v3-f-<pemicu>[-<mode>].log` dan `rc1-f-<kasus>.log`. Normal tanpa akhiran, hold memakai retry. Angka menunjukkan jumlah permintaan sampai keputusan pada tiap profil terpisah.

| Pemicu V3 | normal | retry | skip |
|---|---:|---:|---:|
| red | 1 | 2 | 3 |
| cmdw | 2 | 3 | 3 |
| cmdq | 2 | 3 | 3 |

Tiga simpan normal menghasilkan satu `write=true` per proses. Sembilan kegagalan masing-masing membuka satu modal dengan fokus aktif pertama di Coba Lagi. Navigasi mencapai pilihan kedua dan kembali. Lima retry gagal lagi, tetap di Coba Lagi lalu berhasil. Empat skip menutup tanpa tulis ulang. Setiap proses mempertahankan satu jendela dan handle 4294967297 sampai keputusan. Masing-masing mencatat tepat satu `decision_complete`, satu `runner_closed remaining=0 handle=0` kemudian `exit=0`.

RC1 retry, skip dan hold menerima 3, 4 dan 4 permintaan. Dua permintaan awal masuk pada tick 12 dan 11. Pengulangan keempat pada skip dan hold mempertahankan pilihan kedua. [Catatan native F](../../../experiments/s01/README.md#bukti-native-f) mencatat byte 01 pada profil normal dan retry serta target absen pada skip. Saya mencocokkan hasil launcher, fokus AX, tombol dan urutan permintaan dengan arsip. Berkas profil asli tidak diukur ulang. Computer membaca fokus Coba Lagi sebelum Tab. Operator melaporkan klik Dock ketika modal terbuka. Log tidak mengidentifikasi sumber aktivasi. Minimize didukung urutan tindakan dan sampel fokus, tanpa flag AXMinimized pasif. Tombol merah yang tertutup kontrol berbagi diulang melalui ⌘W sesuai batas G00a.

### Batas validator dan regresi

Dua mutasi salinan melalui stdin mereproduksi [temuan minor](review-report.md). Mengganti `ticks: 2,` menjadi `ticks: 0,` pada `v3-f-red.log` dan `control=skip` menjadi `control=settings` pada baris 25 `rc1-f-skip.log` masing-masing lolos `trace normal -` dan `trace skip -` dengan exit 0 meski semestinya ditolak. Pada perluasan uji di memori, validator menerima kenaikan dari nol pada 12/12 salinan dan fokus latar pada 8/9 salinan modal. Satu salinan retry RC1 ditolak dengan exit 1 karena kehilangan satu-satunya sampel skip. Pemeriksaan mandiri pada seluruh arsip asli memastikan kedua penyimpangan absen. Tambahkan kedua kontrol negatif sebelum memakai replay untuk bukti baru.

S16 T5 tetap wajib mengulang V1 sampai V6 pada produk R dan U, termasuk ketiga pemicu asli, RC1, bukti host untuk minimize, input tersembunyi, Dock, sleep dan wake alami, dua layar, menu, VoiceOver, tema dan Reduce Motion. AC-20 dan AC-22 produk tetap terbuka sampai validasi terintegrasi.

## Bukti rute Codex

Leader memeriksa metadata model dan reasoningEffort dari read_thread melalui ID sesi anak pada subAgentActivity. Mode session, penempatan delegated helper.

| Worker | ID host | Rute permintaan dan runtime | Hasil |
|---|---|---|---|
| /root/test01 | 01a2d0f7-f34f-7b13-b759-4b7882669a2d | gpt-6.2-sol · medium | cocok |
| /root/test02 | 01a2d0f9-2cbb-7382-9141-9bccfc3f64a7 | gpt-6.2-sol · medium | cocok |

Leader mencocokkan hasil dengan [DEV07](development-report.md#dev07--pemeriksaan-g00a). Eksekusi uji dilakukan setelah kedua review menggunakan suite yang sudah terpasang di eksperimen. Tidak ada kode tes baru pada tahap ini. Centang Test it hanya untuk bagian G00a di S01.
