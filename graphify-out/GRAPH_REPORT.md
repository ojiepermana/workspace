# Graph Report - workspace  (2027-01-01)

## Corpus Check
- 83 files · ~89,864 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 627 nodes · 2384 edges · 17 communities (16 shown, 1 thin omitted)
- Extraction: 94% EXTRACTED · 6% INFERRED · 0% AMBIGUOUS · INFERRED: 144 edges (avg confidence: 0.94)
- Token cost: unavailable in Codex session

## Graph Freshness
- Built from commit: `2a3d346f`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- Bukti kelayakan S01 dan RC1
- Pengujian profil aplikasi
- Profil dan bootstrap native
- Jendela dan kontrol host
- Stabilitas, aksesibilitas dan keputusan rilis
- Estimasi dan jalur kritis
- G00b · Matriks host terinteg · 0005. Siklus jendela tunggal
- Pengujian profil aplikasi
- Pertimbangan 0009. Preferens · Validasi sebelum commit penu
- PRD v1.1 Blood Workspace She · Navigator
- Kelulusan probe G00a dan serah terima S01
- Koordinasi Gelombang 01
- Aturan Blood Workspace Shell · Commit lokal dengan Graphify
- Skrip pengujian tanpa layar
- 0015. Diagnostik lokal dan k · 0014. Pemulihan sumber dan s
- RC3 · Backup terkonfirmasi d · Preferences
- Skrip build

## God Nodes (most connected - your core abstractions)
1. `S01 · Bukti kelayakan native` - 66 edges
2. `Keterlacakan persyaratan Blood Workspace Shell` - 58 edges
3. `PRD v1.1 Blood Workspace Shell` - 57 edges
4. `Progres Blood Workspace Shell` - 57 edges
5. `Timeline development Blood Workspace Shell` - 50 edges
6. `0004. Kontrak domain dan kepemilikan state` - 46 edges
7. `Urutan development Blood Workspace Shell` - 43 edges
8. `Rencana tujuh gelombang Blood Workspace Shell v1` - 43 edges
9. `Shell` - 34 edges
10. `Shell.update` - 34 edges

## Surprising Connections (you probably didn't know these)
- `Pembandingan enam penanda UUID dengan salinan profil sebelum dan sesudah peluncuran` --semantically_similar_to--> `Inisialisasi penanda sekali per profil`  [INFERRED] [semantically similar]
  plan/development-waves/S02/test-report.md → app/smoke.sh
- `Home → AddApps → Home` --semantically_similar_to--> `Destination`  [INFERRED] [semantically similar]
  docs/specs/0007-empty-home.md → plan/workpaces.md
- `Snapshot kosong R` --semantically_similar_to--> `AppSnapshot`  [INFERRED] [semantically similar]
  docs/specs/0007-empty-home.md → plan/workpaces.md
- `Sebelas kontrol negatif ditolak dengan exit 1 dan diagnosis yang sesuai` --conceptually_related_to--> `expect_rejection()`  [INFERRED]
  plan/development-waves/S03/development-report.md → app/tests/check_controls.sh
- `check_controls.sh script` --conceptually_related_to--> `BUG-001 · Efek penyiapan profil sebelum jendela`  [INFERRED]
  app/tests/check_controls.sh → plan/development-waves/S03/bugs/BUG-001.md

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Sesi gelombang dari pemulihan hingga verifikasi SHA remote** — plan_workflow_prompts_protokol_parent, plan_workflow_prompts_blood_workspace_waves_json, plan_workflow_prompts_aturan_sesi_gelombang, plan_workflow_prompts_worker_teknis, plan_workflow_prompts_commit_setiap_hasil_nyata, plan_workflow_prompts_serahkan_bukti [EXTRACTED 1.00]
- **Dua titik masuk memakai bootstrap dan profil bersama** — app_release_main_main, app_test_main_main, app_core_bootstrap_launch, app_core_bootstrap_startup_profile, app_core_profile_profile_for, app_core_profile_prepare, app_core_window_show_window [EXTRACTED 1.00]
- **Siklus pembacaan snapshot** — app_core_source_sourcestate_request, app_core_source_readresult, app_core_source_sourcestate_receive, app_core_source_readdecision [EXTRACTED 1.00]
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
- **G01b · Review kedua, uji independen dan penutupan S03** — plan_development_waves_s03_review_report_review_02, plan_development_waves_s03_test_report_document, plan_development_waves_s03_final_report_document [EXTRACTED 1.00]
- **Profil kinerja rilis** — docs_specs_0017_release_validation_verify_startup_r, docs_specs_0017_release_validation_verify_cpu_idle_r, docs_specs_0017_release_validation_verify_memori_idle_r [EXTRACTED 1.00]
- **Batas atas waktu respons max(tVisible, tAccepted) − t0** — docs_specs_0017_release_validation_verify_t0, docs_specs_0017_release_validation_verify_tvisible, docs_specs_0017_release_validation_verify_taccepted [EXTRACTED 1.00]
- **Identitas fokus kontrol sesi dan ikon** — docs_specs_0004_shell_domain_contracts_index_sessionid, docs_specs_0004_shell_domain_contracts_index_focuskey, docs_specs_0004_shell_domain_contracts_index_appid, docs_specs_0004_shell_domain_contracts_index_generation [EXTRACTED 1.00]

## Communities (17 total, 1 thin omitted)

### Community 0 - "Bukti kelayakan S01 dan RC1"
Cohesion: 0.06
Nodes (131): S01 Kelayakan teknis Blood Native UI, Catatan bukti per tindakan dan versi, S01 · Satu sesi validasi native, Dua jalur peluncuran untuk observasi dan RC1 ketat, Penutupan host · Input aman saat tersembunyi dan siklus daya alami, Pemeriksaan awal satu probe S01, Serah terima bukti per PID dan konfigurasi, Titik henti S16 · Bukti kurang menahan G00b, G09c dan S17 (+123 more)

### Community 1 - "Pengujian profil aplikasi"
Cohesion: 0.05
Nodes (110): Bundle Workspace, Konvensi Blood dan urutan check, test, build, Pembaruan daftar izin berdasarkan bukti G00a, DEVELOPER_DIR, build.sh script, build(), DEVELOPER_DIR, LC_ALL (+102 more)

### Community 2 - "Profil dan bootstrap native"
Cohesion: 0.09
Nodes (103): Destination, Entry, FocusKey, HomeState, IconBinding, Navigation, Navigator, Overlay (+95 more)

### Community 3 - "Jendela dan kontrol host"
Cohesion: 0.07
Nodes (51): S11 Snapshot AppSource dan MiniDock dinamis, S12 Sesi generik dan bukti AC-11, S13 Komposisi tampilan kontekstual, SourceState, Satu dokumen berversi dengan penulis tunggal., Satu dokumen berversi dengan penulis tunggal, 0011. Snapshot AppSource dan MiniDock dinamis, Keputusan satu respons (+43 more)

### Community 4 - "Stabilitas, aksesibilitas dan keputusan rilis"
Cohesion: 0.12
Nodes (37): Ketahanan dan penerimaan, S16 Stabilitas sesi dan aksesibilitas, S17 Validasi rilis mandiri, G00b · Matriks host terintegrasi S16, AC-23 Stabilitas dua sesi, AC-24 Pelepasan seluruh sesi, AC-26 Aksesibilitas, Alternatif Pengamatan proses dan pengujian manual saja (+29 more)

### Community 5 - "Estimasi dan jalur kritis"
Cohesion: 0.22
Nodes (31): Fondasi teknis dan kontrak, Scope: Blood Workspace Shell, Shell luring macOS Apple Silicon, Fondasi · tiga scope selesai dan satu in-progress, Tracer Bullet, Workflow Beta dan GA, Integrasi internal, Preferensi dan pemulihan (+23 more)

### Community 6 - "G00b · Matriks host terinteg · 0005. Siklus jendela tunggal"
Cohesion: 0.11
Nodes (30): S06 Token visual dan kontrol dasar, S07 Beranda kosong dan Tambah Aplikasi, S08 Navigasi, menu dan fokus, V5 Perutean menu, V6 VoiceOver dan Reduce Motion, Izin input jendela, 0006. Token visual dan kontrol dasar, Fokus terlihat (+22 more)

### Community 7 - "Pengujian profil aplikasi"
Cohesion: 0.17
Nodes (29): Primary, app_id, AppDescriptor, AppId, AppSnapshot, canonical, Health, icon_key (+21 more)

### Community 8 - "Pertimbangan 0009. Preferens · Validasi sebelum commit penu"
Cohesion: 0.20
Nodes (22): S10 Pemulihan jendela dan keluar aman, S15 Diagnostik lokal dan kegagalan simpan, S05 Siklus jendela tunggal, Verifikasi 0001, G00a · Bukti minimum S01, V1 Bundle arm64 luring, V2 Identitas jendela, V3 Penundaan keluar (+14 more)

### Community 9 - "PRD v1.1 Blood Workspace She · Navigator"
Cohesion: 0.16
Nodes (16): Runner dengan kebijakan eksplisit, Alasan 0001. Kelayakan teknis Blood Native UI, Loop langsung melalui ui.Window, Runner dengan kebijakan eksplisit, Alasan 0002. Fondasi proyek dan bundle, Satu titik masuk dengan pemilihan sumber saat kompilasi, Alternatif Berkas terpisah per kelompok, Pertimbangan 0009. Preferensi lokal dan perlindungan berkas (+8 more)

### Community 10 - "Kelulusan probe G00a dan serah terima S01"
Cohesion: 0.15
Nodes (14): S01 selesai untuk bagian teknis AC-01, AC-10, AC-20 dan AC-22, Spesifikasi 0001 diterima untuk jalur host sementara, Serah terima S01 · Gelombang 01, G00a lulus untuk probe arm64 dengan Blood UI Runner sementara, Klik Dock menurut operator, S16 T5 wajib mengulang V1–V6 dan RC1 pada produk sebelum G09c dan S17, V5 gagal pada susunan menu, V6 parsial pada keyboard dan AX (+6 more)

### Community 11 - "Koordinasi Gelombang 01"
Cohesion: 0.35
Nodes (12): Jalur kritis teknis, Cadangan lingkungan dan bukti, Conservative · 794 jam aktif, batas hari 139, Dampak enam keputusan review pada estimasi Realistic, G00a · Dasar build sementara pada hari ke-5 Realistic, Jalur kritis S01 hingga S17 · 456 jam pada Realistic, Satu pengembang, 30 jam per minggu, Optimistic · 453 jam aktif, batas hari 78 (+4 more)

### Community 12 - "Aturan Blood Workspace Shell · Commit lokal dengan Graphify"
Cohesion: 0.27
Nodes (10): Blood UI untuk seluruh tampilan native, Bloodlang, Aturan Blood Workspace Shell, File graph portabel dalam commit yang sama, Pembaruan Graphify sebelum commit, Komponen khusus dari primitif Blood UI, Blood Native UI pada Mac arm64, Commit lokal dengan Graphify dan trailer tugas (+2 more)

### Community 13 - "Skrip pengujian tanpa layar"
Cohesion: 0.24
Nodes (7): BLOOD_NO_VERDICT_CACHE, headless.sh script, check_trace(), S01_PROFILE, rc1.sh script, challenge(), trace_tests.sh script

### Community 14 - "0015. Diagnostik lokal dan k · 0014. Pemulihan sumber dan s"
Cohesion: 0.38
Nodes (7): S14 Pemulihan sumber dan sesi, Alternatif Pembatalan pekerjaan pada sumber, 0014. Pemulihan sumber dan sesi, Alternatif Laporan lokal saat diminta, 0015. Diagnostik lokal dan kegagalan simpan, Pesan bertipe dengan log lokal terbatas, Gelombang 6 · Ketahanan dan aksesibilitas · 126 jam · G00b lalu G09c

### Community 15 - "RC3 · Backup terkonfirmasi d · Preferences"
Cohesion: 0.47
Nodes (6): Finalisasi penyimpanan preferensi, preferences.json, preferences.pending, RC3 · Backup terkonfirmasi dan retry lintas proses, SyncDir, Preferences

## Knowledge Gaps
- **39 isolated node(s):** `ensure_directory · Periksa direktori dengan lstat`, `Mach-O minOS 15.0 dan SDK 27.3`, `R dan U · 5/5 tes per target dan SHA256 identik antarlokasi`, `Konteks aplikasi melalui AGENTS.md`, `Klik Dock menurut operator` (+34 more)
  These have ≤1 connection - possible missing edges or undocumented components.
- **1 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `0004. Kontrak domain dan kepemilikan state` connect `Profil dan bootstrap native` to `Pengujian profil aplikasi`, `Jendela dan kontrol host`, `Estimasi dan jalur kritis`, `G00b · Matriks host terinteg · 0005. Siklus jendela tunggal`, `Pengujian profil aplikasi`, `Pertimbangan 0009. Preferens · Validasi sebelum commit penu`, `PRD v1.1 Blood Workspace She · Navigator`, `RC3 · Backup terkonfirmasi d · Preferences`?**
  _High betweenness centrality (0.189) - this node is a cross-community bridge._
- **Why does `S01 · Bukti kelayakan native` connect `Bukti kelayakan S01 dan RC1` to `Pertimbangan 0009. Preferens · Validasi sebelum commit penu`, `Estimasi dan jalur kritis`?**
  _High betweenness centrality (0.151) - this node is a cross-community bridge._
- **Why does `Keterlacakan persyaratan Blood Workspace Shell` connect `Estimasi dan jalur kritis` to `Bukti kelayakan S01 dan RC1`, `Pengujian profil aplikasi`, `Profil dan bootstrap native`, `Jendela dan kontrol host`, `Stabilitas, aksesibilitas dan keputusan rilis`, `G00b · Matriks host terinteg · 0005. Siklus jendela tunggal`, `Pertimbangan 0009. Preferens · Validasi sebelum commit penu`, `PRD v1.1 Blood Workspace She · Navigator`, `0015. Diagnostik lokal dan k · 0014. Pemulihan sumber dan s`?**
  _High betweenness centrality (0.127) - this node is a cross-community bridge._
- **What connects `ensure_directory · Periksa direktori dengan lstat`, `Mach-O minOS 15.0 dan SDK 27.3`, `R dan U · 5/5 tes per target dan SHA256 identik antarlokasi` to the rest of the system?**
  _39 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Bukti kelayakan S01 dan RC1` be split into smaller, more focused modules?**
  _Cohesion score 0.055079271873165005 - nodes in this community are weakly interconnected._
- **Should `Pengujian profil aplikasi` be split into smaller, more focused modules?**
  _Cohesion score 0.05082458770614692 - nodes in this community are weakly interconnected._
- **Should `Profil dan bootstrap native` be split into smaller, more focused modules?**
  _Cohesion score 0.08756900818579859 - nodes in this community are weakly interconnected._
