# Graph Report - workspace  (2027-01-01)

## Corpus Check
- 8 files · ~69,706 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 369 nodes · 1223 edges · 11 communities (9 shown, 2 thin omitted)
- Extraction: 98% EXTRACTED · 2% INFERRED · 0% AMBIGUOUS · INFERRED: 22 edges (avg confidence: 0.89)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- Jendela native dan pemulihan simpan S01
- Fondasi teknis dan urutan scope
- Sesi aplikasi dan komposisi
- Validasi rilis dan beranda
- Sesi verifikasi host S01
- Aturan proyek dan Blood UI
- Siklus jendela dan navigasi
- Estimasi dan jalur kritis
- Pengujian tanpa layar
- Build S01
- Bukti executable arm64

## God Nodes (most connected - your core abstractions)
1. `S01 · Bukti kelayakan native` - 65 edges
2. `PRD v1.1 Blood Workspace Shell` - 54 edges
3. `Progres Blood Workspace Shell` - 52 edges
4. `Timeline development Blood Workspace Shell` - 44 edges
5. `Keterlacakan persyaratan Blood Workspace Shell` - 44 edges
6. `Rencana tujuh gelombang Blood Workspace Shell v1` - 43 edges
7. `Urutan development Blood Workspace Shell` - 42 edges
8. `0004. Kontrak domain dan kepemilikan state` - 33 edges
9. `0012. Sesi generik dan bukti AC-11` - 29 edges
10. `RC1 · Pemulihan modal gagal simpan dari kondisi minimize` - 26 edges

## Surprising Connections (you probably didn't know these)
- `Snapshot kosong R` --semantically_similar_to--> `AppSnapshot`  [INFERRED] [semantically similar]
  docs/specs/0007-empty-home.md → plan/workpaces.md
- `Home → AddApps → Home` --semantically_similar_to--> `Destination`  [INFERRED] [semantically similar]
  docs/specs/0007-empty-home.md → plan/workpaces.md
- `Commit lokal dengan Graphify dan trailer tugas` --semantically_similar_to--> `Peta dokumentasi Graphify`  [INFERRED] [semantically similar]
  plan/workflow-prompts.md → README.md
- `Validasi hasil tepat sebelum commit` --semantically_similar_to--> `RC2 · Masa berlaku intent dan aksi`  [INFERRED] [semantically similar]
  docs/specs/0014-failure-recovery.md → docs/specs/0004-shell-domain-contracts/index.md
- `Gelombang 5 · Daftar dan sesi uji · 108 jam · G08b` --references--> `0011. Snapshot AppSource dan MiniDock dinamis`  [EXTRACTED]
  plan/development-waves.md → docs/specs/0011-app-source-snapshots/index.md

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Tiga pemicu keluar dengan profil dan PID terpisah pada E** — experiments_s01_readme_v3_e_red, experiments_s01_readme_v3_e_cmdw, experiments_s01_readme_v3_pada_target_tersedia [EXTRACTED 1.00]
- **Pemeriksaan T2 tanpa layar pada DEV05** — experiments_s01_readme_reducer_memfs, experiments_s01_readme_runner_headless, experiments_s01_readme_replay_d_e, experiments_s01_readme_kontrol_negatif, experiments_s01_readme_urutan_perintah_pada_pin_f [EXTRACTED 1.00]
- **Matriks sembilan proses V3 pada satu executable F** — experiments_s01_readme_v3_f_red, experiments_s01_readme_v3_f_cmdw, experiments_s01_readme_matriks_v3_pada_f [EXTRACTED 1.00]
- **Sesi gelombang dari pemulihan hingga verifikasi SHA remote** — plan_workflow_prompts_protokol_parent, plan_workflow_prompts_blood_workspace_waves_json, plan_workflow_prompts_aturan_sesi_gelombang, plan_workflow_prompts_worker_teknis, plan_workflow_prompts_commit_setiap_hasil_nyata, plan_workflow_prompts_serahkan_bukti [EXTRACTED 1.00]
- **RC1 dari reproduksi BUG-001 sampai pengujian dua keputusan melalui keyboard** — plan_development_waves_s01_bugs_bug_001_reproduksi, plan_development_waves_s01_bugs_bug_001_pemulihan_fokus, plan_development_waves_s01_bugs_bug_001_uji_ulang, experiments_s01_readme_rc1_d_retry, experiments_s01_readme_rc1_d_skip [EXTRACTED 1.00]
- **Percobaan C dari permintaan keluar hingga penutupan Runner** — experiments_s01_readme_s01_t2, experiments_s01_readme_t2_retry, experiments_s01_readme_t2_skip, experiments_s01_readme_runner_closed [EXTRACTED 1.00]
- **Kontrak identitas sesi** — plan_workpaces_appid, plan_workpaces_sessionid, plan_workpaces_viewid [EXTRACTED 1.00]
- **Enam keputusan review yang disetujui untuk perencanaan** — plan_development_progress_rc1, plan_development_progress_rc2, plan_development_progress_rc3, plan_development_progress_rc4, plan_development_progress_rc5, plan_development_progress_rc6 [EXTRACTED 1.00]
- **Tambahan 18 jam aktif pada S09, S13 dan S16** — docs_scope_preferences_s09_preferensi_lokal_dan_perlindungan_berkas, docs_scope_integration_s13_komposisi_tampilan_kontekstual, docs_scope_quality_s16_stabilitas_sesi_dan_aksesibilitas, plan_development_timeline_dampak_review [EXTRACTED 1.00]
- **Profil kinerja rilis** — docs_specs_0017_release_validation_verify_startup_r, docs_specs_0017_release_validation_verify_cpu_idle_r, docs_specs_0017_release_validation_verify_memori_idle_r [EXTRACTED 1.00]
- **Batas atas waktu respons max(tVisible, tAccepted) − t0** — docs_specs_0017_release_validation_verify_t0, docs_specs_0017_release_validation_verify_tvisible, docs_specs_0017_release_validation_verify_taccepted [EXTRACTED 1.00]
- **Identitas fokus kontrol sesi dan ikon** — docs_specs_0004_shell_domain_contracts_index_sessionid, docs_specs_0004_shell_domain_contracts_index_focuskey, docs_specs_0004_shell_domain_contracts_index_appid, docs_specs_0004_shell_domain_contracts_index_generation [EXTRACTED 1.00]

## Communities (11 total, 2 thin omitted)

### Community 0 - "Jendela native dan pemulihan simpan S01"
Cohesion: 0.09
Nodes (84): Aktivasi ulang aplikasi melalui minimize dan ⌘H, Batas bukti V3 antara D, E dan F, Blood 0.0.23 pada macOS 27.3.1, Buka ulang mempertahankan PID, handle, fokus Pengaturan dan nilai, DEV06 · Bukti native S01 pada executable F, Batas observasi fokus dan minimize native, Dua klik Dock pada dialog tertunda dilaporkan operator, S01 · Bukti kelayakan native (+76 more)

### Community 1 - "Fondasi teknis dan urutan scope"
Cohesion: 0.08
Nodes (79): Fondasi teknis dan kontrak, S02 Fondasi proyek dan bundle, S03 Standar kode dan pemeriksaan lokal, S04 Kontrak domain dan kepemilikan state, Scope: Blood Workspace Shell, Shell luring macOS Apple Silicon, Status in-progress dan bukti penyelesaian scope, Tracer Bullet (+71 more)

### Community 2 - "Sesi aplikasi dan komposisi"
Cohesion: 0.07
Nodes (57): S11 Snapshot AppSource dan MiniDock dinamis, S12 Sesi generik dan bukti AC-11, S13 Komposisi tampilan kontekstual, AppId, 0004. Kontrak domain dan kepemilikan state, Entry, FocusKey, generation (+49 more)

### Community 3 - "Validasi rilis dan beranda"
Cohesion: 0.08
Nodes (44): S16 Stabilitas sesi dan aksesibilitas, S17 Validasi rilis mandiri, S07 Beranda kosong dan Tambah Aplikasi, 0007. Beranda kosong dan Tambah Aplikasi, Dua komponen Beranda berdasarkan profil, Home → AddApps → Home, Proyeksi dari sumber lokal dan Navigator, Snapshot kosong R (+36 more)

### Community 4 - "Sesi verifikasi host S01"
Cohesion: 0.14
Nodes (29): Catatan bukti per tindakan dan versi, S01 · Satu sesi validasi native, Dua jalur peluncuran untuk observasi dan RC1 ketat, Pemeriksaan awal satu probe S01, Serah terima bukti per PID dan konfigurasi, Titik henti T2 sebelum T3, T2 V2 · Jendela dan konteks, T2 V3 · Penyimpanan dan kedua keputusan keluar (+21 more)

### Community 5 - "Aturan proyek dan Blood UI"
Cohesion: 0.13
Nodes (26): Blood UI untuk seluruh tampilan native, Bloodlang, Aturan Blood Workspace Shell, File graph portabel dalam commit yang sama, Pembaruan Graphify sebelum commit, Komponen khusus dari primitif Blood UI, S01 Kelayakan teknis Blood Native UI, Verifikasi 0001 (+18 more)

### Community 6 - "Siklus jendela dan navigasi"
Cohesion: 0.11
Nodes (25): S05 Siklus jendela tunggal, S06 Token visual dan kontrol dasar, S08 Navigasi, menu dan fokus, ClosePolicy.Ask, V3 Penundaan keluar, AwaitChoice, 0005. Siklus jendela tunggal, Izin input jendela (+17 more)

### Community 7 - "Estimasi dan jalur kritis"
Cohesion: 0.31
Nodes (11): Jalur kritis teknis, Cadangan lingkungan dan bukti, Conservative · 794 jam aktif, batas hari 139, Dampak enam keputusan review pada estimasi Realistic, G00 · Keputusan kelayakan, Jalur kritis S01 hingga S17 · 456 jam pada Realistic, Satu pengembang, 30 jam per minggu, Optimistic · 453 jam aktif, batas hari 78 (+3 more)

### Community 8 - "Pengujian tanpa layar"
Cohesion: 0.24
Nodes (7): BLOOD_NO_VERDICT_CACHE, headless.sh script, check_trace(), S01_PROFILE, rc1.sh script, challenge(), trace_tests.sh script

## Knowledge Gaps
- **24 isolated node(s):** `ViewId`, `Regresi siklus sesi`, `Shell`, `Shell mandiri`, `Shell luring macOS Apple Silicon` (+19 more)
  These have ≤1 connection - possible missing edges or undocumented components.
- **2 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `S01 · Bukti kelayakan native` connect `Jendela native dan pemulihan simpan S01` to `Fondasi teknis dan urutan scope`, `Sesi verifikasi host S01`, `Aturan proyek dan Blood UI`?**
  _High betweenness centrality (0.283) - this node is a cross-community bridge._
- **Why does `PRD v1.1 Blood Workspace Shell` connect `Fondasi teknis dan urutan scope` to `Sesi aplikasi dan komposisi`, `Validasi rilis dan beranda`, `Aturan proyek dan Blood UI`, `Siklus jendela dan navigasi`?**
  _High betweenness centrality (0.145) - this node is a cross-community bridge._
- **Why does `Progres Blood Workspace Shell` connect `Fondasi teknis dan urutan scope` to `Jendela native dan pemulihan simpan S01`, `Sesi aplikasi dan komposisi`, `Validasi rilis dan beranda`, `Sesi verifikasi host S01`, `Aturan proyek dan Blood UI`, `Siklus jendela dan navigasi`?**
  _High betweenness centrality (0.141) - this node is a cross-community bridge._
- **What connects `ViewId`, `Regresi siklus sesi`, `Shell` to the rest of the system?**
  _24 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Jendela native dan pemulihan simpan S01` be split into smaller, more focused modules?**
  _Cohesion score 0.08548479632816983 - nodes in this community are weakly interconnected._
- **Should `Fondasi teknis dan urutan scope` be split into smaller, more focused modules?**
  _Cohesion score 0.0798442064264849 - nodes in this community are weakly interconnected._
- **Should `Sesi aplikasi dan komposisi` be split into smaller, more focused modules?**
  _Cohesion score 0.07456140350877193 - nodes in this community are weakly interconnected._