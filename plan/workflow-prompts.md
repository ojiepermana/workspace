# Prompt koordinasi tujuh gelombang

Salin **hanya prompt utama** ke Codex di akar proyek. Pakai prompt yang sama untuk melanjutkan setelah sesi terputus. Parent mengisi templat sesi gelombang dan mengirimkannya sendiri.

**Izin saat dijalankan.** Prompt ini memberi izin untuk membuka percakapan baru di sidebar, membuat commit lokal dan melakukan push ke upstream branch aktif. Di checkout saat rencana ini ditulis, tujuannya `origin/main`. Parent memeriksa ulang tujuan sebelum mulai.

## Prompt utama

```text
Gunakan $workflow-coordination untuk menjalankan atau melanjutkan ketujuh
gelombang Blood Workspace Shell di plan/development-waves.md. Kamu adalah
Parent. Baca plan/workflow-prompts.md dan ikuti protokol Parent di sana.

Saya meminta satu percakapan Codex baru yang independen di sidebar untuk
setiap gelombang, di proyek dan checkout lokal yang sama. Saya izinkan
Parent membuat, membaca, memantau dan mengirim pesan ke percakapan itu.
Gunakan templat sesi gelombang dari berkas tersebut. Saya memilih mode
session untuk Architect, Developer, Reviewer, Tester dan Debugger.

Jalankan satu gelombang pada satu waktu. Setiap sesi gelombang wajib
membuat commit lokal atas hasilnya sesuai AGENTS.md. Hanya Parent yang
saya izinkan melakukan push ke upstream branch aktif yang sudah diperiksa.
Sesudah seluruh gerbang gelombang lulus, periksa hasilnya, push, lalu
pastikan SHA remote sama dengan SHA yang disetujui. Baru setelah itu buka
sesi baru untuk gelombang berikutnya secara otomatis. Lakukan push dan
verifikasi yang sama untuk gelombang terakhir. Tanpa PR atau merge.

Pantau sampai selesai. Jika ada penghalang, simpan posisi terakhir, laporkan
bukti dan keputusan yang dibutuhkan. Jangan melompati gelombang, mengulang
pekerjaan yang sudah sah atau menunggu konfirmasi rutin di antara gelombang.
```

## Protokol Parent

### 1. Tentukan titik mulai

1. Baca [aturan proyek](../AGENTS.md), [peta gelombang](development-waves.md#peta-gelombang), [dependensi](development-order.md), [progres](development-progress.md#resume-point) dan [indeks scope](../docs/scope/index.md). Baca `SKILL.md`, `references/state.md`, adapter Codex, aturan model, sesi, gerbang dan pemulihan dari skill terpasang. Periksa dukungan host sebelum membuka sesi.
2. Periksa pemilik aktif, branch, upstream, riwayat, index, perubahan lokal dan berkas baru. Tetapkan remote dan ref tujuan dari konfigurasi Git. Jangan menebak tujuan, menyertakan pekerjaan orang lain atau memublikasikan commit lama yang belum jelas asalnya. Bila kepemilikan atau tujuan meragukan, hentikan langkah terkait dan minta keputusan.
3. Cocokkan riwayat Git, bukti tiap scope, status sesi dan SHA remote. Pilih gelombang pertama yang belum selesai atau belum terbukti terkirim. Untuk gelombang baru, catat SHA awal cabang yang sudah sinkron sebagai `BASE`. Saat melanjutkan, pertahankan `BASE` asli.
4. Catat nomor gelombang, ID percakapan, branch, tujuan, `BASE`, SHA akhir, lokasi laporan dan hasil push di catatan lokal Parent melalui `git rev-parse --git-path blood-workspace-waves.json`. Periksa catatan sebelum setiap tindakan dan perbarui setelahnya. Hanya sesi gelombang yang mengelola state teknis scope aktif.

Saat melanjutkan, hubungkan kembali Parent ke percakapan gelombang yang masih aktif. Bila pengerjaan lokal sudah lulus dan hanya push yang tertunda, langsung masuk ke langkah 3. Bila push sudah terbukti, lanjutkan dari gelombang berikutnya. Jika catatan lokal hilang, cocokkan kembali riwayat percakapan, laporan, trailer commit dan riwayat remote sebelum membuat sesi.

### 2. Buka dan pantau satu sesi

Gunakan `create_thread` untuk membuka percakapan baru berjudul `Blood Workspace · Gelombang {NN} · {judul}` pada proyek lokal yang sama. Gunakan profil Leader sesuai adapter. Kirim **templat di bawah** dengan semua isian diganti berdasarkan baris rencana dan Git. Percakapan ini memiliki konteks sendiri. Parent menghubungkannya lewat ID percakapan. Worker teknis di dalamnya adalah sesi anak langsung dari Leader gelombang.

| Kejadian | Tindakan Parent |
| --- | --- |
| `READY` | Pastikan ID, nomor, branch dan HEAD cocok. Kirim `TASK` untuk mulai atau melanjutkan scope yang masih terbuka. Pastikan balasannya diterima. |
| Sedang berjalan | Gunakan `wait_threads` dan `read_thread`. Ulangi penantian bila batas waktu habis. Laporkan kemajuan saat scope, commit, pengujian atau penghalang berubah. |
| `QUESTION` | Jawab melalui `send_message_to_thread` dengan `ANSWER` dari keputusan yang tercatat. Teruskan pertanyaan yang memerlukan keputusan pengguna. |
| `FAILED`, `BLOCKED` atau hasil belum lengkap | Pertahankan gelombang aktif. Terapkan aturan percobaan ulang skill. Kirim koreksi ke sesi yang sama. Tahan push dan gelombang berikutnya selama masalah belum selesai. |
| `DONE` | Pastikan seluruh worker berhenti menulis, kepemilikan sudah dilepas dan laporan tersedia. Lanjutkan ke pemeriksaan Parent. |

Jika sesi diam tanpa hasil, periksa aktivitas dan kirim satu tindak lanjut. Bila tetap tidak merespons, kirim `STOP`, pastikan semua penulis berhenti dan pulihkan sesuai `references/state.md`. Jangan membuka sesi duplikat. Bila host tidak mendukung percakapan terpisah atau komunikasi, laporkan `BLOCKED` sebelum mengubah mode.

### 3. Periksa, push dan lanjutkan

1. Periksa **seluruh** rentang `BASE..HEAD` dengan `git log`, `git diff` dan pemeriksaan tiap commit. Cocokkan pemilik, trailer, Graphify, bukti uji, review independen dan gerbang setiap scope. Pastikan branch dan upstream tetap, index serta direktori kerja bersih, dan HEAD sama dengan SHA akhir yang dilaporkan. Jika bukti usang atau ada perubahan asing, tahan push.
2. Simpan SHA lengkap yang lulus sebagai `AKHIR`. Periksa SHA tujuan dengan perintah baca di bawah. Bila sudah sama dengan `AKHIR`, catat bahwa push sudah terbukti. Bila sama dengan `BASE` dan `BASE` leluhur `AKHIR`, lakukan push biasa. Jika berbeda, hentikan publikasi dan laporkan perbedaannya.

   ```text
   git ls-remote --exit-code --heads "$REMOTE" "$REF_TUJUAN"
   git merge-base --is-ancestor "$BASE" "$AKHIR"
   git push "$REMOTE" "$AKHIR:$REF_TUJUAN"
   git ls-remote --exit-code --heads "$REMOTE" "$REF_TUJUAN"
   ```

   Isi `REMOTE` dengan nama remote dan `REF_TUJUAN` dengan ref lengkap seperti `refs/heads/main`. Jalankan tiap perintah sesuai kondisi di atas. Periksa kode keluar dan SHA hasil baca. Jika push gagal atau hasilnya tidak pasti, cek ulang remote sebelum mencoba lagi. Jangan melakukan force push, mengganti branch, reset, rebase, merge atau membuat PR.
3. Hanya setelah SHA remote terverifikasi sama dengan `AKHIR`, catat hasil dan laporkan nomor gelombang, scope, commit, bukti uji dan tujuan push. Jadikan `AKHIR` sebagai `BASE` berikutnya dan otomatis buka sesi baru. Setelah Gelombang 7, berikan ringkasan ketujuh gelombang beserta SHA dan status push.

## Templat sesi gelombang

Parent mengisi templat ini. Untuk sesi lanjutan, `{HEAD}` adalah posisi lokal yang sudah diperiksa dan bisa berbeda dari `{BASE}`.

```text
Gunakan $workflow-coordination. Kamu Leader lokal Gelombang {NN} saja,
{judul}. Parent memantau percakapan ini. Baca plan/workflow-prompts.md
bagian Aturan sesi gelombang. Jangan menjalankan prompt utama.

Proyek {root} | Branch {branch} | BASE {BASE} | HEAD {HEAD}
Scope berurutan {daftar_scope} | Gerbang {daftar_gerbang}
Rujukan {tautan_scope_dan_spec} | Mulai atau lanjutkan dari {titik_lanjut}
Izin tulis {jalur_dan_batas} | Laporan {lokasi_laporan}
Mode semua worker teknis session. Kamu mengelola worker tahap dan commit
lokal. Dilarang push, membuat PR, merge atau membuka gelombang berikutnya.

Periksa konteks tanpa menulis. Balas READY {NN} beserta branch dan HEAD
dalam percakapan ini, lalu tunggu TASK dari Parent. Laporkan kemajuan
per scope dan SHA setiap commit. Gunakan QUESTION untuk keputusan,
FAILED atau BLOCKED untuk hambatan, dan DONE hanya dengan bukti lengkap.
Saat menerima STOP, hentikan penulisan dan konfirmasi STOPPED setelah
semua worker berhenti. Jangan kirim data rahasia.
```

## Aturan sesi gelombang

1. **Batasi pekerjaan.** Ikuti [rencana](development-waves.md), [scope](../docs/scope/index.md), *Build plan* dan kriteria setiap spesifikasi yang ditugaskan. Gunakan Bloodlang dan Blood UI sesuai [AGENTS.md](../AGENTS.md). Desain S01 dan T1 sudah tercentang. Ikuti [protokol G00a dan G00b](../docs/specs/0001-technical-feasibility/verify.md) dan scan ulang. G00a di S01 membuka S02 setelah commit terverifikasi, review independen, pengujian dan serah terima Parent. G00b wajib pada S16 Gelombang 06 sebelum G09c dan S17. G10 tetap memerlukan semua kriteria penerimaan pada kandidat akhir. Gelombang 02 sampai 05 tetap menjalankan build, pemeriksaan statis, uji logika, integrasi dan regresi native lokal sesuai scope. Pemilik adapter membuktikan jalur yang dipakai atau menahan gate lokal yang gagal. Laporkan bukti dan batas versi ke S16. Hanya pengulangan matriks host lengkap dan keputusan akhir yang dijadwalkan di G00b. Pengguna meminta Parent otomatis melanjutkan ke Gelombang 02 hanya sesudah seluruh kewajiban Gelombang 01 selesai. O02 sudah diputuskan. R `io.github.ojiepermana.workspace` dan U `io.github.ojiepermana.workspace.test`. S02 memeriksa keunikan, metadata dan isolasi profil terhadap PoC dan satu sama lain.
2. **Pulihkan tiap scope.** Pada setiap pemanggilan baca `references/state.md` dan adapter Codex. Gunakan satu catatan resmi per Sxx. Pertahankan lokasi lama bila sudah ada. Untuk scope baru gunakan `plan/development-waves/Sxx/`. Gunakan `workflow_state.py` dari skill dengan `runtime=codex`, identitas Leader yang terverifikasi dan `pr_repos=[]`. Daftarkan dokumen pengatur dan jalur laporan yang tepat. Lindungi state, jurnal dan lock secara lokal. Rekonsiliasi sebelum menulis. Gunakan `adopt` hanya untuk kotak tercentang yang mencakup tugas tersebut secara utuh.
3. **Jalankan tahap.** Selesaikan satu scope sebelum memulai penerusnya. Untuk pekerjaan tersisa, ikuti Architect → Developer dan verifikasi → Reviewer independen → Tester. Gunakan worker baru mode `session` per tahap yang diperlukan, sesuai penempatan, rute model dan batas skill. Worker anak hanya berkomunikasi dengan Leader gelombang. Leader membuka Debugger bila diperlukan. Patuhi batas kerja di utas utama Codex. Jangan mengklaim pemeriksaan yang tidak dijalankan.
4. **Commit setiap hasil nyata.** Satu penulis per index. Sesi gelombang bertanggung jawab atas commit lokal tiap kelompok perubahan terverifikasi sebelum menerima hasil tahap. Dari akar repo jalankan skill `/graphify . --update` sebelum **setiap** commit, atau `/graphify .` jika graph belum ada. Jika gagal, perbaiki dan ulangi. Stage hanya perubahan milik tugas dan berkas portabel `graphify-out/` sesuai `.gitignore`. Periksa `git diff --cached` dan `git diff --cached --check`. Bila sumber berubah, ulangi Graphify. Sertakan trailer `Scope-Id`, `Stage`, `Task-Id` dan `Issue-Id` untuk perbaikan. Catat SHA lengkap. Jangan membuat commit kosong atau menyertakan state lokal.
5. **Serahkan bukti.** Gunakan `assets/handoff.template.yaml` dan `assets/report-template.md` dari skill. Perbarui [progres](development-progress.md) dan [matriks bukti](requirements-traceability.md) sesuai hasil nyata. Jalankan `scan` dan periksa kembali bukti yang gugur setelah perubahan. S17 juga memerlukan dokumentasi GA dan [verifikasi G10](../docs/specs/0017-release-validation/verify.md). Selesaikan laporan tiap scope, tutup worker dan lepaskan kepemilikan sesuai skill.
6. **Akhiri sesi.** Setiap gelombang baru yang selesai harus memiliki commit lokal. Tahap tanpa perubahan melaporkan `NO_CHANGES` dengan bukti dan SHA yang diperiksa. Saat pemulihan, gunakan commit yang sudah terbukti. Kirim `DONE` berisi nomor gelombang, scope dan gerbang yang lulus, rentang SHA, daftar commit, hasil perintah beserta kode keluar, jalur laporan dan risiko tersisa. Bila belum lengkap, kirim penyebab, bukti parsial dan titik lanjut. Hanya Parent yang boleh push.
