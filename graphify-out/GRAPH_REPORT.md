# Graph Report - workspace  (2026-12-31)

## Corpus Check
- 39 files · ~50,719 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 221 nodes · 644 edges · 9 communities
- Extraction: 97% EXTRACTED · 3% INFERRED · 0% AMBIGUOUS · INFERRED: 20 edges (avg confidence: 0.88)
- Token cost unavailable. The agent runtime did not report token usage.

## Community Hubs (Navigation)
- Perencanaan dan pemulihan shell
- Validasi dan kinerja rilis
- Kontrak identitas dan aksi
- Integrasi aplikasi dan sesi
- Fondasi dan kelayakan native
- Aturan proyek dan kontrol visual
- Navigasi dan perutean input
- Jadwal dan estimasi kerja
- Penyimpanan preferensi lokal

## God Nodes (most connected - your core abstractions)
1. `PRD v1.1 Blood Workspace Shell` - 52 edges
2. `Progres Blood Workspace Shell` - 43 edges
3. `Timeline development Blood Workspace Shell` - 39 edges
4. `Urutan development Blood Workspace Shell` - 37 edges
5. `Keterlacakan persyaratan Blood Workspace Shell` - 36 edges
6. `0004. Kontrak domain dan kepemilikan state` - 31 edges
7. `0012. Sesi generik dan bukti AC-11` - 25 edges
8. `0010. Pemulihan jendela dan keluar aman` - 22 edges
9. `0016. Stabilitas sesi dan aksesibilitas` - 20 edges
10. `0005. Siklus jendela tunggal` - 20 edges

## Surprising Connections (you probably didn't know these)
- `Snapshot kosong R` --semantically_similar_to--> `AppSnapshot`  [INFERRED] [semantically similar]
  docs/specs/0007-empty-home.md → plan/workpaces.md
- `Home → AddApps → Home` --semantically_similar_to--> `Destination`  [INFERRED] [semantically similar]
  docs/specs/0007-empty-home.md → plan/workpaces.md
- `0004. Kontrak domain dan kepemilikan state` --references--> `Preferences`  [EXTRACTED]
  docs/specs/0004-shell-domain-contracts/index.md → plan/workpaces.md
- `Alasan 0008. Navigasi, menu dan fokus` --references--> `PRD v1.1 Blood Workspace Shell`  [EXTRACTED]
  docs/specs/0008-navigation-input/rationale.md → plan/workpaces.md
- `0002. Fondasi proyek dan bundle` --references--> `PRD v1.1 Blood Workspace Shell`  [EXTRACTED]
  docs/specs/0002-project-foundation/index.md → plan/workpaces.md

## Hyperedges (group relationships)
- **Profil kinerja rilis** — docs_specs_0017_release_validation_verify_startup_r, docs_specs_0017_release_validation_verify_cpu_idle_r, docs_specs_0017_release_validation_verify_memori_idle_r [EXTRACTED 1.00]
- **Identitas fokus kontrol sesi dan ikon** — docs_specs_0004_shell_domain_contracts_index_sessionid, docs_specs_0004_shell_domain_contracts_index_focuskey, docs_specs_0004_shell_domain_contracts_index_appid, docs_specs_0004_shell_domain_contracts_index_generation [EXTRACTED 1.00]
- **Batas atas waktu respons max(tVisible, tAccepted) − t0** — docs_specs_0017_release_validation_verify_t0, docs_specs_0017_release_validation_verify_tvisible, docs_specs_0017_release_validation_verify_taccepted [EXTRACTED 1.00]
- **Enam keputusan review yang disetujui untuk perencanaan** — plan_development_progress_rc1, plan_development_progress_rc2, plan_development_progress_rc3, plan_development_progress_rc4, plan_development_progress_rc5, plan_development_progress_rc6 [EXTRACTED 1.00]
- **Tambahan 18 jam aktif pada S09, S13 dan S16** — docs_scope_preferences_s09_preferensi_lokal_dan_perlindungan_berkas, docs_scope_integration_s13_komposisi_tampilan_kontekstual, docs_scope_quality_s16_stabilitas_sesi_dan_aksesibilitas, plan_development_timeline_dampak_review [EXTRACTED 1.00]
- **Kontrak identitas sesi** — plan_workpaces_appid, plan_workpaces_sessionid, plan_workpaces_viewid [EXTRACTED 1.00]

## Communities (9 total, 0 thin omitted)

### Community 0 - "Perencanaan dan pemulihan shell"
Cohesion: 0.10
Nodes (45): Scope: Blood Workspace Shell, Shell luring macOS Apple Silicon, Tracer Bullet, Workflow Beta dan GA, Preferensi dan pemulihan, S09 Preferensi lokal dan perlindungan berkas, S10 Pemulihan jendela dan keluar aman, Ketahanan dan penerimaan (+37 more)

### Community 1 - "Validasi dan kinerja rilis"
Cohesion: 0.10
Nodes (40): S16 Stabilitas sesi dan aksesibilitas, S17 Validasi rilis mandiri, Home → AddApps → Home, AC-23 Stabilitas dua sesi, AC-26 Aksesibilitas, Alternatif Pengamatan proses dan pengujian manual saja, 0016. Stabilitas sesi dan aksesibilitas, Jejak siklus deterministik dan pengujian perangkat (+32 more)

### Community 2 - "Kontrak identitas dan aksi"
Cohesion: 0.11
Nodes (36): AppId, 0004. Kontrak domain dan kepemilikan state, Entry, FocusKey, generation, mountSeq, RC2 · Masa berlaku intent dan aksi, Satu transaksi di loop shell (+28 more)

### Community 3 - "Integrasi aplikasi dan sesi"
Cohesion: 0.14
Nodes (31): Integrasi internal, S11 Snapshot AppSource dan MiniDock dinamis, S12 Sesi generik dan bukti AC-11, S13 Komposisi tampilan kontekstual, S14 Pemulihan sumber dan sesi, 0011. Snapshot AppSource dan MiniDock dinamis, Keputusan satu respons, RC4 · Pemicu pembacaan dalam proses (+23 more)

### Community 4 - "Fondasi dan kelayakan native"
Cohesion: 0.10
Nodes (27): Fondasi teknis dan kontrak, S01 Kelayakan teknis Blood Native UI, S02 Fondasi proyek dan bundle, S03 Standar kode dan pemeriksaan lokal, S04 Kontrak domain dan kepemilikan state, ClosePolicy.Ask, 0001. Kelayakan teknis Blood Native UI, Runner dengan kebijakan eksplisit (+19 more)

### Community 5 - "Aturan proyek dan kontrol visual"
Cohesion: 0.14
Nodes (16): Blood UI untuk seluruh tampilan native, Bloodlang, Aturan Blood Workspace Shell, File graph portabel dalam commit yang sama, Pembaruan Graphify sebelum commit, Komponen khusus dari primitif Blood UI, S06 Token visual dan kontrol dasar, V6 VoiceOver dan Reduce Motion (+8 more)

### Community 6 - "Navigasi dan perutean input"
Cohesion: 0.20
Nodes (11): S08 Navigasi, menu dan fokus, V5 Perutean menu, Izin input jendela, 0008. Navigasi, menu dan fokus, Intent bersama, Pencabutan input tersembunyi, Prioritas input, Satu Navigator dan satu perute input (+3 more)

### Community 7 - "Jadwal dan estimasi kerja"
Cohesion: 0.47
Nodes (11): Cadangan lingkungan dan bukti, Conservative · 788 jam aktif, batas hari 138, Dampak enam keputusan review pada estimasi Realistic, Timeline development Blood Workspace Shell, G00 · Keputusan kelayakan, G08a · Bukti modularitas AC-11, Jalur kritis S01 hingga S17 · 450 jam pada Realistic, Satu pengembang, 30 jam per minggu (+3 more)

### Community 8 - "Penyimpanan preferensi lokal"
Cohesion: 0.50
Nodes (4): Satu dokumen berversi dengan penulis tunggal., Alternatif Berkas terpisah per kelompok, Pertimbangan 0009. Preferensi lokal dan perlindungan berkas, Satu dokumen berversi dengan penulis tunggal

## Knowledge Gaps
- **22 isolated node(s):** `Target R dan U`, `Shell`, `Shell mandiri`, `Fokus terlihat`, `Sasaran 44 × 44 pt` (+17 more)
  These have ≤1 connection - possible missing edges or undocumented components.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `PRD v1.1 Blood Workspace Shell` connect `Kontrak identitas dan aksi` to `Perencanaan dan pemulihan shell`, `Validasi dan kinerja rilis`, `Integrasi aplikasi dan sesi`, `Fondasi dan kelayakan native`, `Aturan proyek dan kontrol visual`, `Navigasi dan perutean input`, `Jadwal dan estimasi kerja`, `Penyimpanan preferensi lokal`?**
  _High betweenness centrality (0.282) - this node is a cross-community bridge._
- **Why does `Progres Blood Workspace Shell` connect `Perencanaan dan pemulihan shell` to `Validasi dan kinerja rilis`, `Kontrak identitas dan aksi`, `Integrasi aplikasi dan sesi`, `Fondasi dan kelayakan native`, `Aturan proyek dan kontrol visual`, `Navigasi dan perutean input`, `Jadwal dan estimasi kerja`?**
  _High betweenness centrality (0.152) - this node is a cross-community bridge._
- **Why does `Timeline development Blood Workspace Shell` connect `Jadwal dan estimasi kerja` to `Perencanaan dan pemulihan shell`, `Validasi dan kinerja rilis`, `Kontrak identitas dan aksi`, `Integrasi aplikasi dan sesi`, `Fondasi dan kelayakan native`, `Aturan proyek dan kontrol visual`, `Navigasi dan perutean input`?**
  _High betweenness centrality (0.118) - this node is a cross-community bridge._
- **What connects `Target R dan U`, `Shell`, `Shell mandiri` to the rest of the system?**
  _22 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Perencanaan dan pemulihan shell` be split into smaller, more focused modules?**
  _Cohesion score 0.10202020202020202 - nodes in this community are weakly interconnected._
- **Should `Validasi dan kinerja rilis` be split into smaller, more focused modules?**
  _Cohesion score 0.1 - nodes in this community are weakly interconnected._
- **Should `Kontrak identitas dan aksi` be split into smaller, more focused modules?**
  _Cohesion score 0.11428571428571428 - nodes in this community are weakly interconnected._