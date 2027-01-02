# Graph Report - workspace  (2027-01-02)

## Corpus Check
- 4 files · ~122,730 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 1084 nodes · 4090 edges · 57 communities (26 shown, 31 thin omitted)
- Extraction: 93% EXTRACTED · 7% INFERRED · 0% AMBIGUOUS · INFERRED: 266 edges (avg confidence: 0.94)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- Profil dan bootstrap native
- Bukti kelayakan S01 dan RC1
- Pengujian profil aplikasi
- Siklus jendela tunggal
- Jejak RC5 Beranda
- Siklus jendela tunggal
- Kontrol Blood UI
- Keterlacakan persyaratan Blo · 28 skenario penerimaan
- Alasan 0008. Navigasi, menu  · Satu Navigator dan satu peru
- G00b · V1–V6 pada produk, ke · 0016. Stabilitas sesi dan ak
- Keterlacakan persyaratan Blo · 28 skenario penerimaan
- Aturan Blood Workspace Shell · Commit lokal dengan Graphify
- Aturan Blood Workspace Shell · Commit lokal dengan Graphify
- Aturan Blood Workspace Shell · Commit lokal dengan Graphify
- Aturan Blood Workspace Shell · Commit lokal dengan Graphify
- Aturan Blood Workspace Shell · Commit lokal dengan Graphify
- Aturan Blood Workspace Shell · Commit lokal dengan Graphify
- Aturan Blood Workspace Shell · Commit lokal dengan Graphify
- Kelulusan probe G00a dan serah terima S01
- Aturan Blood Workspace Shell · Commit lokal dengan Graphify
- Alasan 0008. Navigasi, menu  · Satu Navigator dan satu peru
- G00b · V1–V6 pada produk, ke · 0016. Stabilitas sesi dan ak
- Skrip pengujian tanpa layar
- Aturan Blood Workspace Shell · Commit lokal dengan Graphify
- Aturan Blood Workspace Shell · Commit lokal dengan Graphify
- Aturan Blood Workspace Shell · Commit lokal dengan Graphify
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
- Pemulihan geometri jendela
- Pemulihan geometri jendela
- Pemulihan geometri jendela
- Pemulihan geometri jendela
- Pemulihan geometri jendela
- Pemulihan geometri jendela
- Pemulihan geometri jendela
- Pemulihan geometri jendela
- Pemulihan geometri jendela
- Pemulihan geometri jendela
- Pengujian profil aplikasi
- Pemulihan geometri jendela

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
- `Home → AddApps → Home` --semantically_similar_to--> `Destination`  [INFERRED] [semantically similar]
  docs/specs/0007-empty-home.md → plan/workpaces.md
- `Snapshot kosong R` --semantically_similar_to--> `AppSnapshot`  [INFERRED] [semantically similar]
  docs/specs/0007-empty-home.md → plan/workpaces.md
- `Pengendali AX lokal · aktivasi dan pemulihan fokus` --semantically_similar_to--> `home_trip`  [INFERRED] [semantically similar]
  plan/development-waves/S07/network-traces.md → app/tests/home_tests.blood
- `Serah terima S04 · G02 lulus untuk kontrak tanpa jendela` --references--> `check.sh script`  [EXTRACTED]
  plan/development-waves/S04/final-report.md → app/check.sh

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
- **Keputusan keyboard pada jendela yang dipulihkan setelah gagal simpan** — plan_development_waves_s10_development_report_flush, plan_development_waves_s10_development_report_coba_lagi, plan_development_waves_s10_development_report_keluar_tanpa_menyimpan [EXTRACTED 1.00]
- **Profil kinerja rilis** — docs_specs_0017_release_validation_verify_startup_r, docs_specs_0017_release_validation_verify_cpu_idle_r, docs_specs_0017_release_validation_verify_memori_idle_r [EXTRACTED 1.00]
- **Batas atas waktu respons max(tVisible, tAccepted) − t0** — docs_specs_0017_release_validation_verify_t0, docs_specs_0017_release_validation_verify_tvisible, docs_specs_0017_release_validation_verify_taccepted [EXTRACTED 1.00]
- **Identitas fokus kontrol sesi dan ikon** — docs_specs_0004_shell_domain_contracts_index_sessionid, docs_specs_0004_shell_domain_contracts_index_focuskey, docs_specs_0004_shell_domain_contracts_index_appid, docs_specs_0004_shell_domain_contracts_index_generation [EXTRACTED 1.00]
- **Regresi BUG-003 · Klik Kembali dari panel lama menutup panel pengganti** — plan_development_waves_s04_bugs_bug_003_document, app_tests_sessions_tests_ac_17_ac_19_back_and_panel_focus_belong_to_one_presentation_even_across_a_reopen, app_tests_sessions_tests_ac_07_ac_17_ac_19_local_settings_actions_survive_loss_of_the_origin_but_require_the_visible_panel, app_core_navigation_shell_owns_panel [INFERRED 0.95]
- **Regresi BUG-005 · Kehilangan tujuan aktif menimpa fokus rel** — plan_development_waves_s04_bugs_bug_005_document, app_tests_sessions_tests_ac_06_ac_07_ac_18_removal_of_the_active_app_preserves_dock_focus_or_its_old_neighbor, app_tests_sessions_tests_ac_07_ac_18_loss_of_content_uses_home_fallback_while_the_empty_dock_keeps_its_own_focus, app_core_navigation_shell_reconcile [INFERRED 0.95]

## Communities (57 total, 31 thin omitted)

### Community 0 - "Profil dan bootstrap native"
Cohesion: 0.07
Nodes (156): activate_icon, Activation, IconEvent, EMPTY_DETAIL, READY_DETAIL, Destination, Entry, FocusKey (+148 more)

### Community 1 - "Bukti kelayakan S01 dan RC1"
Cohesion: 0.05
Nodes (131): S01 Kelayakan teknis Blood Native UI, V1 Bundle arm64 luring, Catatan bukti per tindakan dan versi, S01 · Satu sesi validasi native, Dua jalur peluncuran untuk observasi dan RC1 ketat, Penutupan host · Input aman saat tersembunyi dan siklus daya alami, Pemeriksaan awal satu probe S01, Serah terima bukti per PID dan konfigurasi (+123 more)

### Community 2 - "Pengujian profil aplikasi"
Cohesion: 0.05
Nodes (109): Bundle Workspace, Konvensi Blood dan urutan check, test, build, Pembaruan daftar izin berdasarkan bukti G00a, DEVELOPER_DIR, DEVELOPER_DIR, LC_ALL, WORKSPACE_BUILD_ROOT, exclude() (+101 more)

### Community 3 - "Siklus jendela tunggal"
Cohesion: 0.05
Nodes (88): CommandEvent, CommandSource, CommandTarget, declare_item, dispatch_command, edit_code, edit_input, EditAccess (+80 more)

### Community 4 - "Jejak RC5 Beranda"
Cohesion: 0.05
Nodes (73): ADD_DETAIL, AC-02 AC-03 AC-17 AC-26 AC-28 gear menu and Cmd comma preserve first focus and one Escape, Izin input jendela, Home → AddApps → Home, G05 · Bukti lokal S08, Pencabutan input tersembunyi, Prioritas input, Isolasi bundle (+65 more)

### Community 5 - "Siklus jendela tunggal"
Cohesion: 0.11
Nodes (69): build.sh script, build(), check.sh script, ExitSource, FrameMode, Lifecycle, Lifecycle.attach, Lifecycle.begin_flush (+61 more)

### Community 6 - "Kontrol Blood UI"
Cohesion: 0.07
Nodes (65): Appearance, Appearance.colors, Appearance.motion, button_style, count_label, ICON, initial, LG (+57 more)

### Community 7 - "Keterlacakan persyaratan Blo · 28 skenario penerimaan"
Cohesion: 0.11
Nodes (40): Integrasi internal, S11 Snapshot AppSource dan MiniDock dinamis, S12 Sesi generik dan bukti AC-11, S13 Komposisi tampilan kontekstual, S14 Pemulihan sumber dan sesi, mountSeq, RC2 · Masa berlaku intent dan aksi, 0011. Snapshot AppSource dan MiniDock dinamis (+32 more)

### Community 8 - "Alasan 0008. Navigasi, menu  · Satu Navigator dan satu peru"
Cohesion: 0.11
Nodes (37): Fondasi teknis dan kontrak, Scope: Blood Workspace Shell, Shell luring macOS Apple Silicon, Sembilan scope selesai, Tracer Bullet, Workflow Beta dan GA, Jendela dan alur shell, S06 · Token visual dan kontrol dasar · done (+29 more)

### Community 9 - "G00b · V1–V6 pada produk, ke · 0016. Stabilitas sesi dan ak"
Cohesion: 0.15
Nodes (35): Ketahanan dan penerimaan, S16 Stabilitas sesi dan aksesibilitas, S17 Validasi rilis mandiri, 0001. Kelayakan teknis Blood Native UI, Runner dengan kebijakan eksplisit, Alasan 0001. Kelayakan teknis Blood Native UI, Loop langsung melalui ui.Window, Runner dengan kebijakan eksplisit (+27 more)

### Community 10 - "Keterlacakan persyaratan Blo · 28 skenario penerimaan"
Cohesion: 0.16
Nodes (26): AppId, 0004. Kontrak domain dan kepemilikan state · Accepted, Entry, FocusKey, generation, SessionId, SourceState, ViewId (+18 more)

### Community 11 - "Aturan Blood Workspace Shell · Commit lokal dengan Graphify"
Cohesion: 0.17
Nodes (22): commit_preferences, ensure_backup, load_disk, load_preferences, marker, preserve_original, publish_once, replace_target (+14 more)

### Community 12 - "Aturan Blood Workspace Shell · Commit lokal dengan Graphify"
Cohesion: 0.11
Nodes (20): DEVELOPER_DIR, new_home(), run_case(), restoration.sh script, AC-21 Geometri setelah perubahan layar, Alternatif Sampel berkala saat jendela terlihat, Frame normal terakhir dan flush sebelum pelepasan, U · Coba Lagi setelah minimize dan Cmd+Q (+12 more)

### Community 13 - "Aturan Blood Workspace Shell · Commit lokal dengan Graphify"
Cohesion: 0.19
Nodes (21): S09 Preferensi lokal dan perlindungan berkas, S10 Pemulihan jendela dan keluar aman, S15 Diagnostik lokal dan kegagalan simpan, V4 Geometri layar, V5 Perutean menu, G06b · Bukti lokal S10, DEV16 · G06a lulus lokal, 75/75 per profil dan RC3, Batas injeksi dan pengujian host G00b (+13 more)

### Community 14 - "Aturan Blood Workspace Shell · Commit lokal dengan Graphify"
Cohesion: 0.17
Nodes (19): Preferensi dan pemulihan, 0009. Preferensi lokal dan perlindungan berkas, preferences.json, Satu dokumen berversi dengan penulis tunggal., Alternatif Berkas terpisah per kelompok, Pertimbangan 0009. Preferensi lokal dan perlindungan berkas, Satu dokumen berversi dengan penulis tunggal, 0010. Pemulihan jendela dan keluar aman (+11 more)

### Community 15 - "Aturan Blood Workspace Shell · Commit lokal dengan Graphify"
Cohesion: 0.26
Nodes (18): AC-23 Stabilitas dua sesi, Ketahanan delapan jam, Jalur kritis teknis, Cadangan lingkungan dan bukti, Conservative · 794 jam aktif, batas hari 139, Dampak enam keputusan review pada estimasi Realistic, Timeline development Blood Workspace Shell, G00a · Dasar build sementara pada hari ke-5 Realistic (+10 more)

### Community 16 - "Aturan Blood Workspace Shell · Commit lokal dengan Graphify"
Cohesion: 0.30
Nodes (15): RC3 · Perlindungan backup saat SyncDir gagal lintas proses, RC5 · Kalibrasi pengamatan jaringan AC-02 per PID, AC-11 dan modularitas G08a, AC-22 · Satu jendela dan pelepasan sesi sekali per jalur keluar, Bukti host bertahap · Probe, uji lokal dan produk terintegrasi, G02 · Penolakan input lama pada kedua target tanpa jendela, Bukti G00a pada probe, seluruh penerimaan produk R dan U masih terbuka, Cakupan rencana dan bukti eksekusi (+7 more)

### Community 17 - "Aturan Blood Workspace Shell · Commit lokal dengan Graphify"
Cohesion: 0.29
Nodes (15): BUG-001 · Membaca dua generasi preferensi, FinalSync · pemeriksaan penanda dengan lock eksklusif, Probe dua proses dengan jeda setelah snapshot dan sebelum retry, Regresi portabel · contention dan conflict, Shared lock pada direktori profil, Arsip per generasi sebelum penggantian target, Arsip saat penyimpanan pertama, Lock direktori profil untuk pembaca dan penulis (+7 more)

### Community 18 - "Kelulusan probe G00a dan serah terima S01"
Cohesion: 0.15
Nodes (14): S01 selesai untuk bagian teknis AC-01, AC-10, AC-20 dan AC-22, Spesifikasi 0001 diterima untuk jalur host sementara, Serah terima S01 · Gelombang 01, G00a lulus untuk probe arm64 dengan Blood UI Runner sementara, Klik Dock menurut operator, S16 T5 wajib mengulang V1–V6 dan RC1 pada produk sebelum G09c dan S17, V5 gagal pada susunan menu, V6 parsial pada keyboard dan AX (+6 more)

### Community 19 - "Aturan Blood Workspace Shell · Commit lokal dengan Graphify"
Cohesion: 0.26
Nodes (13): Perubahan belum tersimpan · Coba Lagi, Mode terlindung dan arsip data rusak, schemaVersion 1 · showStatusBar dan normalFrame opsional, --temporary-defaults, Arsip biner, versi asing dan mode sementara, Bootstrap · seleksi mode sebelum load, Regresi native lokal · enam proses R dan U, Coba Lagi via AX, Perlindungan versi negatif dan di atas u64 (+5 more)

### Community 20 - "Alasan 0008. Navigasi, menu  · Satu Navigator dan satu peru"
Cohesion: 0.23
Nodes (12): Blood UI untuk seluruh tampilan native, Bloodlang, Aturan Blood Workspace Shell, File graph portabel dalam commit yang sama, Pembaruan Graphify sebelum commit, Komponen khusus dari primitif Blood UI, Blood Native UI pada Mac arm64, Commit lokal dengan Graphify dan trailer tugas (+4 more)

### Community 21 - "G00b · V1–V6 pada produk, ke · 0016. Stabilitas sesi dan ak"
Cohesion: 0.25
Nodes (11): G10 Regresi 28 AC, CPU idle R, Delapan jejak Tambah Aplikasi, Verifikasi 0017, Memori idle R, Pergantian U, RC6 · Kalibrasi waktu dan respons, Startup R (+3 more)

### Community 22 - "Skrip pengujian tanpa layar"
Cohesion: 0.24
Nodes (7): BLOOD_NO_VERDICT_CACHE, headless.sh script, check_trace(), S01_PROFILE, rc1.sh script, challenge(), trace_tests.sh script

### Community 23 - "Aturan Blood Workspace Shell · Commit lokal dengan Graphify"
Cohesion: 0.39
Nodes (9): Finalisasi penyimpanan preferensi, Pemulihan transaksi setelah restart, preferences.pending, RC3 · Backup terkonfirmasi dan retry lintas proses, SyncDir, Dua kegagalan SyncDir dalam satu dan dua proses, Remove dan FinalSync · restart serta perubahan tertunda, Major · Retry FinalSync mengabaikan penanda transaksi baru (+1 more)

### Community 24 - "Aturan Blood Workspace Shell · Commit lokal dengan Graphify"
Cohesion: 0.44
Nodes (9): G06a · Pilihan pulih dan data lama terlindung, BUG-002 · Pertumbuhan arsip berulang, Perlindungan saat penyalinan atau verifikasi gagal, Regresi arsip · idle=0 retry=1 mismatch=protected, S09 · Pengujian awal dan pengujian ulang preferensi lokal, FinalSync · pemulihan dan konflik antarsesi, S09 lulus G06a pada dd53d3de, Regresi konflik transaksi dan arsip rusak (+1 more)

### Community 25 - "Aturan Blood Workspace Shell · Commit lokal dengan Graphify"
Cohesion: 0.32
Nodes (6): DEVELOPER_DIR, new_case(), run_case(), preferences.sh script, Review awal · R dan U 75/75 dan skrip preferensi lulus, Uji mandiri · R dan U 75/75 serta preferences.sh lulus

## Knowledge Gaps
- **112 isolated node(s):** `ViewId`, `Shell`, `Shell mandiri`, `R · roda gigi, sakelar, Esc, Cmd+, dan Esc · PID 73022`, `U · roda gigi, sakelar, Kembali, Cmd+, dan Esc · PID 73076` (+107 more)
  These have ≤1 connection - possible missing edges or undocumented components.
- **31 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `0004. Kontrak domain dan kepemilikan state · Accepted` connect `Keterlacakan persyaratan Blo · 28 skenario penerimaan` to `Profil dan bootstrap native`, `Pengujian profil aplikasi`, `Keterlacakan persyaratan Blo · 28 skenario penerimaan`, `Alasan 0008. Navigasi, menu  · Satu Navigator dan satu peru`, `G00b · V1–V6 pada produk, ke · 0016. Stabilitas sesi dan ak`, `Aturan Blood Workspace Shell · Commit lokal dengan Graphify`, `Aturan Blood Workspace Shell · Commit lokal dengan Graphify`, `Aturan Blood Workspace Shell · Commit lokal dengan Graphify`?**
  _High betweenness centrality (0.104) - this node is a cross-community bridge._
- **Why does `Tahap 06 · S09 lulus G06a, sembilan dari 17 scope selesai` connect `Pengujian profil aplikasi` to `Profil dan bootstrap native`, `Bukti kelayakan S01 dan RC1`, `Jejak RC5 Beranda`, `Siklus jendela tunggal`, `Kontrol Blood UI`, `Alasan 0008. Navigasi, menu  · Satu Navigator dan satu peru`, `Keterlacakan persyaratan Blo · 28 skenario penerimaan`, `Aturan Blood Workspace Shell · Commit lokal dengan Graphify`, `Aturan Blood Workspace Shell · Commit lokal dengan Graphify`, `Aturan Blood Workspace Shell · Commit lokal dengan Graphify`, `Aturan Blood Workspace Shell · Commit lokal dengan Graphify`?**
  _High betweenness centrality (0.099) - this node is a cross-community bridge._
- **Why does `Progres Blood Workspace Shell` connect `Alasan 0008. Navigasi, menu  · Satu Navigator dan satu peru` to `Profil dan bootstrap native`, `Bukti kelayakan S01 dan RC1`, `Pengujian profil aplikasi`, `Jejak RC5 Beranda`, `Kontrol Blood UI`, `Keterlacakan persyaratan Blo · 28 skenario penerimaan`, `G00b · V1–V6 pada produk, ke · 0016. Stabilitas sesi dan ak`, `Keterlacakan persyaratan Blo · 28 skenario penerimaan`, `Aturan Blood Workspace Shell · Commit lokal dengan Graphify`, `Aturan Blood Workspace Shell · Commit lokal dengan Graphify`, `Aturan Blood Workspace Shell · Commit lokal dengan Graphify`, `Aturan Blood Workspace Shell · Commit lokal dengan Graphify`, `Alasan 0008. Navigasi, menu  · Satu Navigator dan satu peru`, `G00b · V1–V6 pada produk, ke · 0016. Stabilitas sesi dan ak`?**
  _High betweenness centrality (0.097) - this node is a cross-community bridge._
- **What connects `ViewId`, `Shell`, `Shell mandiri` to the rest of the system?**
  _112 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Profil dan bootstrap native` be split into smaller, more focused modules?**
  _Cohesion score 0.06617038875103391 - nodes in this community are weakly interconnected._
- **Should `Bukti kelayakan S01 dan RC1` be split into smaller, more focused modules?**
  _Cohesion score 0.053552554315913097 - nodes in this community are weakly interconnected._
- **Should `Pengujian profil aplikasi` be split into smaller, more focused modules?**
  _Cohesion score 0.05049580472921434 - nodes in this community are weakly interconnected._
