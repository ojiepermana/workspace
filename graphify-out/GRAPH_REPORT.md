# Graph Report - workspace  (2027-01-02)

## Corpus Check
- 8 files · ~111,773 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 855 nodes · 3488 edges · 26 communities (24 shown, 2 thin omitted)
- Extraction: 94% EXTRACTED · 6% INFERRED · 0% AMBIGUOUS · INFERRED: 226 edges (avg confidence: 0.94)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- Profil dan bootstrap native
- Bukti kelayakan S01 dan RC1
- Pengujian profil aplikasi
- Siklus jendela tunggal
- Aturan Blood Workspace Shell · Commit lokal dengan Graphify
- Alasan 0008. Navigasi, menu  · Satu Navigator dan satu peru
- Keterlacakan persyaratan Blo · 28 skenario penerimaan
- Jejak RC5 Beranda
- G00b · V1–V6 pada produk, ke · 0016. Stabilitas sesi dan ak
- Kontrol Blood UI
- Pengujian profil aplikasi
- Pengujian profil aplikasi
- Alasan 0008. Navigasi, menu  · Satu Navigator dan satu peru
- Aturan Blood Workspace Shell · Commit lokal dengan Graphify
- Kontrol Blood UI
- Bukti kelayakan S01 dan RC1
- G00b · V1–V6 pada produk, ke · 0016. Stabilitas sesi dan ak
- Kelulusan probe G00a dan serah terima S01
- Aturan Blood Workspace Shell · Commit lokal dengan Graphify
- Kontrol Blood UI
- Kontrol Blood UI
- Skrip pengujian tanpa layar
- Keterlacakan persyaratan Blo · 28 skenario penerimaan
- Bukti kelayakan S01 dan RC1
- Skrip build
- Siklus jendela tunggal

## God Nodes (most connected - your core abstractions)
1. `S01 · Bukti kelayakan native` - 66 edges
2. `Progres Blood Workspace Shell` - 65 edges
3. `Keterlacakan persyaratan Blood Workspace Shell` - 60 edges
4. `PRD v1.1 Blood Workspace Shell` - 57 edges
5. `Shell.update` - 56 edges
6. `0004. Kontrak domain dan kepemilikan state · Accepted` - 53 edges
7. `Shell` - 52 edges
8. `Timeline development Blood Workspace Shell` - 51 edges
9. `Shell.project` - 51 edges
10. `PASS G02 · Pengujian independen S04 · 36/36 pada R dan U di dua lokasi` - 50 edges

## Surprising Connections (you probably didn't know these)
- `Pembandingan enam penanda UUID dengan salinan profil sebelum dan sesudah peluncuran` --semantically_similar_to--> `Inisialisasi penanda sekali per profil`  [INFERRED] [semantically similar]
  plan/development-waves/S02/test-report.md → app/smoke.sh
- `Home → AddApps → Home` --semantically_similar_to--> `Destination`  [INFERRED] [semantically similar]
  docs/specs/0007-empty-home.md → plan/workpaces.md
- `Pengendali AX lokal · aktivasi dan pemulihan fokus` --semantically_similar_to--> `home_trip`  [INFERRED] [semantically similar]
  plan/development-waves/S07/network-traces.md → app/tests/home_tests.blood
- `Serah terima S04 · G02 lulus untuk kontrak tanpa jendela` --references--> `check.sh script`  [EXTRACTED]
  plan/development-waves/S04/final-report.md → app/check.sh
- `PASS G02 · Pengujian independen S04 · 36/36 pada R dan U di dua lokasi` --references--> `check.sh script`  [EXTRACTED]
  plan/development-waves/S04/test-report.md → app/check.sh

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Enam keputusan review yang disetujui untuk perencanaan** — plan_development_progress_rc1, plan_development_progress_rc2, plan_development_progress_rc3, plan_development_progress_rc4, plan_development_progress_rc5, plan_development_progress_rc6 [EXTRACTED 1.00]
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
- **Tambahan 18 jam aktif pada S09, S13 dan S16** — docs_scope_preferences_s09_preferensi_lokal_dan_perlindungan_berkas, docs_scope_integration_s13_komposisi_tampilan_kontekstual, docs_scope_quality_s16_stabilitas_sesi_dan_aksesibilitas, plan_development_timeline_dampak_review [EXTRACTED 1.00]
- **Pemeriksaan dua target melalui graf, bundle dan kontrol negatif** — plan_development_waves_s03_development_report_dua_lokasi, app_checks_graph_graph, app_checks_bundle, app_tests_check_controls [EXTRACTED 1.00]
- **G01b · Review kedua, uji independen dan penutupan S03** — plan_development_waves_s03_review_report_review_02, plan_development_waves_s03_test_report_document, plan_development_waves_s03_final_report_document [EXTRACTED 1.00]
- **S06 · Verifikasi terpadu T1, T2 dan T3** — plan_development_waves_s06_development_report_t1, plan_development_waves_s06_development_report_t2, plan_development_waves_s06_development_report_t3 [EXTRACTED 1.00]
- **Profil kinerja rilis** — docs_specs_0017_release_validation_verify_startup_r, docs_specs_0017_release_validation_verify_cpu_idle_r, docs_specs_0017_release_validation_verify_memori_idle_r [EXTRACTED 1.00]
- **Batas atas waktu respons max(tVisible, tAccepted) − t0** — docs_specs_0017_release_validation_verify_t0, docs_specs_0017_release_validation_verify_tvisible, docs_specs_0017_release_validation_verify_taccepted [EXTRACTED 1.00]
- **Identitas fokus kontrol sesi dan ikon** — docs_specs_0004_shell_domain_contracts_index_sessionid, docs_specs_0004_shell_domain_contracts_index_focuskey, docs_specs_0004_shell_domain_contracts_index_appid, docs_specs_0004_shell_domain_contracts_index_generation [EXTRACTED 1.00]
- **Regresi BUG-003 · Klik Kembali dari panel lama menutup panel pengganti** — plan_development_waves_s04_bugs_bug_003_document, app_tests_sessions_tests_ac_17_ac_19_back_and_panel_focus_belong_to_one_presentation_even_across_a_reopen, app_tests_sessions_tests_ac_07_ac_17_ac_19_local_settings_actions_survive_loss_of_the_origin_but_require_the_visible_panel, app_core_navigation_shell_owns_panel [INFERRED 0.95]
- **Regresi BUG-005 · Kehilangan tujuan aktif menimpa fokus rel** — plan_development_waves_s04_bugs_bug_005_document, app_tests_sessions_tests_ac_06_ac_07_ac_18_removal_of_the_active_app_preserves_dock_focus_or_its_old_neighbor, app_tests_sessions_tests_ac_07_ac_18_loss_of_content_uses_home_fallback_while_the_empty_dock_keeps_its_own_focus, app_core_navigation_shell_reconcile [INFERRED 0.95]

## Communities (26 total, 2 thin omitted)

### Community 0 - "Profil dan bootstrap native"
Cohesion: 0.08
Nodes (131): HOME_TITLE, panel_title, Destination, Entry, FocusKey, HomeState, IconBinding, Navigation (+123 more)

### Community 1 - "Bukti kelayakan S01 dan RC1"
Cohesion: 0.07
Nodes (108): Catatan bukti per tindakan dan versi, S01 · Satu sesi validasi native, Dua jalur peluncuran untuk observasi dan RC1 ketat, Penutupan host · Input aman saat tersembunyi dan siklus daya alami, Pemeriksaan awal satu probe S01, Serah terima bukti per PID dan konfigurasi, Titik henti S16 · Bukti kurang menahan G00b, G09c dan S17, S16 T5 V2 · Jendela dan konteks (+100 more)

### Community 2 - "Pengujian profil aplikasi"
Cohesion: 0.05
Nodes (101): Bundle Workspace, Konvensi Blood dan urutan check, test, build, Pembaruan daftar izin berdasarkan bukti G00a, DEVELOPER_DIR, build(), DEVELOPER_DIR, LC_ALL, check.sh script (+93 more)

### Community 3 - "Siklus jendela tunggal"
Cohesion: 0.08
Nodes (95): build.sh script, effective_min, MIN_H, MIN_W, home_target, HomeAction, navigate_home, read_local (+87 more)

### Community 4 - "Aturan Blood Workspace Shell · Commit lokal dengan Graphify"
Cohesion: 0.10
Nodes (36): Blood UI untuk seluruh tampilan native, Bloodlang, Aturan Blood Workspace Shell, File graph portabel dalam commit yang sama, Pembaruan Graphify sebelum commit, Komponen khusus dari primitif Blood UI, S01 Kelayakan teknis Blood Native UI, Blood 0.0.23 pada macOS 27.3.1 (+28 more)

### Community 5 - "Alasan 0008. Navigasi, menu  · Satu Navigator dan satu peru"
Cohesion: 0.12
Nodes (36): Fondasi teknis dan kontrak, Jendela dan alur shell, 0001. Kelayakan teknis Blood Native UI, Runner dengan kebijakan eksplisit, Alasan 0001. Kelayakan teknis Blood Native UI, Loop langsung melalui ui.Window, Runner dengan kebijakan eksplisit, Verifikasi 0001 (+28 more)

### Community 6 - "Keterlacakan persyaratan Blo · 28 skenario penerimaan"
Cohesion: 0.13
Nodes (33): Integrasi internal, S11 Snapshot AppSource dan MiniDock dinamis, S12 Sesi generik dan bukti AC-11, S13 Komposisi tampilan kontekstual, 0011. Snapshot AppSource dan MiniDock dinamis, Keputusan satu respons, MiniDock dinamis, RC4 · Pemicu pembacaan dalam proses (+25 more)

### Community 7 - "Jejak RC5 Beranda"
Cohesion: 0.12
Nodes (32): Delapan jejak Tambah Aplikasi, Isolasi bundle, RC5 · Observasi jaringan AC-02, DEV14 · G04b lulus, 8/8 jejak RC5 dan 63/63 tes per profil, BUG-001 · Pemeriksa bundle menolak kalimat wajib Beranda, Pengecualian tunggal literal Beranda, Pengembangan S07 · Beranda kosong dan Tambah Aplikasi, Observasi awal RC5 · percobaan saat layar terkunci dikeluarkan (+24 more)

### Community 8 - "G00b · V1–V6 pada produk, ke · 0016. Stabilitas sesi dan ak"
Cohesion: 0.16
Nodes (30): Ketahanan dan penerimaan, S14 Pemulihan sumber dan sesi, S15 Diagnostik lokal dan kegagalan simpan, S16 Stabilitas sesi dan aksesibilitas, S17 Validasi rilis mandiri, Alternatif Pembatalan pekerjaan pada sumber, 0014. Pemulihan sumber dan sesi, Alternatif Laporan lokal saat diminta (+22 more)

### Community 9 - "Kontrol Blood UI"
Cohesion: 0.11
Nodes (29): ADD_DETAIL, BACK_LABEL, count_label, EMPTY_DETAIL, EMPTY_TITLE, ICON, LG, MD (+21 more)

### Community 10 - "Pengujian profil aplikasi"
Cohesion: 0.13
Nodes (27): AppId, 0004. Kontrak domain dan kepemilikan state · Accepted, generation, mountSeq, SourceState, ViewId, Alasan 0004. Kontrak domain dan kepemilikan state, Koordinasi lewat notifikasi per komponen (+19 more)

### Community 11 - "Pengujian profil aplikasi"
Cohesion: 0.20
Nodes (26): Primary, app_id, AppDescriptor, AppId, AppSnapshot, canonical, Health, icon_key (+18 more)

### Community 12 - "Alasan 0008. Navigasi, menu  · Satu Navigator dan satu peru"
Cohesion: 0.18
Nodes (21): S04 Kontrak domain dan kepemilikan state · done, Tujuh scope selesai, S06 · Token visual dan kontrol dasar · done, S07 Beranda kosong dan Tambah Aplikasi, S08 Navigasi, menu dan fokus, V5 Perutean menu, V6 VoiceOver dan Reduce Motion, 0006. Token visual dan kontrol dasar · Accepted (+13 more)

### Community 13 - "Aturan Blood Workspace Shell · Commit lokal dengan Graphify"
Cohesion: 0.17
Nodes (21): Preferensi dan pemulihan, S09 Preferensi lokal dan perlindungan berkas, S10 Pemulihan jendela dan keluar aman, 0009. Preferensi lokal dan perlindungan berkas, Finalisasi penyimpanan preferensi, preferences.json, preferences.pending, RC3 · Backup terkonfirmasi dan retry lintas proses (+13 more)

### Community 14 - "Kontrol Blood UI"
Cohesion: 0.25
Nodes (18): initial, AC-02 AC-08 AC-26 AC-28 targets and AX keep focus and selection independent across themes, brightness, contrast, fallback_draw, matrix, S06 BUG-001 · Tooltip tanpa lebar di atas kontrol rel, S06 BUG-002 · Referensi langsung ke paket transitif (+10 more)

### Community 15 - "Bukti kelayakan S01 dan RC1"
Cohesion: 0.32
Nodes (16): RC1 · Pemulihan modal gagal simpan dari kondisi minimize, RC3 · Perlindungan backup saat SyncDir gagal lintas proses, RC5 · Kalibrasi pengamatan jaringan AC-02 per PID, AC-11 dan modularitas G08a, AC-20 · Gagal simpan, retry dan keputusan keluar, AC-22 · Satu jendela dan pelepasan sesi sekali per jalur keluar, Bukti host bertahap · Probe, uji lokal dan produk terintegrasi, Bukti G00a pada probe, seluruh penerimaan produk R dan U masih terbuka (+8 more)

### Community 16 - "G00b · V1–V6 pada produk, ke · 0016. Stabilitas sesi dan ak"
Cohesion: 0.20
Nodes (15): 0017. Validasi rilis mandiri, G10 Regresi 28 AC, Pasangan kandidat bersih dengan bukti per build., Alternatif Validasi bertahap pada build harian, Pertimbangan 0017. Validasi rilis mandiri, Pasangan kandidat bersih dengan bukti per build, CPU idle R, Verifikasi 0017 (+7 more)

### Community 17 - "Kelulusan probe G00a dan serah terima S01"
Cohesion: 0.15
Nodes (14): S01 selesai untuk bagian teknis AC-01, AC-10, AC-20 dan AC-22, Spesifikasi 0001 diterima untuk jalur host sementara, Serah terima S01 · Gelombang 01, G00a lulus untuk probe arm64 dengan Blood UI Runner sementara, Klik Dock menurut operator, S16 T5 wajib mengulang V1–V6 dan RC1 pada produk sebelum G09c dan S17, V5 gagal pada susunan menu, V6 parsial pada keyboard dan AX (+6 more)

### Community 18 - "Aturan Blood Workspace Shell · Commit lokal dengan Graphify"
Cohesion: 0.21
Nodes (12): Scope: Blood Workspace Shell, Shell luring macOS Apple Silicon, Tracer Bullet, Workflow Beta dan GA, Alur Beta dan GA di S17, DEV08 · G00a lulus pada probe S01, Progres Blood Workspace Shell, Bukti terpisah untuk profil R dan U (+4 more)

### Community 19 - "Kontrol Blood UI"
Cohesion: 0.24
Nodes (11): Appearance, Appearance.colors, Appearance.motion, rgb, START_H, START_W, declare_window, AC-26 AC-28 palette motion labels and work area (+3 more)

### Community 20 - "Kontrol Blood UI"
Cohesion: 0.31
Nodes (10): button_style, Palette, primary_button, RADIUS, rail_button, RING, RULE, SM (+2 more)

### Community 21 - "Skrip pengujian tanpa layar"
Cohesion: 0.24
Nodes (7): BLOOD_NO_VERDICT_CACHE, headless.sh script, check_trace(), S01_PROFILE, rc1.sh script, challenge(), trace_tests.sh script

### Community 22 - "Keterlacakan persyaratan Blo · 28 skenario penerimaan"
Cohesion: 0.22
Nodes (9): Satu dokumen berversi dengan penulis tunggal., Alternatif Berkas terpisah per kelompok, Pertimbangan 0009. Preferensi lokal dan perlindungan berkas, Satu dokumen berversi dengan penulis tunggal, Validasi sebelum commit penuh., Alternatif Jurnal per perubahan dan rollback, Pertimbangan 0011. Snapshot AppSource dan MiniDock dinamis, Validasi sebelum commit penuh (+1 more)

### Community 23 - "Bukti kelayakan S01 dan RC1"
Cohesion: 0.60
Nodes (5): S16 T5 V5 · Lima menu dan pemilik Edit, S16 T5 V6 · Fokus, VoiceOver dan Reduce Motion, V5 · Lima menu Indonesia gagal, G04a · Kontrol, tema dan gerak, G05 · Lima menu Indonesia, Edit dan pintasan

## Knowledge Gaps
- **68 isolated node(s):** `AC-21 Geometri setelah perubahan layar`, `ViewId`, `Shell`, `Shell mandiri`, `Sisa proyeksi S02–S17 sebesar 534 jam aktif dan 24 jam cadangan` (+63 more)
  These have ≤1 connection - possible missing edges or undocumented components.
- **2 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `0004. Kontrak domain dan kepemilikan state · Accepted` connect `Pengujian profil aplikasi` to `Profil dan bootstrap native`, `Pengujian profil aplikasi`, `Alasan 0008. Navigasi, menu  · Satu Navigator dan satu peru`, `Keterlacakan persyaratan Blo · 28 skenario penerimaan`, `G00b · V1–V6 pada produk, ke · 0016. Stabilitas sesi dan ak`, `Pengujian profil aplikasi`, `Alasan 0008. Navigasi, menu  · Satu Navigator dan satu peru`, `Aturan Blood Workspace Shell · Commit lokal dengan Graphify`, `Bukti kelayakan S01 dan RC1`, `Aturan Blood Workspace Shell · Commit lokal dengan Graphify`?**
  _High betweenness centrality (0.134) - this node is a cross-community bridge._
- **Why does `Progres Blood Workspace Shell` connect `Aturan Blood Workspace Shell · Commit lokal dengan Graphify` to `Profil dan bootstrap native`, `Bukti kelayakan S01 dan RC1`, `Pengujian profil aplikasi`, `Aturan Blood Workspace Shell · Commit lokal dengan Graphify`, `Alasan 0008. Navigasi, menu  · Satu Navigator dan satu peru`, `Keterlacakan persyaratan Blo · 28 skenario penerimaan`, `Jejak RC5 Beranda`, `G00b · V1–V6 pada produk, ke · 0016. Stabilitas sesi dan ak`, `Pengujian profil aplikasi`, `Alasan 0008. Navigasi, menu  · Satu Navigator dan satu peru`, `Aturan Blood Workspace Shell · Commit lokal dengan Graphify`, `Bukti kelayakan S01 dan RC1`, `G00b · V1–V6 pada produk, ke · 0016. Stabilitas sesi dan ak`?**
  _High betweenness centrality (0.105) - this node is a cross-community bridge._
- **Why does `S01 · Bukti kelayakan native` connect `Bukti kelayakan S01 dan RC1` to `Aturan Blood Workspace Shell · Commit lokal dengan Graphify`, `Alasan 0008. Navigasi, menu  · Satu Navigator dan satu peru`, `Keterlacakan persyaratan Blo · 28 skenario penerimaan`, `G00b · V1–V6 pada produk, ke · 0016. Stabilitas sesi dan ak`, `Aturan Blood Workspace Shell · Commit lokal dengan Graphify`, `Bukti kelayakan S01 dan RC1`, `Aturan Blood Workspace Shell · Commit lokal dengan Graphify`, `Bukti kelayakan S01 dan RC1`?**
  _High betweenness centrality (0.103) - this node is a cross-community bridge._
- **Are the 3 inferred relationships involving `Shell.update` (e.g. with `Satu transaksi di loop shell` and `BUG-003 · Klik Kembali dari panel lama menutup panel pengganti`) actually correct?**
  _`Shell.update` has 3 INFERRED edges - model-reasoned connections that need verification._
- **What connects `AC-21 Geometri setelah perubahan layar`, `ViewId`, `Shell` to the rest of the system?**
  _68 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Profil dan bootstrap native` be split into smaller, more focused modules?**
  _Cohesion score 0.08197298884321785 - nodes in this community are weakly interconnected._
- **Should `Bukti kelayakan S01 dan RC1` be split into smaller, more focused modules?**
  _Cohesion score 0.0661128418137764 - nodes in this community are weakly interconnected._