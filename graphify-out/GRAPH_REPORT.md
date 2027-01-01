# Graph Report - workspace  (2027-01-01)

## Corpus Check
- 6 files · ~57,525 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 275 nodes · 871 edges · 11 communities (9 shown, 2 thin omitted)
- Extraction: 97% EXTRACTED · 3% INFERRED · 0% AMBIGUOUS · INFERRED: 22 edges (avg confidence: 0.89)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- Preferensi dan pemulihan
- Kelayakan native S01
- Integrasi dan aksi
- Ketahanan dan penerimaan
- Kontrak dan sesi aplikasi
- Siklus jendela dan shell
- Aturan dan panduan proyek
- Fondasi dan urutan kerja
- Estimasi dan jadwal
- Build eksperimen native
- Bukti binary arm64

## God Nodes (most connected - your core abstractions)
1. `PRD v1.1 Blood Workspace Shell` - 54 edges
2. `Progres Blood Workspace Shell` - 48 edges
3. `Timeline development Blood Workspace Shell` - 44 edges
4. `Keterlacakan persyaratan Blood Workspace Shell` - 44 edges
5. `Rencana tujuh gelombang Blood Workspace Shell v1` - 43 edges
6. `Urutan development Blood Workspace Shell` - 42 edges
7. `0004. Kontrak domain dan kepemilikan state` - 33 edges
8. `0012. Sesi generik dan bukti AC-11` - 29 edges
9. `S01 · Bukti kelayakan native` - 26 edges
10. `0010. Pemulihan jendela dan keluar aman` - 24 edges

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
- **Percobaan C dari permintaan keluar hingga penutupan Runner** — experiments_s01_readme_s01_t2, experiments_s01_readme_t2_retry, experiments_s01_readme_t2_skip, experiments_s01_readme_runner_closed [EXTRACTED 1.00]
- **Sesi gelombang dari pemulihan hingga verifikasi SHA remote** — plan_workflow_prompts_protokol_parent, plan_workflow_prompts_blood_workspace_waves_json, plan_workflow_prompts_aturan_sesi_gelombang, plan_workflow_prompts_worker_teknis, plan_workflow_prompts_commit_setiap_hasil_nyata, plan_workflow_prompts_serahkan_bukti [EXTRACTED 1.00]
- **Kontrak identitas sesi** — plan_workpaces_appid, plan_workpaces_sessionid, plan_workpaces_viewid [EXTRACTED 1.00]
- **Enam keputusan review yang disetujui untuk perencanaan** — plan_development_progress_rc1, plan_development_progress_rc2, plan_development_progress_rc3, plan_development_progress_rc4, plan_development_progress_rc5, plan_development_progress_rc6 [EXTRACTED 1.00]
- **Tambahan 18 jam aktif pada S09, S13 dan S16** — docs_scope_preferences_s09_preferensi_lokal_dan_perlindungan_berkas, docs_scope_integration_s13_komposisi_tampilan_kontekstual, docs_scope_quality_s16_stabilitas_sesi_dan_aksesibilitas, plan_development_timeline_dampak_review [EXTRACTED 1.00]
- **Profil kinerja rilis** — docs_specs_0017_release_validation_verify_startup_r, docs_specs_0017_release_validation_verify_cpu_idle_r, docs_specs_0017_release_validation_verify_memori_idle_r [EXTRACTED 1.00]
- **Batas atas waktu respons max(tVisible, tAccepted) − t0** — docs_specs_0017_release_validation_verify_t0, docs_specs_0017_release_validation_verify_tvisible, docs_specs_0017_release_validation_verify_taccepted [EXTRACTED 1.00]
- **Identitas fokus kontrol sesi dan ikon** — docs_specs_0004_shell_domain_contracts_index_sessionid, docs_specs_0004_shell_domain_contracts_index_focuskey, docs_specs_0004_shell_domain_contracts_index_appid, docs_specs_0004_shell_domain_contracts_index_generation [EXTRACTED 1.00]

## Communities (11 total, 2 thin omitted)

### Community 0 - "Preferensi dan pemulihan"
Cohesion: 0.11
Nodes (41): Preferensi dan pemulihan, S09 Preferensi lokal dan perlindungan berkas, S10 Pemulihan jendela dan keluar aman, S15 Diagnostik lokal dan kegagalan simpan, V3 Penundaan keluar, AwaitChoice, RC1 · Fokus saat aplikasi menunggu keputusan, 0009. Preferensi lokal dan perlindungan berkas (+33 more)

### Community 1 - "Kelayakan native S01"
Cohesion: 0.12
Nodes (39): S01 Kelayakan teknis Blood Native UI, 0001. Kelayakan teknis Blood Native UI, Runner dengan kebijakan eksplisit, Alasan 0001. Kelayakan teknis Blood Native UI, Loop langsung melalui ui.Window, Runner dengan kebijakan eksplisit, Verifikasi 0001, V1 Bundle arm64 luring (+31 more)

### Community 2 - "Integrasi dan aksi"
Cohesion: 0.13
Nodes (34): Integrasi internal, S11 Snapshot AppSource dan MiniDock dinamis, S12 Sesi generik dan bukti AC-11, S13 Komposisi tampilan kontekstual, S14 Pemulihan sumber dan sesi, 0011. Snapshot AppSource dan MiniDock dinamis, Keputusan satu respons, RC4 · Pemicu pembacaan dalam proses (+26 more)

### Community 3 - "Ketahanan dan penerimaan"
Cohesion: 0.11
Nodes (33): Ketahanan dan penerimaan, S16 Stabilitas sesi dan aksesibilitas, S17 Validasi rilis mandiri, Home → AddApps → Home, AC-28 Pemulihan slot kontekstual, AC-23 Stabilitas dua sesi, AC-26 Aksesibilitas, Alternatif Pengamatan proses dan pengujian manual saja (+25 more)

### Community 4 - "Kontrak dan sesi aplikasi"
Cohesion: 0.14
Nodes (32): AppId, 0004. Kontrak domain dan kepemilikan state, Entry, FocusKey, generation, mountSeq, RC2 · Masa berlaku intent dan aksi, Satu transaksi di loop shell (+24 more)

### Community 5 - "Siklus jendela dan shell"
Cohesion: 0.11
Nodes (30): Jendela dan alur shell, S05 Siklus jendela tunggal, S06 Token visual dan kontrol dasar, S07 Beranda kosong dan Tambah Aplikasi, S08 Navigasi, menu dan fokus, ClosePolicy.Ask, 0005. Siklus jendela tunggal, Izin input jendela (+22 more)

### Community 6 - "Aturan dan panduan proyek"
Cohesion: 0.14
Nodes (23): Blood UI untuk seluruh tampilan native, Bloodlang, Aturan Blood Workspace Shell, File graph portabel dalam commit yang sama, Pembaruan Graphify sebelum commit, Komponen khusus dari primitif Blood UI, Status in-progress dan bukti penyelesaian scope, Alur Beta dan GA di S17 (+15 more)

### Community 7 - "Fondasi dan urutan kerja"
Cohesion: 0.16
Nodes (22): Fondasi teknis dan kontrak, S02 Fondasi proyek dan bundle, S03 Standar kode dan pemeriksaan lokal, S04 Kontrak domain dan kepemilikan state, Scope: Blood Workspace Shell, Shell luring macOS Apple Silicon, Tracer Bullet, Workflow Beta dan GA (+14 more)

### Community 8 - "Estimasi dan jadwal"
Cohesion: 0.25
Nodes (17): Jalur kritis teknis, Cadangan lingkungan dan bukti, Conservative · 794 jam aktif, batas hari 139, Dampak enam keputusan review pada estimasi Realistic, Timeline development Blood Workspace Shell, G00 · Keputusan kelayakan, G08a · Bukti modularitas AC-11, G10 · Akhir validasi rilis (+9 more)

## Knowledge Gaps
- **22 isolated node(s):** `AC-26 Aksesibilitas`, `t0`, `tVisible`, `ViewId`, `Shell` (+17 more)
  These have ≤1 connection - possible missing edges or undocumented components.
- **2 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `PRD v1.1 Blood Workspace Shell` connect `Kontrak dan sesi aplikasi` to `Preferensi dan pemulihan`, `Kelayakan native S01`, `Integrasi dan aksi`, `Ketahanan dan penerimaan`, `Siklus jendela dan shell`, `Aturan dan panduan proyek`, `Fondasi dan urutan kerja`, `Estimasi dan jadwal`?**
  _High betweenness centrality (0.212) - this node is a cross-community bridge._
- **Why does `Timeline development Blood Workspace Shell` connect `Estimasi dan jadwal` to `Preferensi dan pemulihan`, `Kelayakan native S01`, `Integrasi dan aksi`, `Ketahanan dan penerimaan`, `Kontrak dan sesi aplikasi`, `Siklus jendela dan shell`, `Aturan dan panduan proyek`, `Fondasi dan urutan kerja`?**
  _High betweenness centrality (0.117) - this node is a cross-community bridge._
- **Why does `Progres Blood Workspace Shell` connect `Aturan dan panduan proyek` to `Preferensi dan pemulihan`, `Kelayakan native S01`, `Integrasi dan aksi`, `Ketahanan dan penerimaan`, `Kontrak dan sesi aplikasi`, `Siklus jendela dan shell`, `Fondasi dan urutan kerja`, `Estimasi dan jadwal`?**
  _High betweenness centrality (0.116) - this node is a cross-community bridge._
- **What connects `AC-26 Aksesibilitas`, `t0`, `tVisible` to the rest of the system?**
  _22 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Preferensi dan pemulihan` be split into smaller, more focused modules?**
  _Cohesion score 0.10975609756097561 - nodes in this community are weakly interconnected._
- **Should `Kelayakan native S01` be split into smaller, more focused modules?**
  _Cohesion score 0.11605937921727395 - nodes in this community are weakly interconnected._
- **Should `Integrasi dan aksi` be split into smaller, more focused modules?**
  _Cohesion score 0.12834224598930483 - nodes in this community are weakly interconnected._