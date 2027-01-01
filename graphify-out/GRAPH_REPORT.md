# Graph Report - workspace  (2027-01-01)

## Corpus Check
- 9 files · ~62,071 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 315 nodes · 1035 edges · 10 communities (8 shown, 2 thin omitted)
- Extraction: 98% EXTRACTED · 2% INFERRED · 0% AMBIGUOUS · INFERRED: 22 edges (avg confidence: 0.89)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- Kontrak dan sesi aplikasi
- Kelayakan native dan RC1
- Pemulihan dan validasi akhir
- Fondasi dan dependensi
- Aturan proyek Blood UI
- Preferensi dan pemulihan
- Estimasi dan jadwal
- Pengujian simpan dan keluar
- Build eksperimen S01
- Identitas binary arm64

## God Nodes (most connected - your core abstractions)
1. `PRD v1.1 Blood Workspace Shell` - 54 edges
2. `Progres Blood Workspace Shell` - 50 edges
3. `S01 · Bukti kelayakan native` - 44 edges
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
- `Build rilis dan simulasi sesi pengujian` --references--> `0012. Sesi generik dan bukti AC-11`  [EXTRACTED]
  README.md → docs/specs/0012-generic-sessions/index.md
- `Tambahan enam jam pengujian S01` --references--> `S01 · Bukti kelayakan native`  [EXTRACTED]
  plan/development-timeline.md → experiments/s01/README.md

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **RC1 dari reproduksi BUG-001 sampai pengujian dua keputusan melalui keyboard** — plan_development_waves_s01_bugs_bug_001_reproduksi, plan_development_waves_s01_bugs_bug_001_pemulihan_fokus, plan_development_waves_s01_bugs_bug_001_uji_ulang, experiments_s01_readme_rc1_d_retry, experiments_s01_readme_rc1_d_skip [EXTRACTED 1.00]
- **Tiga pemicu keluar dengan profil dan PID terpisah pada E** — experiments_s01_readme_v3_e_red, experiments_s01_readme_v3_e_cmdw, experiments_s01_readme_v3_pada_target_tersedia [EXTRACTED 1.00]
- **Sesi gelombang dari pemulihan hingga verifikasi SHA remote** — plan_workflow_prompts_protokol_parent, plan_workflow_prompts_blood_workspace_waves_json, plan_workflow_prompts_aturan_sesi_gelombang, plan_workflow_prompts_worker_teknis, plan_workflow_prompts_commit_setiap_hasil_nyata, plan_workflow_prompts_serahkan_bukti [EXTRACTED 1.00]
- **Percobaan C dari permintaan keluar hingga penutupan Runner** — experiments_s01_readme_s01_t2, experiments_s01_readme_t2_retry, experiments_s01_readme_t2_skip, experiments_s01_readme_runner_closed [EXTRACTED 1.00]
- **Kontrak identitas sesi** — plan_workpaces_appid, plan_workpaces_sessionid, plan_workpaces_viewid [EXTRACTED 1.00]
- **Enam keputusan review yang disetujui untuk perencanaan** — plan_development_progress_rc1, plan_development_progress_rc2, plan_development_progress_rc3, plan_development_progress_rc4, plan_development_progress_rc5, plan_development_progress_rc6 [EXTRACTED 1.00]
- **Tambahan 18 jam aktif pada S09, S13 dan S16** — docs_scope_preferences_s09_preferensi_lokal_dan_perlindungan_berkas, docs_scope_integration_s13_komposisi_tampilan_kontekstual, docs_scope_quality_s16_stabilitas_sesi_dan_aksesibilitas, plan_development_timeline_dampak_review [EXTRACTED 1.00]
- **Profil kinerja rilis** — docs_specs_0017_release_validation_verify_startup_r, docs_specs_0017_release_validation_verify_cpu_idle_r, docs_specs_0017_release_validation_verify_memori_idle_r [EXTRACTED 1.00]
- **Batas atas waktu respons max(tVisible, tAccepted) − t0** — docs_specs_0017_release_validation_verify_t0, docs_specs_0017_release_validation_verify_tvisible, docs_specs_0017_release_validation_verify_taccepted [EXTRACTED 1.00]
- **Identitas fokus kontrol sesi dan ikon** — docs_specs_0004_shell_domain_contracts_index_sessionid, docs_specs_0004_shell_domain_contracts_index_focuskey, docs_specs_0004_shell_domain_contracts_index_appid, docs_specs_0004_shell_domain_contracts_index_generation [EXTRACTED 1.00]

## Communities (10 total, 2 thin omitted)

### Community 0 - "Kontrak dan sesi aplikasi"
Cohesion: 0.08
Nodes (62): Integrasi internal, S11 Snapshot AppSource dan MiniDock dinamis, S12 Sesi generik dan bukti AC-11, S13 Komposisi tampilan kontekstual, AppId, 0004. Kontrak domain dan kepemilikan state, Entry, FocusKey (+54 more)

### Community 1 - "Kelayakan native dan RC1"
Cohesion: 0.11
Nodes (62): Aktivasi ulang aplikasi melalui minimize dan ⌘H, Batas bukti V3 antara D, E dan F, Blood 0.0.23 pada macOS 27.3.1, Buka ulang mempertahankan PID, handle, fokus Pengaturan dan nilai, Batas observasi fokus dan minimize native, S01 · Bukti kelayakan native, RC1 · Fokus awal dan permintaan keluar berulang, RC1 lulus pada probe S01 untuk dua keputusan keluar (+54 more)

### Community 2 - "Pemulihan dan validasi akhir"
Cohesion: 0.08
Nodes (53): Ketahanan dan penerimaan, S14 Pemulihan sumber dan sesi, S15 Diagnostik lokal dan kegagalan simpan, S16 Stabilitas sesi dan aksesibilitas, S17 Validasi rilis mandiri, Home → AddApps → Home, AC-16 Penolakan hasil usang, Alternatif Pembatalan pekerjaan pada sumber (+45 more)

### Community 3 - "Fondasi dan dependensi"
Cohesion: 0.08
Nodes (49): Fondasi teknis dan kontrak, S02 Fondasi proyek dan bundle, S03 Standar kode dan pemeriksaan lokal, S04 Kontrak domain dan kepemilikan state, Scope: Blood Workspace Shell, Shell luring macOS Apple Silicon, Status in-progress dan bukti penyelesaian scope, Tracer Bullet (+41 more)

### Community 4 - "Aturan proyek Blood UI"
Cohesion: 0.10
Nodes (35): Blood UI untuk seluruh tampilan native, Bloodlang, Aturan Blood Workspace Shell, File graph portabel dalam commit yang sama, Pembaruan Graphify sebelum commit, Komponen khusus dari primitif Blood UI, S01 Kelayakan teknis Blood Native UI, 0001. Kelayakan teknis Blood Native UI (+27 more)

### Community 5 - "Preferensi dan pemulihan"
Cohesion: 0.10
Nodes (32): Preferensi dan pemulihan, S09 Preferensi lokal dan perlindungan berkas, S10 Pemulihan jendela dan keluar aman, ClosePolicy.Ask, AwaitChoice, 0005. Siklus jendela tunggal, Izin input jendela, Pengendali per sumber event (+24 more)

### Community 6 - "Estimasi dan jadwal"
Cohesion: 0.32
Nodes (14): Jalur kritis teknis, Cadangan lingkungan dan bukti, Conservative · 794 jam aktif, batas hari 139, Dampak enam keputusan review pada estimasi Realistic, Timeline development Blood Workspace Shell, G00 · Keputusan kelayakan, G08a · Bukti modularitas AC-11, Jalur kritis S01 hingga S17 · 456 jam pada Realistic (+6 more)

### Community 7 - "Pengujian simpan dan keluar"
Cohesion: 0.67
Nodes (3): check_trace(), S01_PROFILE, rc1.sh script

## Knowledge Gaps
- **23 isolated node(s):** `Regresi siklus sesi`, `AC-26 Aksesibilitas`, `Mach-O minOS 15.0 dan SDK 27.3`, `Bukti biner S01 arm64`, `Bloodlang` (+18 more)
  These have ≤1 connection - possible missing edges or undocumented components.
- **2 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `S01 · Bukti kelayakan native` connect `Kelayakan native dan RC1` to `Pemulihan dan validasi akhir`, `Fondasi dan dependensi`, `Aturan proyek Blood UI`, `Estimasi dan jadwal`?**
  _High betweenness centrality (0.188) - this node is a cross-community bridge._
- **Why does `PRD v1.1 Blood Workspace Shell` connect `Kontrak dan sesi aplikasi` to `Pemulihan dan validasi akhir`, `Fondasi dan dependensi`, `Aturan proyek Blood UI`, `Preferensi dan pemulihan`, `Estimasi dan jadwal`?**
  _High betweenness centrality (0.179) - this node is a cross-community bridge._
- **Why does `Progres Blood Workspace Shell` connect `Fondasi dan dependensi` to `Kontrak dan sesi aplikasi`, `Kelayakan native dan RC1`, `Pemulihan dan validasi akhir`, `Aturan proyek Blood UI`, `Preferensi dan pemulihan`, `Estimasi dan jadwal`?**
  _High betweenness centrality (0.127) - this node is a cross-community bridge._
- **What connects `Regresi siklus sesi`, `AC-26 Aksesibilitas`, `Mach-O minOS 15.0 dan SDK 27.3` to the rest of the system?**
  _23 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Kontrak dan sesi aplikasi` be split into smaller, more focused modules?**
  _Cohesion score 0.08090957165520889 - nodes in this community are weakly interconnected._
- **Should `Kelayakan native dan RC1` be split into smaller, more focused modules?**
  _Cohesion score 0.1110523532522475 - nodes in this community are weakly interconnected._
- **Should `Pemulihan dan validasi akhir` be split into smaller, more focused modules?**
  _Cohesion score 0.0783744557329463 - nodes in this community are weakly interconnected._