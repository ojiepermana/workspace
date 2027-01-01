# Graph Report - workspace  (2027-01-01)

## Corpus Check
- 91 files · ~97,030 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 663 nodes · 2741 edges · 17 communities (16 shown, 1 thin omitted)
- Extraction: 89% EXTRACTED · 11% INFERRED · 0% AMBIGUOUS · INFERRED: 290 edges (avg confidence: 0.94)
- Token cost: unavailable in Codex session

## Graph Freshness
- Built from commit: `77056b60`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- Profil dan bootstrap native
- Bukti kelayakan S01 dan RC1
- Pengujian profil aplikasi
- Jendela dan kontrol host
- G00b · Matriks host terinteg · 0005. Siklus jendela tunggal
- Keterlacakan persyaratan Blo · 28 skenario penerimaan
- Pengujian profil aplikasi
- Alasan 0008. Navigasi, menu  · Satu Navigator dan satu peru
- Stabilitas, aksesibilitas dan keputusan rilis
- G00b · V1–V6 pada produk, ke · 0016. Stabilitas sesi dan ak
- Progres Blood Workspace Shel · Scope: Blood Workspace Shell
- Aturan Blood Workspace Shell · Commit lokal dengan Graphify
- Verifikasi 0017 · 0017. Validasi rilis mandiri
- Koordinasi Gelombang 01
- Kelulusan probe G00a dan serah terima S01
- Skrip pengujian tanpa layar
- Skrip build

## God Nodes (most connected - your core abstractions)
1. `S01 · Bukti kelayakan native` - 66 edges
2. `Keterlacakan persyaratan Blood Workspace Shell` - 60 edges
3. `Progres Blood Workspace Shell` - 59 edges
4. `PRD v1.1 Blood Workspace Shell` - 57 edges
5. `0004. Kontrak domain dan kepemilikan state · Accepted` - 53 edges
6. `Timeline development Blood Workspace Shell` - 51 edges
7. `PASS G02 · Pengujian independen S04 · 36/36 pada R dan U di dua lokasi` - 50 edges
8. `Shell` - 48 edges
9. `Shell.update` - 47 edges
10. `Urutan development Blood Workspace Shell` - 43 edges

## Surprising Connections (you probably didn't know these)
- `Pembandingan enam penanda UUID dengan salinan profil sebelum dan sesudah peluncuran` --semantically_similar_to--> `Inisialisasi penanda sekali per profil`  [INFERRED] [semantically similar]
  plan/development-waves/S02/test-report.md → app/smoke.sh
- `Snapshot kosong R` --semantically_similar_to--> `AppSnapshot`  [INFERRED] [semantically similar]
  docs/specs/0007-empty-home.md → plan/workpaces.md
- `Home → AddApps → Home` --semantically_similar_to--> `Destination`  [INFERRED] [semantically similar]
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
- **Regresi BUG-003 · Klik Kembali dari panel lama menutup panel pengganti** — plan_development_waves_s04_bugs_bug_003_document, app_tests_sessions_tests_ac_17_ac_19_back_and_panel_focus_belong_to_one_presentation_even_across_a_reopen, app_tests_sessions_tests_ac_07_ac_17_ac_19_local_settings_actions_survive_loss_of_the_origin_but_require_the_visible_panel, app_core_navigation_shell_owns_panel [INFERRED 0.95]
- **Regresi BUG-005 · Kehilangan tujuan aktif menimpa fokus rel** — plan_development_waves_s04_bugs_bug_005_document, app_tests_sessions_tests_ac_06_ac_07_ac_18_removal_of_the_active_app_preserves_dock_focus_or_its_old_neighbor, app_tests_sessions_tests_ac_07_ac_18_loss_of_content_uses_home_fallback_while_the_empty_dock_keeps_its_own_focus, app_core_navigation_shell_reconcile [INFERRED 0.95]

## Communities (17 total, 1 thin omitted)

### Community 0 - "Profil dan bootstrap native"
Cohesion: 0.10
Nodes (121): Destination, Entry, FocusKey, HomeState, IconBinding, Navigation, Navigator, Overlay (+113 more)

### Community 1 - "Bukti kelayakan S01 dan RC1"
Cohesion: 0.06
Nodes (118): S01 Kelayakan teknis Blood Native UI, Catatan bukti per tindakan dan versi, S01 · Satu sesi validasi native, Dua jalur peluncuran untuk observasi dan RC1 ketat, Penutupan host · Input aman saat tersembunyi dan siklus daya alami, Pemeriksaan awal satu probe S01, Serah terima bukti per PID dan konfigurasi, Titik henti S16 · Bukti kurang menahan G00b, G09c dan S17 (+110 more)

### Community 2 - "Pengujian profil aplikasi"
Cohesion: 0.05
Nodes (111): Bundle Workspace, Konvensi Blood dan urutan check, test, build, Pembaruan daftar izin berdasarkan bukti G00a, DEVELOPER_DIR, build.sh script, build(), DEVELOPER_DIR, LC_ALL (+103 more)

### Community 3 - "Jendela dan kontrol host"
Cohesion: 0.07
Nodes (51): AppId, 0004. Kontrak domain dan kepemilikan state · Accepted, Entry, FocusKey, generation, mountSeq, RC2 · Masa berlaku intent dan aksi, SessionId (+43 more)

### Community 4 - "G00b · Matriks host terinteg · 0005. Siklus jendela tunggal"
Cohesion: 0.14
Nodes (36): S09 Preferensi lokal dan perlindungan berkas, S10 Pemulihan jendela dan keluar aman, S15 Diagnostik lokal dan kegagalan simpan, S05 Siklus jendela tunggal, 0001. Kelayakan teknis Blood Native UI, Runner dengan kebijakan eksplisit, Alasan 0001. Kelayakan teknis Blood Native UI, Loop langsung melalui ui.Window (+28 more)

### Community 5 - "Keterlacakan persyaratan Blo · 28 skenario penerimaan"
Cohesion: 0.18
Nodes (28): Integrasi internal, S11 Snapshot AppSource dan MiniDock dinamis, S12 Sesi generik dan bukti AC-11, S13 Komposisi tampilan kontekstual, S14 Pemulihan sumber dan sesi, 0011. Snapshot AppSource dan MiniDock dinamis, Keputusan satu respons, RC4 · Pemicu pembacaan dalam proses (+20 more)

### Community 6 - "Pengujian profil aplikasi"
Cohesion: 0.20
Nodes (26): Primary, app_id, AppDescriptor, AppId, AppSnapshot, canonical, Health, icon_key (+18 more)

### Community 7 - "Alasan 0008. Navigasi, menu  · Satu Navigator dan satu peru"
Cohesion: 0.14
Nodes (25): S06 Token visual dan kontrol dasar, S07 Beranda kosong dan Tambah Aplikasi, S08 Navigasi, menu dan fokus, V5 Perutean menu, V6 VoiceOver dan Reduce Motion, Izin input jendela, 0006. Token visual dan kontrol dasar, Fokus terlihat (+17 more)

### Community 8 - "Stabilitas, aksesibilitas dan keputusan rilis"
Cohesion: 0.13
Nodes (24): Home → AddApps → Home, Finalisasi penyimpanan preferensi, preferences.json, preferences.pending, RC3 · Backup terkonfirmasi dan retry lintas proses, SyncDir, 0017. Validasi rilis mandiri, G10 Regresi 28 AC (+16 more)

### Community 9 - "G00b · V1–V6 pada produk, ke · 0016. Stabilitas sesi dan ak"
Cohesion: 0.17
Nodes (23): S16 Stabilitas sesi dan aksesibilitas, S17 Validasi rilis mandiri, AC-23 Stabilitas dua sesi, AC-24 Pelepasan seluruh sesi, AC-26 Aksesibilitas, Alternatif Pengamatan proses dan pengujian manual saja, 0016. Stabilitas sesi dan aksesibilitas, Jejak siklus deterministik dan pengujian perangkat (+15 more)

### Community 10 - "Progres Blood Workspace Shel · Scope: Blood Workspace Shell"
Cohesion: 0.23
Nodes (20): Scope: Blood Workspace Shell, Shell luring macOS Apple Silicon, Fondasi · empat scope selesai, Tracer Bullet, Workflow Beta dan GA, Preferensi dan pemulihan, Ketahanan dan penerimaan, Jendela dan alur shell (+12 more)

### Community 11 - "Aturan Blood Workspace Shell · Commit lokal dengan Graphify"
Cohesion: 0.19
Nodes (17): Blood UI untuk seluruh tampilan native, Bloodlang, Aturan Blood Workspace Shell, File graph portabel dalam commit yang sama, Pembaruan Graphify sebelum commit, Komponen khusus dari primitif Blood UI, Blood Native UI pada Mac arm64, Leader gelombang · state scope, worker dan commit lokal (+9 more)

### Community 12 - "Verifikasi 0017 · 0017. Validasi rilis mandiri"
Cohesion: 0.32
Nodes (16): RC3 · Perlindungan backup saat SyncDir gagal lintas proses, RC5 · Kalibrasi pengamatan jaringan AC-02 per PID, AC-20 · Gagal simpan, retry dan keputusan keluar, AC-22 · Satu jendela dan pelepasan sesi sekali per jalur keluar, Bukti awal S01 untuk AC-20 dan AC-22, Bukti host bertahap · Probe, uji lokal dan produk terintegrasi, G01b · Kontrol graf, profil dan paket, Bukti G00a pada probe, seluruh penerimaan produk R dan U masih terbuka (+8 more)

### Community 13 - "Koordinasi Gelombang 01"
Cohesion: 0.33
Nodes (15): Jalur kritis teknis, Cadangan lingkungan dan bukti, Conservative · 794 jam aktif, batas hari 139, Dampak enam keputusan review pada estimasi Realistic, Timeline development Blood Workspace Shell, G00a · Dasar build sementara pada hari ke-5 Realistic, Jalur kritis S01 hingga S17 · 456 jam pada Realistic, DEV01 · Tambahan historis enam jam pengujian S01 (+7 more)

### Community 14 - "Kelulusan probe G00a dan serah terima S01"
Cohesion: 0.15
Nodes (14): S01 selesai untuk bagian teknis AC-01, AC-10, AC-20 dan AC-22, Spesifikasi 0001 diterima untuk jalur host sementara, Serah terima S01 · Gelombang 01, G00a lulus untuk probe arm64 dengan Blood UI Runner sementara, Klik Dock menurut operator, S16 T5 wajib mengulang V1–V6 dan RC1 pada produk sebelum G09c dan S17, V5 gagal pada susunan menu, V6 parsial pada keyboard dan AX (+6 more)

### Community 15 - "Skrip pengujian tanpa layar"
Cohesion: 0.24
Nodes (7): BLOOD_NO_VERDICT_CACHE, headless.sh script, check_trace(), S01_PROFILE, rc1.sh script, challenge(), trace_tests.sh script

## Knowledge Gaps
- **39 isolated node(s):** `ensure_directory · Periksa direktori dengan lstat`, `Mach-O minOS 15.0 dan SDK 27.3`, `R dan U · 5/5 tes per target dan SHA256 identik antarlokasi`, `Konteks aplikasi melalui AGENTS.md`, `Shell` (+34 more)
  These have ≤1 connection - possible missing edges or undocumented components.
- **1 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `0004. Kontrak domain dan kepemilikan state · Accepted` connect `Jendela dan kontrol host` to `Profil dan bootstrap native`, `Pengujian profil aplikasi`, `G00b · Matriks host terinteg · 0005. Siklus jendela tunggal`, `Keterlacakan persyaratan Blo · 28 skenario penerimaan`, `Pengujian profil aplikasi`, `Alasan 0008. Navigasi, menu  · Satu Navigator dan satu peru`, `Progres Blood Workspace Shel · Scope: Blood Workspace Shell`, `Verifikasi 0017 · 0017. Validasi rilis mandiri`, `Koordinasi Gelombang 01`?**
  _High betweenness centrality (0.181) - this node is a cross-community bridge._
- **Why does `S01 · Bukti kelayakan native` connect `Bukti kelayakan S01 dan RC1` to `Pengujian profil aplikasi`, `G00b · Matriks host terinteg · 0005. Siklus jendela tunggal`, `Progres Blood Workspace Shel · Scope: Blood Workspace Shell`, `Aturan Blood Workspace Shell · Commit lokal dengan Graphify`, `Verifikasi 0017 · 0017. Validasi rilis mandiri`, `Koordinasi Gelombang 01`?**
  _High betweenness centrality (0.145) - this node is a cross-community bridge._
- **Why does `Keterlacakan persyaratan Blood Workspace Shell` connect `Verifikasi 0017 · 0017. Validasi rilis mandiri` to `Profil dan bootstrap native`, `Bukti kelayakan S01 dan RC1`, `Pengujian profil aplikasi`, `Jendela dan kontrol host`, `G00b · Matriks host terinteg · 0005. Siklus jendela tunggal`, `Keterlacakan persyaratan Blo · 28 skenario penerimaan`, `Alasan 0008. Navigasi, menu  · Satu Navigator dan satu peru`, `Stabilitas, aksesibilitas dan keputusan rilis`, `G00b · V1–V6 pada produk, ke · 0016. Stabilitas sesi dan ak`, `Progres Blood Workspace Shel · Scope: Blood Workspace Shell`, `Aturan Blood Workspace Shell · Commit lokal dengan Graphify`, `Koordinasi Gelombang 01`?**
  _High betweenness centrality (0.126) - this node is a cross-community bridge._
- **Are the 8 inferred relationships involving `0004. Kontrak domain dan kepemilikan state · Accepted` (e.g. with `Shell.navigate` and `Shell.project`) actually correct?**
  _`0004. Kontrak domain dan kepemilikan state · Accepted` has 8 INFERRED edges - model-reasoned connections that need verification._
- **What connects `ensure_directory · Periksa direktori dengan lstat`, `Mach-O minOS 15.0 dan SDK 27.3`, `R dan U · 5/5 tes per target dan SHA256 identik antarlokasi` to the rest of the system?**
  _39 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Profil dan bootstrap native` be split into smaller, more focused modules?**
  _Cohesion score 0.09807162534435261 - nodes in this community are weakly interconnected._
- **Should `Bukti kelayakan S01 dan RC1` be split into smaller, more focused modules?**
  _Cohesion score 0.05794582065768506 - nodes in this community are weakly interconnected._
