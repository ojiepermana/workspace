# Graph Report - workspace  (2027-01-01)

## Corpus Check
- 8 files · ~52,869 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 237 nodes · 684 edges · 9 communities
- Extraction: 97% EXTRACTED · 3% INFERRED · 0% AMBIGUOUS · INFERRED: 20 edges (avg confidence: 0.88)
- Token cost unavailable. The agent runtime did not report token usage.

## Community Hubs (Navigation)
- Validasi dan kinerja rilis
- Integrasi aplikasi dan sesi
- Kontrak identitas dan aksi
- Eksperimen kelayakan native
- Preferensi dan pemulihan shell
- Aturan dan panduan proyek
- Kontrol dan gaya visual
- Jadwal dan estimasi kerja
- Validasi dan penyimpanan data

## God Nodes (most connected - your core abstractions)
1. `PRD v1.1 Blood Workspace Shell` - 53 edges
2. `Progres Blood Workspace Shell` - 45 edges
3. `Timeline development Blood Workspace Shell` - 42 edges
4. `Urutan development Blood Workspace Shell` - 38 edges
5. `Keterlacakan persyaratan Blood Workspace Shell` - 37 edges
6. `0004. Kontrak domain dan kepemilikan state` - 31 edges
7. `0012. Sesi generik dan bukti AC-11` - 26 edges
8. `0010. Pemulihan jendela dan keluar aman` - 22 edges
9. `0005. Siklus jendela tunggal` - 20 edges
10. `0015. Diagnostik lokal dan kegagalan simpan` - 20 edges

## Surprising Connections (you probably didn't know these)
- `Snapshot kosong R` --semantically_similar_to--> `AppSnapshot`  [INFERRED] [semantically similar]
  docs/specs/0007-empty-home.md → plan/workpaces.md
- `Home → AddApps → Home` --semantically_similar_to--> `Destination`  [INFERRED] [semantically similar]
  docs/specs/0007-empty-home.md → plan/workpaces.md
- `0004. Kontrak domain dan kepemilikan state` --references--> `Preferences`  [EXTRACTED]
  docs/specs/0004-shell-domain-contracts/index.md → plan/workpaces.md
- `Pertimbangan 0017. Validasi rilis mandiri` --rationale_for--> `PRD v1.1 Blood Workspace Shell`  [EXTRACTED]
  docs/specs/0017-release-validation/rationale.md → plan/workpaces.md
- `0004. Kontrak domain dan kepemilikan state` --references--> `AppSource`  [EXTRACTED]
  docs/specs/0004-shell-domain-contracts/index.md → plan/workpaces.md

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Enam keputusan review yang disetujui untuk perencanaan** — plan_development_progress_rc1, plan_development_progress_rc2, plan_development_progress_rc3, plan_development_progress_rc4, plan_development_progress_rc5, plan_development_progress_rc6 [EXTRACTED 1.00]
- **Tambahan 18 jam aktif pada S09, S13 dan S16** — docs_scope_preferences_s09_preferensi_lokal_dan_perlindungan_berkas, docs_scope_integration_s13_komposisi_tampilan_kontekstual, docs_scope_quality_s16_stabilitas_sesi_dan_aksesibilitas, plan_development_timeline_dampak_review [EXTRACTED 1.00]
- **Kontrak identitas sesi** — plan_workpaces_appid, plan_workpaces_sessionid, plan_workpaces_viewid [EXTRACTED 1.00]
- **Profil kinerja rilis** — docs_specs_0017_release_validation_verify_startup_r, docs_specs_0017_release_validation_verify_cpu_idle_r, docs_specs_0017_release_validation_verify_memori_idle_r [EXTRACTED 1.00]
- **Batas atas waktu respons max(tVisible, tAccepted) − t0** — docs_specs_0017_release_validation_verify_t0, docs_specs_0017_release_validation_verify_tvisible, docs_specs_0017_release_validation_verify_taccepted [EXTRACTED 1.00]
- **Identitas fokus kontrol sesi dan ikon** — docs_specs_0004_shell_domain_contracts_index_sessionid, docs_specs_0004_shell_domain_contracts_index_focuskey, docs_specs_0004_shell_domain_contracts_index_appid, docs_specs_0004_shell_domain_contracts_index_generation [EXTRACTED 1.00]

## Communities (9 total, 0 thin omitted)

### Community 0 - "Validasi dan kinerja rilis"
Cohesion: 0.10
Nodes (40): S16 Stabilitas sesi dan aksesibilitas, S17 Validasi rilis mandiri, AC-28 Pemulihan slot kontekstual, AC-23 Stabilitas dua sesi, AC-24 Pelepasan seluruh sesi, AC-26 Aksesibilitas, Alternatif Pengamatan proses dan pengujian manual saja, 0016. Stabilitas sesi dan aksesibilitas (+32 more)

### Community 1 - "Integrasi aplikasi dan sesi"
Cohesion: 0.14
Nodes (31): S04 Kontrak domain dan kepemilikan state, Integrasi internal, S11 Snapshot AppSource dan MiniDock dinamis, S12 Sesi generik dan bukti AC-11, S13 Komposisi tampilan kontekstual, S08 Navigasi, menu dan fokus, 0011. Snapshot AppSource dan MiniDock dinamis, Keputusan satu respons (+23 more)

### Community 2 - "Kontrak identitas dan aksi"
Cohesion: 0.14
Nodes (31): AppId, 0004. Kontrak domain dan kepemilikan state, Entry, FocusKey, generation, mountSeq, RC2 · Masa berlaku intent dan aksi, Satu transaksi di loop shell (+23 more)

### Community 3 - "Eksperimen kelayakan native"
Cohesion: 0.09
Nodes (29): S01 Kelayakan teknis Blood Native UI, 0001. Kelayakan teknis Blood Native UI, Runner dengan kebijakan eksplisit, Alasan 0001. Kelayakan teknis Blood Native UI, Loop langsung melalui ui.Window, Runner dengan kebijakan eksplisit, Verifikasi 0001, V1 Bundle arm64 luring (+21 more)

### Community 4 - "Preferensi dan pemulihan shell"
Cohesion: 0.14
Nodes (29): Preferensi dan pemulihan, S09 Preferensi lokal dan perlindungan berkas, S10 Pemulihan jendela dan keluar aman, Ketahanan dan penerimaan, S14 Pemulihan sumber dan sesi, S15 Diagnostik lokal dan kegagalan simpan, V3 Penundaan keluar, AwaitChoice (+21 more)

### Community 5 - "Aturan dan panduan proyek"
Cohesion: 0.10
Nodes (28): Blood UI untuk seluruh tampilan native, Bloodlang, Aturan Blood Workspace Shell, File graph portabel dalam commit yang sama, Pembaruan Graphify sebelum commit, Komponen khusus dari primitif Blood UI, Fondasi teknis dan kontrak, S02 Fondasi proyek dan bundle (+20 more)

### Community 6 - "Kontrol dan gaya visual"
Cohesion: 0.10
Nodes (28): Jendela dan alur shell, S05 Siklus jendela tunggal, S06 Token visual dan kontrol dasar, S07 Beranda kosong dan Tambah Aplikasi, ClosePolicy.Ask, 0005. Siklus jendela tunggal, Izin input jendela, Pengendali per sumber event (+20 more)

### Community 7 - "Jadwal dan estimasi kerja"
Cohesion: 0.47
Nodes (11): Cadangan lingkungan dan bukti, Conservative · 794 jam aktif, batas hari 139, Dampak enam keputusan review pada estimasi Realistic, Timeline development Blood Workspace Shell, G00 · Keputusan kelayakan, G08a · Bukti modularitas AC-11, Jalur kritis S01 hingga S17 · 456 jam pada Realistic, Satu pengembang, 30 jam per minggu (+3 more)

### Community 8 - "Validasi dan penyimpanan data"
Cohesion: 0.22
Nodes (9): Satu dokumen berversi dengan penulis tunggal., Alternatif Berkas terpisah per kelompok, Pertimbangan 0009. Preferensi lokal dan perlindungan berkas, Satu dokumen berversi dengan penulis tunggal, Validasi sebelum commit penuh., Alternatif Jurnal per perubahan dan rollback, Pertimbangan 0011. Snapshot AppSource dan MiniDock dinamis, Validasi sebelum commit penuh (+1 more)

## Knowledge Gaps
- **24 isolated node(s):** `Shell`, `Shell mandiri`, `Target R dan U`, `Bloodlang`, `Fokus terlihat` (+19 more)
  These have ≤1 connection - possible missing edges or undocumented components.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `PRD v1.1 Blood Workspace Shell` connect `Kontrak identitas dan aksi` to `Validasi dan kinerja rilis`, `Integrasi aplikasi dan sesi`, `Eksperimen kelayakan native`, `Preferensi dan pemulihan shell`, `Aturan dan panduan proyek`, `Kontrol dan gaya visual`, `Jadwal dan estimasi kerja`, `Validasi dan penyimpanan data`?**
  _High betweenness centrality (0.261) - this node is a cross-community bridge._
- **Why does `Progres Blood Workspace Shell` connect `Aturan dan panduan proyek` to `Validasi dan kinerja rilis`, `Integrasi aplikasi dan sesi`, `Kontrak identitas dan aksi`, `Eksperimen kelayakan native`, `Preferensi dan pemulihan shell`, `Kontrol dan gaya visual`, `Jadwal dan estimasi kerja`?**
  _High betweenness centrality (0.171) - this node is a cross-community bridge._
- **Why does `Timeline development Blood Workspace Shell` connect `Jadwal dan estimasi kerja` to `Validasi dan kinerja rilis`, `Integrasi aplikasi dan sesi`, `Kontrak identitas dan aksi`, `Eksperimen kelayakan native`, `Preferensi dan pemulihan shell`, `Aturan dan panduan proyek`, `Kontrol dan gaya visual`?**
  _High betweenness centrality (0.143) - this node is a cross-community bridge._
- **What connects `Shell`, `Shell mandiri`, `Target R dan U` to the rest of the system?**
  _24 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Validasi dan kinerja rilis` be split into smaller, more focused modules?**
  _Cohesion score 0.09615384615384616 - nodes in this community are weakly interconnected._
- **Should `Integrasi aplikasi dan sesi` be split into smaller, more focused modules?**
  _Cohesion score 0.13763440860215054 - nodes in this community are weakly interconnected._
- **Should `Kontrak identitas dan aksi` be split into smaller, more focused modules?**
  _Cohesion score 0.13763440860215054 - nodes in this community are weakly interconnected._