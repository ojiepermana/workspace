# Graph Report - workspace  (2027-01-02)

## Corpus Check
- 3 files · ~113,835 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 928 nodes · 3764 edges · 25 communities (24 shown, 1 thin omitted)
- Extraction: 94% EXTRACTED · 6% INFERRED · 0% AMBIGUOUS · INFERRED: 238 edges (avg confidence: 0.94)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- Profil dan bootstrap native
- Bukti kelayakan S01 dan RC1
- Siklus jendela tunggal
- Keterlacakan persyaratan Blo · 28 skenario penerimaan
- Kontrol Blood UI
- Jejak RC5 Beranda
- Alasan 0008. Navigasi, menu  · Satu Navigator dan satu peru
- G00b · V1–V6 pada produk, ke · 0016. Stabilitas sesi dan ak
- Pengujian profil aplikasi
- Alasan 0008. Navigasi, menu  · Satu Navigator dan satu peru
- Siklus jendela tunggal
- Aturan Blood Workspace Shell · Commit lokal dengan Graphify
- Pengujian profil aplikasi
- Pengujian profil aplikasi
- Pengujian profil aplikasi
- Pengujian profil aplikasi
- Pengujian profil aplikasi
- Kelulusan probe G00a dan serah terima S01
- Bukti kelayakan S01 dan RC1
- Aturan Blood Workspace Shell · Commit lokal dengan Graphify
- Aturan Blood Workspace Shell · Commit lokal dengan Graphify
- Skrip pengujian tanpa layar
- Pengujian profil aplikasi
- Alasan 0008. Navigasi, menu  · Satu Navigator dan satu peru
- Skrip build

## God Nodes (most connected - your core abstractions)
1. `S01 · Bukti kelayakan native` - 66 edges
2. `Progres Blood Workspace Shell` - 65 edges
3. `Keterlacakan persyaratan Blood Workspace Shell` - 60 edges
4. `Shell` - 59 edges
5. `PRD v1.1 Blood Workspace Shell` - 57 edges
6. `Shell.update` - 56 edges
7. `Shell.project` - 55 edges
8. `0004. Kontrak domain dan kepemilikan state · Accepted` - 53 edges
9. `Timeline development Blood Workspace Shell` - 51 edges
10. `PASS G02 · Pengujian independen S04 · 36/36 pada R dan U di dua lokasi` - 50 edges

## Surprising Connections (you probably didn't know these)
- `Pembandingan enam penanda UUID dengan salinan profil sebelum dan sesudah peluncuran` --semantically_similar_to--> `Inisialisasi penanda sekali per profil`  [INFERRED] [semantically similar]
  plan/development-waves/S02/test-report.md → app/smoke.sh
- `Snapshot kosong R` --semantically_similar_to--> `AppSnapshot`  [INFERRED] [semantically similar]
  docs/specs/0007-empty-home.md → plan/workpaces.md
- `S03-debug02 · Penanda U pada Info.plist R yang ditandatangani ulang` --conceptually_related_to--> `exclude()`  [INFERRED]
  plan/development-waves/S03/bugs/BUG-002.md → app/checks/bundle.sh
- `Home → AddApps → Home` --semantically_similar_to--> `Destination`  [INFERRED] [semantically similar]
  docs/specs/0007-empty-home.md → plan/workpaces.md
- `Pengendali AX lokal · aktivasi dan pemulihan fokus` --semantically_similar_to--> `home_trip`  [INFERRED] [semantically similar]
  plan/development-waves/S07/network-traces.md → app/tests/home_tests.blood

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **R dan U · fokus sakelar, kembali ke roda gigi dan pembukaan ulang lewat Cmd+,** — plan_development_waves_s08_development_report_pengaturan_r, plan_development_waves_s08_development_report_pengaturan_u, plan_development_waves_s08_development_report_fokus_ax [EXTRACTED 1.00]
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
- **S06 · Verifikasi terpadu T1, T2 dan T3** — plan_development_waves_s06_development_report_t1, plan_development_waves_s06_development_report_t2, plan_development_waves_s06_development_report_t3 [EXTRACTED 1.00]
- **Profil kinerja rilis** — docs_specs_0017_release_validation_verify_startup_r, docs_specs_0017_release_validation_verify_cpu_idle_r, docs_specs_0017_release_validation_verify_memori_idle_r [EXTRACTED 1.00]
- **Batas atas waktu respons max(tVisible, tAccepted) − t0** — docs_specs_0017_release_validation_verify_t0, docs_specs_0017_release_validation_verify_tvisible, docs_specs_0017_release_validation_verify_taccepted [EXTRACTED 1.00]
- **Identitas fokus kontrol sesi dan ikon** — docs_specs_0004_shell_domain_contracts_index_sessionid, docs_specs_0004_shell_domain_contracts_index_focuskey, docs_specs_0004_shell_domain_contracts_index_appid, docs_specs_0004_shell_domain_contracts_index_generation [EXTRACTED 1.00]
- **Regresi BUG-003 · Klik Kembali dari panel lama menutup panel pengganti** — plan_development_waves_s04_bugs_bug_003_document, app_tests_sessions_tests_ac_17_ac_19_back_and_panel_focus_belong_to_one_presentation_even_across_a_reopen, app_tests_sessions_tests_ac_07_ac_17_ac_19_local_settings_actions_survive_loss_of_the_origin_but_require_the_visible_panel, app_core_navigation_shell_owns_panel [INFERRED 0.95]
- **Regresi BUG-005 · Kehilangan tujuan aktif menimpa fokus rel** — plan_development_waves_s04_bugs_bug_005_document, app_tests_sessions_tests_ac_06_ac_07_ac_18_removal_of_the_active_app_preserves_dock_focus_or_its_old_neighbor, app_tests_sessions_tests_ac_07_ac_18_loss_of_content_uses_home_fallback_while_the_empty_dock_keeps_its_own_focus, app_core_navigation_shell_reconcile [INFERRED 0.95]

## Communities (25 total, 1 thin omitted)

### Community 0 - "Profil dan bootstrap native"
Cohesion: 0.08
Nodes (133): activate_icon, Activation, IconEvent, Destination, Entry, FocusKey, HomeState, IconBinding (+125 more)

### Community 1 - "Bukti kelayakan S01 dan RC1"
Cohesion: 0.05
Nodes (133): S01 Kelayakan teknis Blood Native UI, Catatan bukti per tindakan dan versi, S01 · Satu sesi validasi native, Dua jalur peluncuran untuk observasi dan RC1 ketat, Penutupan host · Input aman saat tersembunyi dan siklus daya alami, Pemeriksaan awal satu probe S01, Serah terima bukti per PID dan konfigurasi, Titik henti S16 · Bukti kurang menahan G00b, G09c dan S17 (+125 more)

### Community 2 - "Siklus jendela tunggal"
Cohesion: 0.05
Nodes (129): CommandEvent, CommandSource, CommandTarget, declare_item, dispatch_command, edit_code, edit_input, EditAccess (+121 more)

### Community 3 - "Keterlacakan persyaratan Blo · 28 skenario penerimaan"
Cohesion: 0.08
Nodes (64): Integrasi internal, S11 Snapshot AppSource dan MiniDock dinamis, S12 Sesi generik dan bukti AC-11, S13 Komposisi tampilan kontekstual, AppId, 0004. Kontrak domain dan kepemilikan state · Accepted, generation, mountSeq (+56 more)

### Community 4 - "Kontrol Blood UI"
Cohesion: 0.07
Nodes (60): BACK_LABEL, button_style, EMPTY_DETAIL, EMPTY_TITLE, HELP_DETAIL, ICON, initial, LG (+52 more)

### Community 5 - "Jejak RC5 Beranda"
Cohesion: 0.07
Nodes (48): AC-02 AC-03 AC-17 AC-26 AC-28 gear menu and Cmd comma preserve first focus and one Escape, Fokus asal panel, Intent bersama, Pencabutan input tersembunyi, Pengulangan RC5 · cakupan lokal G04b, Validasi identitas, waktu, hash dan tiga sampel AX per PID, G04b lulus · Beranda lokal dan delapan perjalanan tanpa upaya jaringan terukur, S07 · Jejak native RC5 untuk AC-02 (+40 more)

### Community 6 - "Alasan 0008. Navigasi, menu  · Satu Navigator dan satu peru"
Cohesion: 0.13
Nodes (45): Fondasi teknis dan kontrak, S04 Kontrak domain dan kepemilikan state · done, Scope: Blood Workspace Shell, Shell luring macOS Apple Silicon, Tujuh scope selesai, Tracer Bullet, Workflow Beta dan GA, Jendela dan alur shell (+37 more)

### Community 7 - "G00b · V1–V6 pada produk, ke · 0016. Stabilitas sesi dan ak"
Cohesion: 0.11
Nodes (39): Ketahanan dan penerimaan, S14 Pemulihan sumber dan sesi, S15 Diagnostik lokal dan kegagalan simpan, S16 Stabilitas sesi dan aksesibilitas, S17 Validasi rilis mandiri, AC-23 Stabilitas dua sesi, AC-26 Aksesibilitas, Alternatif Pengamatan proses dan pengujian manual saja (+31 more)

### Community 8 - "Pengujian profil aplikasi"
Cohesion: 0.20
Nodes (26): Primary, app_id, AppDescriptor, AppId, AppSnapshot, canonical, Health, icon_key (+18 more)

### Community 9 - "Alasan 0008. Navigasi, menu  · Satu Navigator dan satu peru"
Cohesion: 0.14
Nodes (26): S07 Beranda kosong dan Tambah Aplikasi, 0007. Beranda kosong dan Tambah Aplikasi, Dua komponen Beranda berdasarkan profil, Home → AddApps → Home, Proyeksi dari sumber lokal dan Navigator, Snapshot kosong R, Isolasi bundle, RC5 · Observasi jaringan AC-02 (+18 more)

### Community 10 - "Siklus jendela tunggal"
Cohesion: 0.26
Nodes (25): build.sh script, build(), check.sh script, AC-20 RC1 Blood UI retains the second choice across reopen and confines keyboard to the modal, foreground, modal_sequence, RC1 activation alone restores a hidden or minimized modal and wake requests fresh confirmation, V3 Penundaan keluar (+17 more)

### Community 11 - "Aturan Blood Workspace Shell · Commit lokal dengan Graphify"
Cohesion: 0.14
Nodes (25): Preferensi dan pemulihan, S09 Preferensi lokal dan perlindungan berkas, S10 Pemulihan jendela dan keluar aman, 0009. Preferensi lokal dan perlindungan berkas, Finalisasi penyimpanan preferensi, preferences.json, preferences.pending, RC3 · Backup terkonfirmasi dan retry lintas proses (+17 more)

### Community 12 - "Pengujian profil aplikasi"
Cohesion: 0.19
Nodes (21): startup_profile, expect_rejection(), check_controls.sh script, WORKSPACE_BUILD_ROOT, AC-25 startup prepares only the target profile before opening a window, DEV10 · G01b lulus, BUG-001 dan BUG-002 ditutup, Peta lengkap 125 baris pada batas 10000, BUG-001 · Efek penyiapan profil sebelum jendela (+13 more)

### Community 13 - "Pengujian profil aplikasi"
Cohesion: 0.17
Nodes (21): ensure_directory · Periksa direktori dengan lstat, prepare · Siapkan root, Recovery dan Logs, profile_for · Application Support per ID, io.github.ojiepermana.workspace, AC-25 each build owns only its profile and leaves existing preferences intact, AC-25 missing and relative homes cannot fall back to the working directory, AC-25 a profile pointing at another directory must stop startup, AC-25 recovery and log directories cannot point outside the profile (+13 more)

### Community 14 - "Pengujian profil aplikasi"
Cohesion: 0.24
Nodes (19): check_profile(), Inisialisasi penanda sekali per profil, launch(), seed(), smoke.sh script, Tenggat keluar per PID · 50 kali 0,1 detik, check(), Kontrol tanpa layar · intact 0, missing 2, failed 7, hung 124 (+11 more)

### Community 15 - "Pengujian profil aplikasi"
Cohesion: 0.22
Nodes (19): Pembaruan daftar izin berdasarkan bukti G00a, DEVELOPER_DIR, LC_ALL, WORKSPACE_BUILD_ROOT, Graf G00a · 10 sisi wajib dan 8 paket, package_name · penggabungan submodul berdasarkan hash lock, reject · AC-10 graf, Daftar izin 14 tautan sistem macOS (+11 more)

### Community 16 - "Pengujian profil aplikasi"
Cohesion: 0.20
Nodes (17): Bundle Workspace, Konvensi Blood dan urutan check, test, build, DEVELOPER_DIR, Daftar izin masukan Blood dan lock, Konteks aplikasi melalui AGENTS.md, launch, workspace · Blood 0.0.23, ui dan ui.app, workspace.main · release (+9 more)

### Community 17 - "Kelulusan probe G00a dan serah terima S01"
Cohesion: 0.15
Nodes (14): S01 selesai untuk bagian teknis AC-01, AC-10, AC-20 dan AC-22, Spesifikasi 0001 diterima untuk jalur host sementara, Serah terima S01 · Gelombang 01, G00a lulus untuk probe arm64 dengan Blood UI Runner sementara, Klik Dock menurut operator, S16 T5 wajib mengulang V1–V6 dan RC1 pada produk sebelum G09c dan S17, V5 gagal pada susunan menu, V6 parsial pada keyboard dan AX (+6 more)

### Community 18 - "Bukti kelayakan S01 dan RC1"
Cohesion: 0.35
Nodes (14): RC3 · Perlindungan backup saat SyncDir gagal lintas proses, RC5 · Kalibrasi pengamatan jaringan AC-02 per PID, AC-20 · Gagal simpan, retry dan keputusan keluar, AC-22 · Satu jendela dan pelepasan sesi sekali per jalur keluar, Bukti host bertahap · Probe, uji lokal dan produk terintegrasi, Bukti G00a pada probe, seluruh penerimaan produk R dan U masih terbuka, Cakupan rencana dan bukti eksekusi, Keterlacakan persyaratan Blood Workspace Shell (+6 more)

### Community 19 - "Aturan Blood Workspace Shell · Commit lokal dengan Graphify"
Cohesion: 0.40
Nodes (13): Jalur kritis teknis, Cadangan lingkungan dan bukti, Conservative · 794 jam aktif, batas hari 139, Dampak enam keputusan review pada estimasi Realistic, Timeline development Blood Workspace Shell, Jalur kritis S01 hingga S17 · 456 jam pada Realistic, Satu pengembang, 30 jam per minggu, Optimistic · 453 jam aktif, batas hari 78 (+5 more)

### Community 20 - "Aturan Blood Workspace Shell · Commit lokal dengan Graphify"
Cohesion: 0.27
Nodes (10): Blood UI untuk seluruh tampilan native, Bloodlang, Aturan Blood Workspace Shell, File graph portabel dalam commit yang sama, Pembaruan Graphify sebelum commit, Komponen khusus dari primitif Blood UI, Blood Native UI pada Mac arm64, Commit lokal dengan Graphify dan trailer tugas (+2 more)

### Community 21 - "Skrip pengujian tanpa layar"
Cohesion: 0.24
Nodes (7): BLOOD_NO_VERDICT_CACHE, headless.sh script, check_trace(), S01_PROFILE, rc1.sh script, challenge(), trace_tests.sh script

### Community 22 - "Pengujian profil aplikasi"
Cohesion: 0.53
Nodes (5): exclude(), LC_ALL, reject(), bundle.sh script, Pengecualian tunggal literal Beranda

### Community 23 - "Alasan 0008. Navigasi, menu  · Satu Navigator dan satu peru"
Cohesion: 0.50
Nodes (4): Satu Navigator dan satu perute input, Alasan 0008. Navigasi, menu dan fokus, Riwayat dengan batas kedalaman, Satu Navigator dan satu perute input

## Knowledge Gaps
- **74 isolated node(s):** `ViewId`, `early_exit`, `AC-21 Geometri setelah perubahan layar`, `Bloodlang`, `Klik Dock menurut operator` (+69 more)
  These have ≤1 connection - possible missing edges or undocumented components.
- **1 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `0004. Kontrak domain dan kepemilikan state · Accepted` connect `Keterlacakan persyaratan Blo · 28 skenario penerimaan` to `Profil dan bootstrap native`, `Alasan 0008. Navigasi, menu  · Satu Navigator dan satu peru`, `Pengujian profil aplikasi`, `Alasan 0008. Navigasi, menu  · Satu Navigator dan satu peru`, `Aturan Blood Workspace Shell · Commit lokal dengan Graphify`, `Pengujian profil aplikasi`, `Pengujian profil aplikasi`, `Bukti kelayakan S01 dan RC1`, `Aturan Blood Workspace Shell · Commit lokal dengan Graphify`?**
  _High betweenness centrality (0.133) - this node is a cross-community bridge._
- **Why does `S01 · Bukti kelayakan native` connect `Bukti kelayakan S01 dan RC1` to `Bukti kelayakan S01 dan RC1`, `Aturan Blood Workspace Shell · Commit lokal dengan Graphify`, `Alasan 0008. Navigasi, menu  · Satu Navigator dan satu peru`?**
  _High betweenness centrality (0.096) - this node is a cross-community bridge._
- **Why does `Progres Blood Workspace Shell` connect `Alasan 0008. Navigasi, menu  · Satu Navigator dan satu peru` to `Profil dan bootstrap native`, `Bukti kelayakan S01 dan RC1`, `Keterlacakan persyaratan Blo · 28 skenario penerimaan`, `Jejak RC5 Beranda`, `Alasan 0008. Navigasi, menu  · Satu Navigator dan satu peru`, `G00b · V1–V6 pada produk, ke · 0016. Stabilitas sesi dan ak`, `Aturan Blood Workspace Shell · Commit lokal dengan Graphify`, `Pengujian profil aplikasi`, `Pengujian profil aplikasi`, `Pengujian profil aplikasi`, `Pengujian profil aplikasi`, `Bukti kelayakan S01 dan RC1`, `Aturan Blood Workspace Shell · Commit lokal dengan Graphify`, `Aturan Blood Workspace Shell · Commit lokal dengan Graphify`?**
  _High betweenness centrality (0.095) - this node is a cross-community bridge._
- **What connects `ViewId`, `early_exit`, `AC-21 Geometri setelah perubahan layar` to the rest of the system?**
  _74 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Profil dan bootstrap native` be split into smaller, more focused modules?**
  _Cohesion score 0.08213716108452951 - nodes in this community are weakly interconnected._
- **Should `Bukti kelayakan S01 dan RC1` be split into smaller, more focused modules?**
  _Cohesion score 0.05422647527910686 - nodes in this community are weakly interconnected._
- **Should `Siklus jendela tunggal` be split into smaller, more focused modules?**
  _Cohesion score 0.05171996124031008 - nodes in this community are weakly interconnected._