# Graph Report - workspace  (2027-01-01)

## Corpus Check
- 76 files · ~85,785 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 498 nodes · 1738 edges · 11 communities (10 shown, 1 thin omitted)
- Extraction: 97% EXTRACTED · 3% INFERRED · 0% AMBIGUOUS · INFERRED: 47 edges (avg confidence: 0.91)
- Token cost: unavailable in Codex session

## Graph Freshness
- Built from commit: `32c66483`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- Jendela dan kontrol host
- Fondasi serta kontrak shell
- Bukti kelayakan S01 dan RC1
- Stabilitas, aksesibilitas dan keputusan rilis
- Matriks sesi native S16
- Timeline development Blood W · Anggaran S01 ke S16 · 18, 30
- Estimasi dan jalur kritis
- Koordinasi Gelombang 01
- Kelulusan probe G00a dan serah terima S01
- Skrip pengujian tanpa layar
- Skrip build

## God Nodes (most connected - your core abstractions)
1. `S01 · Bukti kelayakan native` - 66 edges
2. `PRD v1.1 Blood Workspace Shell` - 57 edges
3. `Progres Blood Workspace Shell` - 56 edges
4. `Keterlacakan persyaratan Blood Workspace Shell` - 55 edges
5. `Timeline development Blood Workspace Shell` - 49 edges
6. `Urutan development Blood Workspace Shell` - 43 edges
7. `Rencana tujuh gelombang Blood Workspace Shell v1` - 43 edges
8. `0004. Kontrak domain dan kepemilikan state` - 33 edges
9. `G00b · Matriks host terintegrasi S16` - 31 edges
10. `0012. Sesi generik dan bukti AC-11` - 29 edges

## Surprising Connections (you probably didn't know these)
- `Pembandingan enam penanda UUID dengan salinan profil sebelum dan sesudah peluncuran` --semantically_similar_to--> `Inisialisasi penanda sekali per profil`  [INFERRED] [semantically similar]
  plan/development-waves/S02/test-report.md → app/smoke.sh
- `Home → AddApps → Home` --semantically_similar_to--> `Destination`  [INFERRED] [semantically similar]
  docs/specs/0007-empty-home.md → plan/workpaces.md
- `Snapshot kosong R` --semantically_similar_to--> `AppSnapshot`  [INFERRED] [semantically similar]
  docs/specs/0007-empty-home.md → plan/workpaces.md
- `Commit lokal dengan Graphify dan trailer tugas` --semantically_similar_to--> `Peta dokumentasi Graphify`  [INFERRED] [semantically similar]
  plan/workflow-prompts.md → README.md
- `S02 · Dua bundle dari inti Workspace` --references--> `Kontrol tanpa layar · intact 0, missing 2, failed 7, hung 124`  [INFERRED]
  plan/development-waves/S02/development-report.md → app/tests/smoke_controls.sh

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Sesi gelombang dari pemulihan hingga verifikasi SHA remote** — plan_workflow_prompts_protokol_parent, plan_workflow_prompts_blood_workspace_waves_json, plan_workflow_prompts_aturan_sesi_gelombang, plan_workflow_prompts_worker_teknis, plan_workflow_prompts_commit_setiap_hasil_nyata, plan_workflow_prompts_serahkan_bukti [EXTRACTED 1.00]
- **Dua titik masuk memakai bootstrap dan profil bersama** — app_release_main_main, app_test_main_main, app_core_bootstrap_launch, app_core_profile_profile_for, app_core_profile_prepare, app_core_window_show_window [EXTRACTED 1.00]
- **Matriks native V1–V6 pada G00b** — docs_specs_0001_technical_feasibility_verify_v1_bundle_arm64_luring, docs_specs_0001_technical_feasibility_verify_v2_identitas_jendela, docs_specs_0001_technical_feasibility_verify_v3_penundaan_keluar, docs_specs_0001_technical_feasibility_verify_v4_geometri_layar, docs_specs_0001_technical_feasibility_verify_v5_perutean_menu, docs_specs_0001_technical_feasibility_verify_v6_voiceover_dan_reduce_motion [EXTRACTED 1.00]
- **Tiga pemicu keluar dengan profil dan PID terpisah pada E** — experiments_s01_readme_v3_e_red, experiments_s01_readme_v3_e_cmdw, experiments_s01_readme_v3_pada_target_tersedia [EXTRACTED 1.00]
- **Matriks sembilan proses V3 pada satu executable F** — experiments_s01_readme_v3_f_red, experiments_s01_readme_v3_f_cmdw, experiments_s01_readme_matriks_v3_pada_f [EXTRACTED 1.00]
- **Pemeriksaan T2 tanpa layar pada DEV05** — experiments_s01_readme_reducer_memfs, experiments_s01_readme_runner_headless, experiments_s01_readme_replay_d_e, experiments_s01_readme_kontrol_negatif, experiments_s01_readme_urutan_perintah_pada_pin_f [EXTRACTED 1.00]
- **RC1 dari reproduksi BUG-001 sampai pengujian dua keputusan melalui keyboard** — plan_development_waves_s01_bugs_bug_001_reproduksi, plan_development_waves_s01_bugs_bug_001_pemulihan_fokus, plan_development_waves_s01_bugs_bug_001_uji_ulang, experiments_s01_readme_rc1_d_retry, experiments_s01_readme_rc1_d_skip [EXTRACTED 1.00]
- **Percobaan C dari permintaan keluar hingga penutupan Runner** — experiments_s01_readme_s01_t2, experiments_s01_readme_t2_retry, experiments_s01_readme_t2_skip, experiments_s01_readme_runner_closed [EXTRACTED 1.00]
- **Kontrak identitas sesi** — plan_workpaces_appid, plan_workpaces_sessionid, plan_workpaces_viewid [EXTRACTED 1.00]
- **Enam keputusan review yang disetujui untuk perencanaan** — plan_development_progress_rc1, plan_development_progress_rc2, plan_development_progress_rc3, plan_development_progress_rc4, plan_development_progress_rc5, plan_development_progress_rc6 [EXTRACTED 1.00]
- **Tambahan 18 jam aktif pada S09, S13 dan S16** — docs_scope_preferences_s09_preferensi_lokal_dan_perlindungan_berkas, docs_scope_integration_s13_komposisi_tampilan_kontekstual, docs_scope_quality_s16_stabilitas_sesi_dan_aksesibilitas, plan_development_timeline_dampak_review [EXTRACTED 1.00]
- **Pemeriksaan dua target melalui graf, bundle dan kontrol negatif** — plan_development_waves_s03_development_report_dua_lokasi, app_checks_graph_graph, app_checks_bundle, app_tests_check_controls [EXTRACTED 1.00]
- **Profil kinerja rilis** — docs_specs_0017_release_validation_verify_startup_r, docs_specs_0017_release_validation_verify_cpu_idle_r, docs_specs_0017_release_validation_verify_memori_idle_r [EXTRACTED 1.00]
- **Batas atas waktu respons max(tVisible, tAccepted) − t0** — docs_specs_0017_release_validation_verify_t0, docs_specs_0017_release_validation_verify_tvisible, docs_specs_0017_release_validation_verify_taccepted [EXTRACTED 1.00]
- **Identitas fokus kontrol sesi dan ikon** — docs_specs_0004_shell_domain_contracts_index_sessionid, docs_specs_0004_shell_domain_contracts_index_focuskey, docs_specs_0004_shell_domain_contracts_index_appid, docs_specs_0004_shell_domain_contracts_index_generation [EXTRACTED 1.00]

## Communities (11 total, 1 thin omitted)

### Community 0 - "Jendela dan kontrol host"
Cohesion: 0.06
Nodes (109): Fondasi teknis dan kontrak, Scope: Blood Workspace Shell, Shell luring macOS Apple Silicon, Status in-progress dan done, dihitung berdasarkan bukti scope, Tracer Bullet, Workflow Beta dan GA, Integrasi internal, S11 Snapshot AppSource dan MiniDock dinamis (+101 more)

### Community 1 - "Fondasi serta kontrak shell"
Cohesion: 0.05
Nodes (95): Bundle Workspace, Konvensi Blood dan urutan check, test, build, Pembaruan daftar izin berdasarkan bukti G00a, DEVELOPER_DIR, build.sh script, build(), DEVELOPER_DIR, LC_ALL (+87 more)

### Community 2 - "Bukti kelayakan S01 dan RC1"
Cohesion: 0.07
Nodes (101): Pemeriksaan awal satu probe S01, Aktivasi ulang aplikasi melalui minimize dan ⌘H, Batas bukti V3 antara D, E dan F, Blood 0.0.23 pada macOS 27.3.1, Buka ulang mempertahankan PID, handle, fokus Pengaturan dan nilai, DEV06 · Bukti native S01 pada executable F, Batas observasi fokus dan minimize native, collect-trace · Dua rekaman observasi menunggu validasi native (+93 more)

### Community 3 - "Stabilitas, aksesibilitas dan keputusan rilis"
Cohesion: 0.07
Nodes (55): S12 Sesi generik dan bukti AC-11, S13 Komposisi tampilan kontekstual, AppId, 0004. Kontrak domain dan kepemilikan state, Entry, FocusKey, generation, mountSeq (+47 more)

### Community 4 - "Matriks sesi native S16"
Cohesion: 0.13
Nodes (39): S10 Pemulihan jendela dan keluar aman, S15 Diagnostik lokal dan kegagalan simpan, S05 Siklus jendela tunggal, S06 Token visual dan kontrol dasar, S08 Navigasi, menu dan fokus, Verifikasi 0001, G00a · Bukti minimum S01, V1 Bundle arm64 luring (+31 more)

### Community 5 - "Timeline development Blood W · Anggaran S01 ke S16 · 18, 30"
Cohesion: 0.15
Nodes (29): S01 Kelayakan teknis Blood Native UI, G00a · Kelayakan build S01 sebelum S02, Jalur kritis teknis, RC1 · Pemulihan modal gagal simpan dari kondisi minimize, RC3 · Perlindungan backup saat SyncDir gagal lintas proses, RC5 · Kalibrasi pengamatan jaringan AC-02 per PID, Cadangan lingkungan dan bukti, Conservative · 794 jam aktif, batas hari 139 (+21 more)

### Community 6 - "Estimasi dan jalur kritis"
Cohesion: 0.13
Nodes (21): Home → AddApps → Home, Finalisasi penyimpanan preferensi, preferences.pending, RC3 · Backup terkonfirmasi dan retry lintas proses, SyncDir, AC-23 Stabilitas dua sesi, G10 Regresi 28 AC, CPU idle R (+13 more)

### Community 7 - "Koordinasi Gelombang 01"
Cohesion: 0.19
Nodes (17): Blood UI untuk seluruh tampilan native, Bloodlang, Aturan Blood Workspace Shell, File graph portabel dalam commit yang sama, Pembaruan Graphify sebelum commit, Komponen khusus dari primitif Blood UI, Blood Native UI pada Mac arm64, Leader gelombang · state scope, worker dan commit lokal (+9 more)

### Community 8 - "Kelulusan probe G00a dan serah terima S01"
Cohesion: 0.15
Nodes (14): S01 selesai untuk bagian teknis AC-01, AC-10, AC-20 dan AC-22, Spesifikasi 0001 diterima untuk jalur host sementara, Serah terima S01 · Gelombang 01, G00a lulus untuk probe arm64 dengan Blood UI Runner sementara, Klik Dock menurut operator, S16 T5 wajib mengulang V1–V6 dan RC1 pada produk sebelum G09c dan S17, V5 gagal pada susunan menu, V6 parsial pada keyboard dan AX (+6 more)

### Community 9 - "Skrip pengujian tanpa layar"
Cohesion: 0.24
Nodes (7): BLOOD_NO_VERDICT_CACHE, headless.sh script, check_trace(), S01_PROFILE, rc1.sh script, challenge(), trace_tests.sh script

## Knowledge Gaps
- **38 isolated node(s):** `ViewId`, `Regresi siklus sesi`, `AC-26 Aksesibilitas`, `Shell`, `Shell mandiri` (+33 more)
  These have ≤1 connection - possible missing edges or undocumented components.
- **1 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `S01 · Bukti kelayakan native` connect `Bukti kelayakan S01 dan RC1` to `Jendela dan kontrol host`, `Matriks sesi native S16`, `Timeline development Blood W · Anggaran S01 ke S16 · 18, 30`, `Koordinasi Gelombang 01`?**
  _High betweenness centrality (0.181) - this node is a cross-community bridge._
- **Why does `Progres Blood Workspace Shell` connect `Jendela dan kontrol host` to `Fondasi serta kontrak shell`, `Bukti kelayakan S01 dan RC1`, `Stabilitas, aksesibilitas dan keputusan rilis`, `Matriks sesi native S16`, `Timeline development Blood W · Anggaran S01 ke S16 · 18, 30`, `Estimasi dan jalur kritis`, `Koordinasi Gelombang 01`?**
  _High betweenness centrality (0.166) - this node is a cross-community bridge._
- **Why does `PRD v1.1 Blood Workspace Shell` connect `Jendela dan kontrol host` to `Fondasi serta kontrak shell`, `Stabilitas, aksesibilitas dan keputusan rilis`, `Matriks sesi native S16`, `Timeline development Blood W · Anggaran S01 ke S16 · 18, 30`, `Koordinasi Gelombang 01`?**
  _High betweenness centrality (0.122) - this node is a cross-community bridge._
- **What connects `ViewId`, `Regresi siklus sesi`, `AC-26 Aksesibilitas` to the rest of the system?**
  _38 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Jendela dan kontrol host` be split into smaller, more focused modules?**
  _Cohesion score 0.0618416581719334 - nodes in this community are weakly interconnected._
- **Should `Fondasi serta kontrak shell` be split into smaller, more focused modules?**
  _Cohesion score 0.051089108910891086 - nodes in this community are weakly interconnected._
- **Should `Bukti kelayakan S01 dan RC1` be split into smaller, more focused modules?**
  _Cohesion score 0.06990099009900991 - nodes in this community are weakly interconnected._