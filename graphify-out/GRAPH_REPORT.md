# Graph Report - workspace  (2027-01-01)

## Corpus Check
- 33 files · ~75,128 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 401 nodes · 1478 edges · 11 communities (9 shown, 2 thin omitted)
- Extraction: 99% EXTRACTED · 1% INFERRED · 0% AMBIGUOUS · INFERRED: 21 edges (avg confidence: 0.89)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- Bukti kelayakan S01 dan RC1
- Siklus jendela dan kontrol native
- Urutan dan keterlacakan pengembangan
- Kontrak domain dan intent
- Stabilitas, aksesibilitas dan validasi rilis
- Koordinasi dan prasyarat G00a
- Matriks sesi native S16
- Estimasi dan jalur kritis
- Skrip pengujian tanpa layar
- Skrip build
- Target biner arm64

## God Nodes (most connected - your core abstractions)
1. `S01 · Bukti kelayakan native` - 67 edges
2. `PRD v1.1 Blood Workspace Shell` - 57 edges
3. `Progres Blood Workspace Shell` - 54 edges
4. `Keterlacakan persyaratan Blood Workspace Shell` - 49 edges
5. `Timeline development Blood Workspace Shell` - 47 edges
6. `Urutan development Blood Workspace Shell` - 43 edges
7. `Rencana tujuh gelombang Blood Workspace Shell v1` - 43 edges
8. `0004. Kontrak domain dan kepemilikan state` - 33 edges
9. `G00b · Matriks host terintegrasi S16` - 31 edges
10. `0012. Sesi generik dan bukti AC-11` - 29 edges

## Surprising Connections (you probably didn't know these)
- `Home → AddApps → Home` --semantically_similar_to--> `Destination`  [INFERRED] [semantically similar]
  docs/specs/0007-empty-home.md → plan/workpaces.md
- `Snapshot kosong R` --semantically_similar_to--> `AppSnapshot`  [INFERRED] [semantically similar]
  docs/specs/0007-empty-home.md → plan/workpaces.md
- `Commit lokal dengan Graphify dan trailer tugas` --semantically_similar_to--> `Peta dokumentasi Graphify`  [INFERRED] [semantically similar]
  plan/workflow-prompts.md → README.md
- `Integrasi internal` --references--> `PRD v1.1 Blood Workspace Shell`  [EXTRACTED]
  docs/scope/integration.md → plan/workpaces.md
- `0009. Preferensi lokal dan perlindungan berkas` --references--> `PRD v1.1 Blood Workspace Shell`  [EXTRACTED]
  docs/specs/0009-local-preferences/index.md → plan/workpaces.md

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Profil kinerja rilis** — docs_specs_0017_release_validation_verify_startup_r, docs_specs_0017_release_validation_verify_cpu_idle_r, docs_specs_0017_release_validation_verify_memori_idle_r [EXTRACTED 1.00]
- **Batas atas waktu respons max(tVisible, tAccepted) − t0** — docs_specs_0017_release_validation_verify_t0, docs_specs_0017_release_validation_verify_tvisible, docs_specs_0017_release_validation_verify_taccepted [EXTRACTED 1.00]
- **Matriks native V1–V6 pada G00b** — docs_specs_0001_technical_feasibility_verify_v1_bundle_arm64_luring, docs_specs_0001_technical_feasibility_verify_v2_identitas_jendela, docs_specs_0001_technical_feasibility_verify_v3_penundaan_keluar, docs_specs_0001_technical_feasibility_verify_v4_geometri_layar, docs_specs_0001_technical_feasibility_verify_v5_perutean_menu, docs_specs_0001_technical_feasibility_verify_v6_voiceover_dan_reduce_motion [EXTRACTED 1.00]
- **Sesi gelombang dari pemulihan hingga verifikasi SHA remote** — plan_workflow_prompts_protokol_parent, plan_workflow_prompts_blood_workspace_waves_json, plan_workflow_prompts_aturan_sesi_gelombang, plan_workflow_prompts_worker_teknis, plan_workflow_prompts_commit_setiap_hasil_nyata, plan_workflow_prompts_serahkan_bukti [EXTRACTED 1.00]
- **Matriks sembilan proses V3 pada satu executable F** — experiments_s01_readme_v3_f_red, experiments_s01_readme_v3_f_cmdw, experiments_s01_readme_matriks_v3_pada_f [EXTRACTED 1.00]
- **Enam keputusan review yang disetujui untuk perencanaan** — plan_development_progress_rc1, plan_development_progress_rc2, plan_development_progress_rc3, plan_development_progress_rc4, plan_development_progress_rc5, plan_development_progress_rc6 [EXTRACTED 1.00]
- **Tiga pemicu keluar dengan profil dan PID terpisah pada E** — experiments_s01_readme_v3_e_red, experiments_s01_readme_v3_e_cmdw, experiments_s01_readme_v3_pada_target_tersedia [EXTRACTED 1.00]
- **Pemeriksaan T2 tanpa layar pada DEV05** — experiments_s01_readme_reducer_memfs, experiments_s01_readme_runner_headless, experiments_s01_readme_replay_d_e, experiments_s01_readme_kontrol_negatif, experiments_s01_readme_urutan_perintah_pada_pin_f [EXTRACTED 1.00]
- **RC1 dari reproduksi BUG-001 sampai pengujian dua keputusan melalui keyboard** — plan_development_waves_s01_bugs_bug_001_reproduksi, plan_development_waves_s01_bugs_bug_001_pemulihan_fokus, plan_development_waves_s01_bugs_bug_001_uji_ulang, experiments_s01_readme_rc1_d_retry, experiments_s01_readme_rc1_d_skip [EXTRACTED 1.00]
- **Percobaan C dari permintaan keluar hingga penutupan Runner** — experiments_s01_readme_s01_t2, experiments_s01_readme_t2_retry, experiments_s01_readme_t2_skip, experiments_s01_readme_runner_closed [EXTRACTED 1.00]
- **Kontrak identitas sesi** — plan_workpaces_appid, plan_workpaces_sessionid, plan_workpaces_viewid [EXTRACTED 1.00]
- **Tambahan 18 jam aktif pada S09, S13 dan S16** — docs_scope_preferences_s09_preferensi_lokal_dan_perlindungan_berkas, docs_scope_integration_s13_komposisi_tampilan_kontekstual, docs_scope_quality_s16_stabilitas_sesi_dan_aksesibilitas, plan_development_timeline_dampak_review [EXTRACTED 1.00]
- **Identitas fokus kontrol sesi dan ikon** — docs_specs_0004_shell_domain_contracts_index_sessionid, docs_specs_0004_shell_domain_contracts_index_focuskey, docs_specs_0004_shell_domain_contracts_index_appid, docs_specs_0004_shell_domain_contracts_index_generation [EXTRACTED 1.00]

## Communities (11 total, 2 thin omitted)

### Community 0 - "Bukti kelayakan S01 dan RC1"
Cohesion: 0.08
Nodes (91): Aktivasi ulang aplikasi melalui minimize dan ⌘H, Batas bukti V3 antara D, E dan F, Buka ulang mempertahankan PID, handle, fokus Pengaturan dan nilai, DEV06 · Bukti native S01 pada executable F, Batas observasi fokus dan minimize native, collect-trace · Dua rekaman observasi menunggu validasi native, Dua klik Dock pada dialog tertunda dilaporkan operator, S01 · Bukti kelayakan native (+83 more)

### Community 1 - "Siklus jendela dan kontrol native"
Cohesion: 0.07
Nodes (66): Fondasi teknis dan kontrak, S02 Fondasi proyek dan bundle, S03 Standar kode dan pemeriksaan lokal, S04 Kontrak domain dan kepemilikan state, S09 Preferensi lokal dan perlindungan berkas, S10 Pemulihan jendela dan keluar aman, S05 Siklus jendela tunggal, S06 Token visual dan kontrol dasar (+58 more)

### Community 2 - "Urutan dan keterlacakan pengembangan"
Cohesion: 0.11
Nodes (62): Scope: Blood Workspace Shell, Shell luring macOS Apple Silicon, Status in-progress dan bukti penyelesaian scope, Tracer Bullet, Workflow Beta dan GA, Integrasi internal, S11 Snapshot AppSource dan MiniDock dinamis, S12 Sesi generik dan bukti AC-11 (+54 more)

### Community 3 - "Kontrak domain dan intent"
Cohesion: 0.06
Nodes (55): AppId, 0004. Kontrak domain dan kepemilikan state, Entry, FocusKey, generation, mountSeq, RC2 · Masa berlaku intent dan aksi, Satu transaksi di loop shell (+47 more)

### Community 4 - "Stabilitas, aksesibilitas dan validasi rilis"
Cohesion: 0.09
Nodes (49): Ketahanan dan penerimaan, S14 Pemulihan sumber dan sesi, S15 Diagnostik lokal dan kegagalan simpan, S16 Stabilitas sesi dan aksesibilitas, S17 Validasi rilis mandiri, Home → AddApps → Home, Finalisasi penyimpanan preferensi, preferences.pending (+41 more)

### Community 5 - "Koordinasi dan prasyarat G00a"
Cohesion: 0.12
Nodes (32): Blood UI untuk seluruh tampilan native, Bloodlang, Aturan Blood Workspace Shell, File graph portabel dalam commit yang sama, Pembaruan Graphify sebelum commit, Komponen khusus dari primitif Blood UI, S01 Kelayakan teknis Blood Native UI, Blood 0.0.23 pada macOS 27.3.1 (+24 more)

### Community 6 - "Matriks sesi native S16"
Cohesion: 0.18
Nodes (20): Catatan bukti per tindakan dan versi, S01 · Satu sesi validasi native, Dua jalur peluncuran untuk observasi dan RC1 ketat, Penutupan host · Input aman saat tersembunyi dan siklus daya alami, Pemeriksaan awal satu probe S01, Serah terima bukti per PID dan konfigurasi, Titik henti S16 · Bukti kurang menahan G00b, G09c dan S17, S16 T5 V2 · Jendela dan konteks (+12 more)

### Community 7 - "Estimasi dan jalur kritis"
Cohesion: 0.35
Nodes (12): Jalur kritis teknis, Cadangan lingkungan dan bukti, Conservative · 794 jam aktif, batas hari 139, Dampak enam keputusan review pada estimasi Realistic, G00a · Dasar build sementara pada hari ke-5 Realistic, Jalur kritis S01 hingga S17 · 456 jam pada Realistic, Satu pengembang, 30 jam per minggu, Optimistic · 453 jam aktif, batas hari 78 (+4 more)

### Community 8 - "Skrip pengujian tanpa layar"
Cohesion: 0.24
Nodes (7): BLOOD_NO_VERDICT_CACHE, headless.sh script, check_trace(), S01_PROFILE, rc1.sh script, challenge(), trace_tests.sh script

## Knowledge Gaps
- **24 isolated node(s):** `Mach-O minOS 15.0 dan SDK 27.3`, `Bukti biner S01 arm64`, `ViewId`, `Regresi siklus sesi`, `Bloodlang` (+19 more)
  These have ≤1 connection - possible missing edges or undocumented components.
- **2 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `S01 · Bukti kelayakan native` connect `Bukti kelayakan S01 dan RC1` to `Siklus jendela dan kontrol native`, `Urutan dan keterlacakan pengembangan`, `Koordinasi dan prasyarat G00a`, `Matriks sesi native S16`?**
  _High betweenness centrality (0.235) - this node is a cross-community bridge._
- **Why does `PRD v1.1 Blood Workspace Shell` connect `Kontrak domain dan intent` to `Siklus jendela dan kontrol native`, `Urutan dan keterlacakan pengembangan`, `Stabilitas, aksesibilitas dan validasi rilis`, `Koordinasi dan prasyarat G00a`?**
  _High betweenness centrality (0.150) - this node is a cross-community bridge._
- **Why does `Progres Blood Workspace Shell` connect `Urutan dan keterlacakan pengembangan` to `Bukti kelayakan S01 dan RC1`, `Siklus jendela dan kontrol native`, `Kontrak domain dan intent`, `Stabilitas, aksesibilitas dan validasi rilis`, `Koordinasi dan prasyarat G00a`?**
  _High betweenness centrality (0.116) - this node is a cross-community bridge._
- **What connects `Mach-O minOS 15.0 dan SDK 27.3`, `Bukti biner S01 arm64`, `ViewId` to the rest of the system?**
  _24 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Bukti kelayakan S01 dan RC1` be split into smaller, more focused modules?**
  _Cohesion score 0.08034188034188035 - nodes in this community are weakly interconnected._
- **Should `Siklus jendela dan kontrol native` be split into smaller, more focused modules?**
  _Cohesion score 0.07459207459207459 - nodes in this community are weakly interconnected._
- **Should `Urutan dan keterlacakan pengembangan` be split into smaller, more focused modules?**
  _Cohesion score 0.11316763617133792 - nodes in this community are weakly interconnected._