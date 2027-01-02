# Graph Report - workspace  (2027-01-02)

## Corpus Check
- 8 files · ~121,137 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 1037 nodes · 4001 edges · 46 communities (26 shown, 20 thin omitted)
- Extraction: 94% EXTRACTED · 6% INFERRED · 0% AMBIGUOUS · INFERRED: 258 edges (avg confidence: 0.94)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- Profil dan bootstrap native
- Bukti kelayakan S01 dan RC1
- Pengujian profil aplikasi
- Aturan Blood Workspace Shell · Commit lokal dengan Graphify
- Siklus jendela tunggal
- Aturan Blood Workspace Shell · Commit lokal dengan Graphify
- Keterlacakan persyaratan Blo · 28 skenario penerimaan
- G00b · V1–V6 pada produk, ke · 0016. Stabilitas sesi dan ak
- Kontrol Blood UI
- Jejak RC5 Beranda
- Siklus jendela tunggal
- Profil dan bootstrap native
- Aturan Blood Workspace Shell · Commit lokal dengan Graphify
- Alasan 0008. Navigasi, menu  · Satu Navigator dan satu peru
- Keterlacakan persyaratan Blo · 28 skenario penerimaan
- Kontrol Blood UI
- Jejak RC5 Beranda
- Siklus jendela tunggal
- Jejak RC5 Beranda
- Alasan 0008. Navigasi, menu  · Satu Navigator dan satu peru
- Kontrol Blood UI
- Siklus jendela tunggal
- Siklus jendela tunggal
- Kelulusan probe G00a dan serah terima S01
- Aturan Blood Workspace Shell · Commit lokal dengan Graphify
- Skrip pengujian tanpa layar
- Skrip build
- Kontrol Blood UI
- Kontrol Blood UI
- Kontrol Blood UI
- Kontrol Blood UI
- Kontrol Blood UI
- Kontrol Blood UI
- Siklus jendela tunggal
- Siklus jendela tunggal
- Siklus jendela tunggal
- Siklus jendela tunggal
- Siklus jendela tunggal
- Preferensi lokal dan RC3
- Preferensi lokal dan RC3
- Preferensi lokal dan RC3
- Preferensi lokal dan RC3
- Preferensi lokal dan RC3
- Preferensi lokal dan RC3
- Preferensi lokal dan RC3
- Pengujian profil aplikasi

## God Nodes (most connected - your core abstractions)
1. `Progres Blood Workspace Shell` - 67 edges
2. `S01 · Bukti kelayakan native` - 66 edges
3. `Keterlacakan persyaratan Blood Workspace Shell` - 60 edges
4. `PRD v1.1 Blood Workspace Shell` - 57 edges
5. `Shell` - 56 edges
6. `Shell.update` - 55 edges
7. `Shell.project` - 54 edges
8. `0004. Kontrak domain dan kepemilikan state · Accepted` - 53 edges
9. `Timeline development Blood Workspace Shell` - 51 edges
10. `PASS G02 · Pengujian independen S04 · 36/36 pada R dan U di dua lokasi` - 50 edges

## Surprising Connections (you probably didn't know these)
- `Pembandingan enam penanda UUID dengan salinan profil sebelum dan sesudah peluncuran` --semantically_similar_to--> `Inisialisasi penanda sekali per profil`  [INFERRED] [semantically similar]
  plan/development-waves/S02/test-report.md → app/smoke.sh
- `Pengendali AX lokal · aktivasi dan pemulihan fokus` --semantically_similar_to--> `home_trip`  [INFERRED] [semantically similar]
  plan/development-waves/S07/network-traces.md → app/tests/home_tests.blood
- `Serah terima S04 · G02 lulus untuk kontrak tanpa jendela` --references--> `check.sh script`  [EXTRACTED]
  plan/development-waves/S04/final-report.md → app/check.sh
- `PASS G02 · Pengujian independen S04 · 36/36 pada R dan U di dua lokasi` --references--> `check.sh script`  [EXTRACTED]
  plan/development-waves/S04/test-report.md → app/check.sh
- `Home → AddApps → Home` --semantically_similar_to--> `Destination`  [INFERRED] [semantically similar]
  docs/specs/0007-empty-home.md → plan/workpaces.md

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Sesi gelombang dari pemulihan hingga verifikasi SHA remote** — plan_workflow_prompts_protokol_parent, plan_workflow_prompts_blood_workspace_waves_json, plan_workflow_prompts_aturan_sesi_gelombang, plan_workflow_prompts_worker_teknis, plan_workflow_prompts_commit_setiap_hasil_nyata, plan_workflow_prompts_serahkan_bukti [EXTRACTED 1.00]
- **Dua titik masuk memakai bootstrap dan profil bersama** — app_release_main_main, app_test_main_main, app_core_bootstrap_launch, app_core_bootstrap_startup_profile, app_core_profile_profile_for, app_core_profile_prepare, app_core_window_show_window [EXTRACTED 1.00]
- **Siklus pembacaan snapshot** — app_core_source_sourcestate_request, app_core_source_readresult, app_core_source_sourcestate_receive, app_core_source_readdecision [EXTRACTED 1.00]
- **Matriks native V1–V6 pada G00b** — docs_specs_0001_technical_feasibility_verify_v1_bundle_arm64_luring, docs_specs_0001_technical_feasibility_verify_v2_identitas_jendela, docs_specs_0001_technical_feasibility_verify_v3_penundaan_keluar, docs_specs_0001_technical_feasibility_verify_v4_geometri_layar, docs_specs_0001_technical_feasibility_verify_v5_perutean_menu, docs_specs_0001_technical_feasibility_verify_v6_voiceover_dan_reduce_motion [EXTRACTED 1.00]
- **Siklus RC3 dari cadangan hingga restart** — docs_specs_0009_local_preferences_index_preferences_pending, docs_specs_0009_local_preferences_index_preferences_json, docs_specs_0009_local_preferences_index_syncdir, docs_specs_0009_local_preferences_index_finalisasi_penyimpanan_preferensi, docs_specs_0009_local_preferences_index_pemulihan_setelah_restart [EXTRACTED 1.00]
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
- **S06 · Verifikasi terpadu T1, T2 dan T3** — plan_development_waves_s06_development_report_t1, plan_development_waves_s06_development_report_t2, plan_development_waves_s06_development_report_t3 [EXTRACTED 1.00]
- **R dan U · fokus sakelar, kembali ke roda gigi dan pembukaan ulang lewat Cmd+,** — plan_development_waves_s08_development_report_pengaturan_r, plan_development_waves_s08_development_report_pengaturan_u, plan_development_waves_s08_development_report_fokus_ax [EXTRACTED 1.00]
- **Urutan lokal Gelombang 03 dari G03 hingga G05** — plan_development_waves_s05_final_report_document, plan_development_waves_s06_final_report_document, plan_development_waves_s07_final_report_document, plan_development_waves_s08_final_report_document [EXTRACTED 1.00]
- **Verifikasi RC3 dengan interleaving dua proses** — plan_development_waves_s09_bugs_bug_001_shared_lock, plan_development_waves_s09_bugs_bug_001_finalsync, plan_development_waves_s09_bugs_bug_001_probe [EXTRACTED 1.00]
- **Pengarsipan sekali per generasi dengan perlindungan saat gagal** — plan_development_waves_s09_bugs_bug_002_arsip_per_generasi, plan_development_waves_s09_bugs_bug_002_proteksi_arsip, plan_development_waves_s09_bugs_bug_002_regresi_arsip [EXTRACTED 1.00]
- **Penutupan G06a dengan bukti implementasi, review dan pengujian** — plan_development_waves_s09_final_report_document, plan_development_waves_s09_development_report_document, plan_development_waves_s09_review_report_document, plan_development_waves_s09_test_report_document [EXTRACTED 1.00]
- **Profil kinerja rilis** — docs_specs_0017_release_validation_verify_startup_r, docs_specs_0017_release_validation_verify_cpu_idle_r, docs_specs_0017_release_validation_verify_memori_idle_r [EXTRACTED 1.00]
- **Batas atas waktu respons max(tVisible, tAccepted) − t0** — docs_specs_0017_release_validation_verify_t0, docs_specs_0017_release_validation_verify_tvisible, docs_specs_0017_release_validation_verify_taccepted [EXTRACTED 1.00]
- **Identitas fokus kontrol sesi dan ikon** — docs_specs_0004_shell_domain_contracts_index_sessionid, docs_specs_0004_shell_domain_contracts_index_focuskey, docs_specs_0004_shell_domain_contracts_index_appid, docs_specs_0004_shell_domain_contracts_index_generation [EXTRACTED 1.00]
- **Regresi BUG-003 · Klik Kembali dari panel lama menutup panel pengganti** — plan_development_waves_s04_bugs_bug_003_document, app_tests_sessions_tests_ac_17_ac_19_back_and_panel_focus_belong_to_one_presentation_even_across_a_reopen, app_tests_sessions_tests_ac_07_ac_17_ac_19_local_settings_actions_survive_loss_of_the_origin_but_require_the_visible_panel, app_core_navigation_shell_owns_panel [INFERRED 0.95]
- **Regresi BUG-005 · Kehilangan tujuan aktif menimpa fokus rel** — plan_development_waves_s04_bugs_bug_005_document, app_tests_sessions_tests_ac_06_ac_07_ac_18_removal_of_the_active_app_preserves_dock_focus_or_its_old_neighbor, app_tests_sessions_tests_ac_07_ac_18_loss_of_content_uses_home_fallback_while_the_empty_dock_keeps_its_own_focus, app_core_navigation_shell_reconcile [INFERRED 0.95]

## Communities (46 total, 20 thin omitted)

### Community 0 - "Profil dan bootstrap native"
Cohesion: 0.07
Nodes (145): activate_icon, Activation, IconEvent, READY_DETAIL, Destination, Entry, FocusKey, HomeState (+137 more)

### Community 1 - "Bukti kelayakan S01 dan RC1"
Cohesion: 0.06
Nodes (126): S01 Kelayakan teknis Blood Native UI, Catatan bukti per tindakan dan versi, S01 · Satu sesi validasi native, Dua jalur peluncuran untuk observasi dan RC1 ketat, Penutupan host · Input aman saat tersembunyi dan siklus daya alami, Pemeriksaan awal satu probe S01, Serah terima bukti per PID dan konfigurasi, Titik henti S16 · Bukti kurang menahan G00b, G09c dan S17 (+118 more)

### Community 2 - "Pengujian profil aplikasi"
Cohesion: 0.05
Nodes (103): Bundle Workspace, Konvensi Blood dan urutan check, test, build, Pembaruan daftar izin berdasarkan bukti G00a, DEVELOPER_DIR, DEVELOPER_DIR, LC_ALL, WORKSPACE_BUILD_ROOT, exclude() (+95 more)

### Community 3 - "Aturan Blood Workspace Shell · Commit lokal dengan Graphify"
Cohesion: 0.06
Nodes (79): commit_preferences, ensure_backup, load_disk, load_preferences, marker, preserve_original, publish_once, replace_target (+71 more)

### Community 4 - "Siklus jendela tunggal"
Cohesion: 0.10
Nodes (72): build.sh script, build(), check.sh script, ExitSource, FrameMode, Lifecycle, Lifecycle.attach, Lifecycle.begin_flush (+64 more)

### Community 5 - "Aturan Blood Workspace Shell · Commit lokal dengan Graphify"
Cohesion: 0.14
Nodes (40): Preferensi dan pemulihan, S09 Preferensi lokal dan perlindungan berkas, S10 Pemulihan jendela dan keluar aman, S15 Diagnostik lokal dan kegagalan simpan, V4 Geometri layar, 0009. Preferensi lokal dan perlindungan berkas, preferences.json, schemaVersion 1 · showStatusBar dan normalFrame opsional (+32 more)

### Community 6 - "Keterlacakan persyaratan Blo · 28 skenario penerimaan"
Cohesion: 0.12
Nodes (38): Integrasi internal, S11 Snapshot AppSource dan MiniDock dinamis, S12 Sesi generik dan bukti AC-11, S13 Komposisi tampilan kontekstual, S14 Pemulihan sumber dan sesi, SourceState, 0011. Snapshot AppSource dan MiniDock dinamis, Keputusan satu respons (+30 more)

### Community 7 - "G00b · V1–V6 pada produk, ke · 0016. Stabilitas sesi dan ak"
Cohesion: 0.12
Nodes (38): Ketahanan dan penerimaan, S16 Stabilitas sesi dan aksesibilitas, S17 Validasi rilis mandiri, G00b · Matriks host terintegrasi S16, AC-28 Pemulihan slot kontekstual, AC-23 Stabilitas dua sesi, AC-24 Pelepasan seluruh sesi, AC-26 Aksesibilitas (+30 more)

### Community 8 - "Kontrol Blood UI"
Cohesion: 0.13
Nodes (34): ICON, initial, rail_button, RAIL_W, TOOLBAR_H, XS, declare_window, brightness (+26 more)

### Community 9 - "Jejak RC5 Beranda"
Cohesion: 0.13
Nodes (31): Delapan jejak Tambah Aplikasi, Isolasi bundle, RC5 · Observasi jaringan AC-02, DEV14 · G04b lulus, 8/8 jejak RC5 dan 63/63 tes per profil, BUG-001 · Pemeriksa bundle menolak kalimat wajib Beranda, Pengembangan S07 · Beranda kosong dan Tambah Aplikasi, Observasi awal RC5 · percobaan saat layar terkunci dikeluarkan, Pengulangan RC5 · cakupan lokal G04b (+23 more)

### Community 10 - "Siklus jendela tunggal"
Cohesion: 0.17
Nodes (26): ADD_DETAIL, EMPTY_DETAIL, SM, STATUS_H, home_target, navigate_home, read_local, current_focus (+18 more)

### Community 11 - "Profil dan bootstrap native"
Cohesion: 0.20
Nodes (26): Primary, app_id, AppDescriptor, AppId, AppSnapshot, canonical, Health, icon_key (+18 more)

### Community 12 - "Aturan Blood Workspace Shell · Commit lokal dengan Graphify"
Cohesion: 0.17
Nodes (24): Fondasi teknis dan kontrak, Scope: Blood Workspace Shell, Shell luring macOS Apple Silicon, Tracer Bullet, Workflow Beta dan GA, 0001. Kelayakan teknis Blood Native UI, Runner dengan kebijakan eksplisit, Alasan 0001. Kelayakan teknis Blood Native UI (+16 more)

### Community 13 - "Alasan 0008. Navigasi, menu  · Satu Navigator dan satu peru"
Cohesion: 0.16
Nodes (24): Sembilan scope selesai, Jendela dan alur shell, S06 · Token visual dan kontrol dasar · done, S07 Beranda kosong dan Tambah Aplikasi, S08 · Navigasi, menu dan fokus · done, V5 Perutean menu, V6 VoiceOver dan Reduce Motion, 0007. Beranda kosong dan Tambah Aplikasi (+16 more)

### Community 14 - "Keterlacakan persyaratan Blo · 28 skenario penerimaan"
Cohesion: 0.13
Nodes (22): Home → AddApps → Home, Snapshot kosong R, Satu dokumen berversi dengan penulis tunggal., Alternatif Berkas terpisah per kelompok, Pertimbangan 0009. Preferensi lokal dan perlindungan berkas, Satu dokumen berversi dengan penulis tunggal, Validasi sebelum commit penuh., Alternatif Jurnal per perubahan dan rollback (+14 more)

### Community 15 - "Kontrol Blood UI"
Cohesion: 0.16
Nodes (21): button_style, count_label, LG, MD, on_focus, Palette, panel_title, primary_button (+13 more)

### Community 16 - "Jejak RC5 Beranda"
Cohesion: 0.12
Nodes (21): AC-02 AC-03 AC-17 AC-26 AC-28 gear menu and Cmd comma preserve first focus and one Escape, Fokus asal panel, Intent bersama, Pencabutan input tersembunyi, V5 gagal · empat menu tetap macOS dan snapshot lokal, Pengembangan S08 · Navigasi, menu dan fokus, Lima aksi Edit pada ui.TextField dengan ui.FakeShell, Enam sampel AX per profil · sakelar tetap mati dan fokus kembali ke roda gigi (+13 more)

### Community 17 - "Siklus jendela tunggal"
Cohesion: 0.27
Nodes (19): CommandEvent, CommandSource, dispatch_command, EditAccess, keyboard_event, menu_context, menu_event, MenuContext (+11 more)

### Community 18 - "Jejak RC5 Beranda"
Cohesion: 0.19
Nodes (19): G05 · Bukti lokal S08, DEV15 · G05 lulus lokal, V5 gagal pada pin G00a, Progres berdasarkan scope terverifikasi, BUG-001 · Satu hasil Edit dapat dikirim dua kali, Regresi Tempel · satu perubahan dan penolakan setelah fokus salah lalu pulih, Tempel ganda lewat menu dan keyboard serta penggunaan ulang setelah fokus pulih, CommandTarget tanpa Copy diganti Rejected sebelum validasi fokus, Perbaikan AC-19 setelah review01 · target Edit sekali pakai (+11 more)

### Community 19 - "Alasan 0008. Navigasi, menu  · Satu Navigator dan satu peru"
Cohesion: 0.19
Nodes (17): Blood UI untuk seluruh tampilan native, Bloodlang, Aturan Blood Workspace Shell, File graph portabel dalam commit yang sama, Pembaruan Graphify sebelum commit, Komponen khusus dari primitif Blood UI, Blood Native UI pada Mac arm64, Leader gelombang · state scope, worker dan commit lokal (+9 more)

### Community 20 - "Kontrol Blood UI"
Cohesion: 0.20
Nodes (16): Appearance, Appearance.colors, Appearance.motion, effective_min, MIN_H, MIN_W, rgb, read_host (+8 more)

### Community 21 - "Siklus jendela tunggal"
Cohesion: 0.19
Nodes (15): declare_item, MenuAdapter, MenuAdapter.refresh, shortcut, workspace_menu, WorkspaceCommand, command_label, EDIT_MENU (+7 more)

### Community 22 - "Siklus jendela tunggal"
Cohesion: 0.22
Nodes (14): CommandTarget, edit_code, edit_input, EditAccess.permits, EditOp, field_access, HostSignal, AC-19 AC-26 Edit on focused TextField uses one menu or keyboard delivery (+6 more)

### Community 23 - "Kelulusan probe G00a dan serah terima S01"
Cohesion: 0.15
Nodes (14): S01 selesai untuk bagian teknis AC-01, AC-10, AC-20 dan AC-22, Spesifikasi 0001 diterima untuk jalur host sementara, Serah terima S01 · Gelombang 01, G00a lulus untuk probe arm64 dengan Blood UI Runner sementara, Klik Dock menurut operator, S16 T5 wajib mengulang V1–V6 dan RC1 pada produk sebelum G09c dan S17, V5 gagal pada susunan menu, V6 parsial pada keyboard dan AX (+6 more)

### Community 24 - "Aturan Blood Workspace Shell · Commit lokal dengan Graphify"
Cohesion: 0.37
Nodes (14): Jalur kritis teknis, Cadangan lingkungan dan bukti, Conservative · 794 jam aktif, batas hari 139, Dampak enam keputusan review pada estimasi Realistic, Timeline development Blood Workspace Shell, G00a · Dasar build sementara pada hari ke-5 Realistic, Jalur kritis S01 hingga S17 · 456 jam pada Realistic, Satu pengembang, 30 jam per minggu (+6 more)

### Community 25 - "Skrip pengujian tanpa layar"
Cohesion: 0.24
Nodes (7): BLOOD_NO_VERDICT_CACHE, headless.sh script, check_trace(), S01_PROFILE, rc1.sh script, challenge(), trace_tests.sh script

## Knowledge Gaps
- **97 isolated node(s):** `ViewId`, `Tinjauan statis · 112 hash manifes dan 917 ID graf sebelum perbaikan`, `Review02 · 114 hash sumber, 928 simpul dan 3.764 sisi cocok`, `R · roda gigi, sakelar, Esc, Cmd+, dan Esc · PID 73022`, `U · roda gigi, sakelar, Kembali, Cmd+, dan Esc · PID 73076` (+92 more)
  These have ≤1 connection - possible missing edges or undocumented components.
- **20 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `0004. Kontrak domain dan kepemilikan state · Accepted` connect `Profil dan bootstrap native` to `Pengujian profil aplikasi`, `Siklus jendela tunggal`, `Aturan Blood Workspace Shell · Commit lokal dengan Graphify`, `Keterlacakan persyaratan Blo · 28 skenario penerimaan`, `Kontrol Blood UI`, `Profil dan bootstrap native`, `Aturan Blood Workspace Shell · Commit lokal dengan Graphify`, `Alasan 0008. Navigasi, menu  · Satu Navigator dan satu peru`, `Keterlacakan persyaratan Blo · 28 skenario penerimaan`, `Aturan Blood Workspace Shell · Commit lokal dengan Graphify`?**
  _High betweenness centrality (0.110) - this node is a cross-community bridge._
- **Why does `Tahap 06 · S09 lulus G06a, sembilan dari 17 scope selesai` connect `Siklus jendela tunggal` to `Profil dan bootstrap native`, `Bukti kelayakan S01 dan RC1`, `Pengujian profil aplikasi`, `Aturan Blood Workspace Shell · Commit lokal dengan Graphify`, `Aturan Blood Workspace Shell · Commit lokal dengan Graphify`, `Kontrol Blood UI`, `Jejak RC5 Beranda`, `Profil dan bootstrap native`, `Alasan 0008. Navigasi, menu  · Satu Navigator dan satu peru`, `Jejak RC5 Beranda`?**
  _High betweenness centrality (0.104) - this node is a cross-community bridge._
- **Why does `Progres Blood Workspace Shell` connect `Alasan 0008. Navigasi, menu  · Satu Navigator dan satu peru` to `Profil dan bootstrap native`, `Bukti kelayakan S01 dan RC1`, `Pengujian profil aplikasi`, `Siklus jendela tunggal`, `Aturan Blood Workspace Shell · Commit lokal dengan Graphify`, `Keterlacakan persyaratan Blo · 28 skenario penerimaan`, `G00b · V1–V6 pada produk, ke · 0016. Stabilitas sesi dan ak`, `Kontrol Blood UI`, `Jejak RC5 Beranda`, `Aturan Blood Workspace Shell · Commit lokal dengan Graphify`, `Keterlacakan persyaratan Blo · 28 skenario penerimaan`, `Jejak RC5 Beranda`, `Alasan 0008. Navigasi, menu  · Satu Navigator dan satu peru`, `Aturan Blood Workspace Shell · Commit lokal dengan Graphify`?**
  _High betweenness centrality (0.081) - this node is a cross-community bridge._
- **What connects `ViewId`, `Tinjauan statis · 112 hash manifes dan 917 ID graf sebelum perbaikan`, `Review02 · 114 hash sumber, 928 simpul dan 3.764 sisi cocok` to the rest of the system?**
  _97 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Profil dan bootstrap native` be split into smaller, more focused modules?**
  _Cohesion score 0.0739463601532567 - nodes in this community are weakly interconnected._
- **Should `Bukti kelayakan S01 dan RC1` be split into smaller, more focused modules?**
  _Cohesion score 0.05688888888888889 - nodes in this community are weakly interconnected._
- **Should `Pengujian profil aplikasi` be split into smaller, more focused modules?**
  _Cohesion score 0.05215766224940537 - nodes in this community are weakly interconnected._
