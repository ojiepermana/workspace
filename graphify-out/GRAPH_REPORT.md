# Graph Report - workspace  (2027-01-01)

## Corpus Check
- 11 files · ~67,504 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 347 nodes · 1127 edges · 17 communities (15 shown, 2 thin omitted)
- Extraction: 98% EXTRACTED · 2% INFERRED · 0% AMBIGUOUS · INFERRED: 22 edges (avg confidence: 0.89)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- Kontrak dan sesi aplikasi
- Kelayakan teknis dan gerbang S01
- Aturan Blood UI dan koordinasi proyek
- Scope dan urutan pengembangan
- Siklus jendela dan aktivasi native
- Fokus awal dan keputusan RC1
- Pengujian tanpa layar dan validasi log
- Simpan normal dan keluar
- Fondasi proyek dan standar kode
- Sesi validasi native S01
- Estimasi dan jalur kritis
- Perintah uji headless
- Penundaan keluar dan pemulihan
- Penyimpanan preferensi
- Navigasi dan riwayat
- Build eksperimen S01
- Identitas binary arm64

## God Nodes (most connected - your core abstractions)
1. `PRD v1.1 Blood Workspace Shell` - 54 edges
2. `S01 · Bukti kelayakan native` - 51 edges
3. `Progres Blood Workspace Shell` - 51 edges
4. `Timeline development Blood Workspace Shell` - 44 edges
5. `Keterlacakan persyaratan Blood Workspace Shell` - 44 edges
6. `Rencana tujuh gelombang Blood Workspace Shell v1` - 43 edges
7. `Urutan development Blood Workspace Shell` - 42 edges
8. `0004. Kontrak domain dan kepemilikan state` - 33 edges
9. `0012. Sesi generik dan bukti AC-11` - 29 edges
10. `RC1 · Pemulihan modal gagal simpan dari kondisi minimize` - 25 edges

## Surprising Connections (you probably didn't know these)
- `Snapshot kosong R` --semantically_similar_to--> `AppSnapshot`  [INFERRED] [semantically similar]
  docs/specs/0007-empty-home.md → plan/workpaces.md
- `Home → AddApps → Home` --semantically_similar_to--> `Destination`  [INFERRED] [semantically similar]
  docs/specs/0007-empty-home.md → plan/workpaces.md
- `Commit lokal dengan Graphify dan trailer tugas` --semantically_similar_to--> `Peta dokumentasi Graphify`  [INFERRED] [semantically similar]
  plan/workflow-prompts.md → README.md
- `Integrasi internal` --references--> `PRD v1.1 Blood Workspace Shell`  [EXTRACTED]
  docs/scope/integration.md → plan/workpaces.md
- `Urutan development Blood Workspace Shell` --references--> `0004. Kontrak domain dan kepemilikan state`  [EXTRACTED]
  plan/development-order.md → docs/specs/0004-shell-domain-contracts/index.md

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Tiga pemicu keluar dengan profil dan PID terpisah pada E** — experiments_s01_readme_v3_e_red, experiments_s01_readme_v3_e_cmdw, experiments_s01_readme_v3_pada_target_tersedia [EXTRACTED 1.00]
- **Pemeriksaan T2 tanpa layar pada DEV05** — experiments_s01_readme_reducer_memfs, experiments_s01_readme_runner_headless, experiments_s01_readme_replay_d_e, experiments_s01_readme_kontrol_negatif, experiments_s01_readme_urutan_perintah_pada_pin_f [EXTRACTED 1.00]
- **Sesi gelombang dari pemulihan hingga verifikasi SHA remote** — plan_workflow_prompts_protokol_parent, plan_workflow_prompts_blood_workspace_waves_json, plan_workflow_prompts_aturan_sesi_gelombang, plan_workflow_prompts_worker_teknis, plan_workflow_prompts_commit_setiap_hasil_nyata, plan_workflow_prompts_serahkan_bukti [EXTRACTED 1.00]
- **RC1 dari reproduksi BUG-001 sampai pengujian dua keputusan melalui keyboard** — plan_development_waves_s01_bugs_bug_001_reproduksi, plan_development_waves_s01_bugs_bug_001_pemulihan_fokus, plan_development_waves_s01_bugs_bug_001_uji_ulang, experiments_s01_readme_rc1_d_retry, experiments_s01_readme_rc1_d_skip [EXTRACTED 1.00]
- **Percobaan C dari permintaan keluar hingga penutupan Runner** — experiments_s01_readme_s01_t2, experiments_s01_readme_t2_retry, experiments_s01_readme_t2_skip, experiments_s01_readme_runner_closed [EXTRACTED 1.00]
- **Kontrak identitas sesi** — plan_workpaces_appid, plan_workpaces_sessionid, plan_workpaces_viewid [EXTRACTED 1.00]
- **Enam keputusan review yang disetujui untuk perencanaan** — plan_development_progress_rc1, plan_development_progress_rc2, plan_development_progress_rc3, plan_development_progress_rc4, plan_development_progress_rc5, plan_development_progress_rc6 [EXTRACTED 1.00]
- **Tambahan 18 jam aktif pada S09, S13 dan S16** — docs_scope_preferences_s09_preferensi_lokal_dan_perlindungan_berkas, docs_scope_integration_s13_komposisi_tampilan_kontekstual, docs_scope_quality_s16_stabilitas_sesi_dan_aksesibilitas, plan_development_timeline_dampak_review [EXTRACTED 1.00]
- **Profil kinerja rilis** — docs_specs_0017_release_validation_verify_startup_r, docs_specs_0017_release_validation_verify_cpu_idle_r, docs_specs_0017_release_validation_verify_memori_idle_r [EXTRACTED 1.00]
- **Batas atas waktu respons max(tVisible, tAccepted) − t0** — docs_specs_0017_release_validation_verify_t0, docs_specs_0017_release_validation_verify_tvisible, docs_specs_0017_release_validation_verify_taccepted [EXTRACTED 1.00]
- **Identitas fokus kontrol sesi dan ikon** — docs_specs_0004_shell_domain_contracts_index_sessionid, docs_specs_0004_shell_domain_contracts_index_focuskey, docs_specs_0004_shell_domain_contracts_index_appid, docs_specs_0004_shell_domain_contracts_index_generation [EXTRACTED 1.00]

## Communities (17 total, 2 thin omitted)

### Community 0 - "Kontrak dan sesi aplikasi"
Cohesion: 0.06
Nodes (74): S11 Snapshot AppSource dan MiniDock dinamis, S12 Sesi generik dan bukti AC-11, S13 Komposisi tampilan kontekstual, AppId, 0004. Kontrak domain dan kepemilikan state, Entry, FocusKey, generation (+66 more)

### Community 1 - "Kelayakan teknis dan gerbang S01"
Cohesion: 0.11
Nodes (57): Scope: Blood Workspace Shell, Shell luring macOS Apple Silicon, Status in-progress dan bukti penyelesaian scope, Tracer Bullet, Workflow Beta dan GA, Integrasi internal, Preferensi dan pemulihan, S09 Preferensi lokal dan perlindungan berkas (+49 more)

### Community 2 - "Aturan Blood UI dan koordinasi proyek"
Cohesion: 0.08
Nodes (40): Blood UI untuk seluruh tampilan native, Bloodlang, Aturan Blood Workspace Shell, File graph portabel dalam commit yang sama, Pembaruan Graphify sebelum commit, Komponen khusus dari primitif Blood UI, S01 Kelayakan teknis Blood Native UI, ClosePolicy.Ask (+32 more)

### Community 3 - "Scope dan urutan pengembangan"
Cohesion: 0.10
Nodes (35): S17 Validasi rilis mandiri, S07 Beranda kosong dan Tambah Aplikasi, 0007. Beranda kosong dan Tambah Aplikasi, Dua komponen Beranda berdasarkan profil, Home → AddApps → Home, Proyeksi dari sumber lokal dan Navigator, Snapshot kosong R, AC-23 Stabilitas dua sesi (+27 more)

### Community 4 - "Siklus jendela dan aktivasi native"
Cohesion: 0.18
Nodes (23): Aktivasi ulang aplikasi melalui minimize dan ⌘H, Blood 0.0.23 pada macOS 27.3.1, Buka ulang mempertahankan PID, handle, fokus Pengaturan dan nilai, S01 · Bukti kelayakan native, Protokol operator RC1 · minimize, Cmd+Q, Dock dan keyboard, Runner ditutup sekali per proses setelah keputusan, S01 T2 · Percobaan C dan empat proses Runner, Dua percobaan hide · hidden true setelah open (+15 more)

### Community 5 - "Fokus awal dan keputusan RC1"
Cohesion: 0.29
Nodes (18): Batas observasi fokus dan minimize native, RC1 · Fokus awal dan permintaan keluar berulang, RC1 lulus pada probe S01 untuk dua keputusan keluar, Minimize native dan reopen mempertahankan pilihan kedua, Otomasi S01 dengan profil baru dan pemeriksaan ulang enam log ⌘Q, Probe D · Coba Lagi mempertahankan fokus dan menyimpan byte 01 lewat Spasi, D · Keluar Tanpa Menyimpan melalui keyboard setelah klik Dock, Dua peluncuran langsung melalui rc1.sh untuk retry dan skip (+10 more)

### Community 6 - "Pengujian tanpa layar dan validasi log"
Cohesion: 0.28
Nodes (16): collect-trace · Dua rekaman observasi menunggu validasi native, Kontrol negatif untuk 48 mutasi, guard lama dan tiga header collect, Reducer dan MemFs · Satu keputusan akhir dan pemulihan byte 01, Replay sembilan log · Enam kegagalan D dan tiga sukses E, Runner headless · Navigasi keyboard pada Scene asli, DEV05 · Pemeriksaan S01 T2 tanpa layar, Pin F · Sepuluh uji frozen lulus tanpa cache setelah blood check, DEV05 · Uji tanpa layar dan tindak lanjut sesi Mac (+8 more)

### Community 7 - "Simpan normal dan keluar"
Cohesion: 0.35
Nodes (15): Batas bukti V3 antara D, E dan F, rc1.sh normal dan check · Pengulangan penyimpanan, E · Dua ⌘W selama hitungan, satu tulis dan exit 0, E · Tombol merah, satu permintaan dan exit 0, V3 · E lulus tiga jalur simpan normal, DEV04 · Tiga jalur normal E dan lima uji logika serta headless F, S01 T2 · Estimasi tetap tujuh jam dan bersyarat, F · Refocus setelah draw mendaftarkan tombol Coba Lagi (+7 more)

### Community 8 - "Fondasi proyek dan standar kode"
Cohesion: 0.23
Nodes (14): Fondasi teknis dan kontrak, S02 Fondasi proyek dan bundle, S03 Standar kode dan pemeriksaan lokal, S04 Kontrak domain dan kepemilikan state, 0002. Fondasi proyek dan bundle, Dua titik masuk yang memilih penyedia saat build, Target R dan U, Alasan 0002. Fondasi proyek dan bundle (+6 more)

### Community 9 - "Sesi validasi native S01"
Cohesion: 0.32
Nodes (13): Catatan bukti per tindakan dan versi, S01 · Satu sesi validasi native, Dua jalur peluncuran untuk observasi dan RC1 ketat, Pemeriksaan awal satu probe S01, Serah terima bukti per PID dan konfigurasi, Titik henti T2 sebelum T3, T2 V2 · Jendela dan konteks, T2 V3 · Penyimpanan dan kedua keputusan keluar (+5 more)

### Community 10 - "Estimasi dan jalur kritis"
Cohesion: 0.31
Nodes (11): Jalur kritis teknis, Cadangan lingkungan dan bukti, Conservative · 794 jam aktif, batas hari 139, Dampak enam keputusan review pada estimasi Realistic, G00 · Keputusan kelayakan, Jalur kritis S01 hingga S17 · 456 jam pada Realistic, Satu pengembang, 30 jam per minggu, Optimistic · 453 jam aktif, batas hari 78 (+3 more)

### Community 11 - "Perintah uji headless"
Cohesion: 0.24
Nodes (7): BLOOD_NO_VERDICT_CACHE, headless.sh script, check_trace(), S01_PROFILE, rc1.sh script, challenge(), trace_tests.sh script

### Community 12 - "Penundaan keluar dan pemulihan"
Cohesion: 0.36
Nodes (8): S05 Siklus jendela tunggal, V3 Penundaan keluar, AwaitChoice, 0005. Siklus jendela tunggal, Pengendali per sumber event, RC1 · Fokus saat aplikasi menunggu keputusan, Satu pengendali proses dan satu identitas jendela, AC-20 Pemulihan gagal simpan

### Community 13 - "Penyimpanan preferensi"
Cohesion: 0.60
Nodes (5): Finalisasi penyimpanan preferensi, preferences.json, preferences.pending, RC3 · Backup terkonfirmasi dan retry lintas proses, SyncDir

### Community 14 - "Navigasi dan riwayat"
Cohesion: 0.50
Nodes (4): Satu Navigator dan satu perute input, Alasan 0008. Navigasi, menu dan fokus, Riwayat dengan batas kedalaman, Satu Navigator dan satu perute input

## Knowledge Gaps
- **24 isolated node(s):** `ViewId`, `Regresi siklus sesi`, `Shell`, `Shell mandiri`, `AC-26 Aksesibilitas` (+19 more)
  These have ≤1 connection - possible missing edges or undocumented components.
- **2 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `S01 · Bukti kelayakan native` connect `Siklus jendela dan aktivasi native` to `Kelayakan teknis dan gerbang S01`, `Aturan Blood UI dan koordinasi proyek`, `Fokus awal dan keputusan RC1`, `Pengujian tanpa layar dan validasi log`, `Simpan normal dan keluar`, `Fondasi proyek dan standar kode`, `Sesi validasi native S01`?**
  _High betweenness centrality (0.234) - this node is a cross-community bridge._
- **Why does `PRD v1.1 Blood Workspace Shell` connect `Kontrak dan sesi aplikasi` to `Kelayakan teknis dan gerbang S01`, `Aturan Blood UI dan koordinasi proyek`, `Scope dan urutan pengembangan`, `Fondasi proyek dan standar kode`, `Penundaan keluar dan pemulihan`, `Navigasi dan riwayat`?**
  _High betweenness centrality (0.156) - this node is a cross-community bridge._
- **Why does `Progres Blood Workspace Shell` connect `Kelayakan teknis dan gerbang S01` to `Kontrak dan sesi aplikasi`, `Aturan Blood UI dan koordinasi proyek`, `Scope dan urutan pengembangan`, `Siklus jendela dan aktivasi native`, `Fokus awal dan keputusan RC1`, `Pengujian tanpa layar dan validasi log`, `Simpan normal dan keluar`, `Fondasi proyek dan standar kode`, `Penundaan keluar dan pemulihan`?**
  _High betweenness centrality (0.139) - this node is a cross-community bridge._
- **What connects `ViewId`, `Regresi siklus sesi`, `Shell` to the rest of the system?**
  _24 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Kontrak dan sesi aplikasi` be split into smaller, more focused modules?**
  _Cohesion score 0.061828952239911146 - nodes in this community are weakly interconnected._
- **Should `Kelayakan teknis dan gerbang S01` be split into smaller, more focused modules?**
  _Cohesion score 0.10839598997493734 - nodes in this community are weakly interconnected._
- **Should `Aturan Blood UI dan koordinasi proyek` be split into smaller, more focused modules?**
  _Cohesion score 0.08333333333333333 - nodes in this community are weakly interconnected._