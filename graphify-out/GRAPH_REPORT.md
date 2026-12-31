# Graph Report - workspace  (2026-12-31)

## Corpus Check
- Corpus is ~38,563 words - fits in a single context window. You may not need a graph.

## Summary
- 187 nodes · 384 edges · 7 communities
- Extraction: 96% EXTRACTED · 4% INFERRED · 0% AMBIGUOUS · INFERRED: 15 edges (avg confidence: 0.88)
- Token cost unavailable. The agent runtime did not report token usage.

## Community Hubs (Navigation)
- Integrasi aplikasi dan sesi
- Jendela dan navigasi
- Fondasi dan tahapan pengembangan
- Pemulihan dan validasi rilis
- Preferensi dan diagnostik lokal
- Kontrak domain shell
- Jadwal dan estimasi kerja

## God Nodes (most connected - your core abstractions)
1. `PRD v1.1 Blood Workspace Shell` - 49 edges
2. `Timeline development Blood Workspace Shell` - 36 edges
3. `Urutan development Blood Workspace Shell` - 29 edges
4. `0004. Kontrak domain dan kepemilikan state` - 25 edges
5. `0010. Pemulihan jendela dan keluar aman` - 18 edges
6. `0012. Sesi generik dan bukti AC-11` - 17 edges
7. `0016. Stabilitas sesi dan aksesibilitas` - 17 edges
8. `Jendela dan alur shell` - 15 edges
9. `0005. Siklus jendela tunggal` - 15 edges
10. `0011. Snapshot AppSource dan MiniDock dinamis` - 15 edges

## Surprising Connections (you probably didn't know these)
- `Fondasi teknis dan kontrak` --references--> `PRD v1.1 Blood Workspace Shell`  [EXTRACTED]
  docs/scope/foundation.md → plan/workpaces.md
- `Timeline development Blood Workspace Shell` --references--> `Fondasi teknis dan kontrak`  [EXTRACTED]
  plan/development-timeline.md → docs/scope/foundation.md
- `Scope: Blood Workspace Shell` --references--> `Timeline development Blood Workspace Shell`  [EXTRACTED]
  docs/scope/index.md → plan/development-timeline.md
- `Scope: Blood Workspace Shell` --references--> `PRD v1.1 Blood Workspace Shell`  [EXTRACTED]
  docs/scope/index.md → plan/workpaces.md
- `Urutan development Blood Workspace Shell` --references--> `Integrasi internal`  [EXTRACTED]
  plan/development-order.md → docs/scope/integration.md

## Hyperedges (group relationships)
- **Identitas kontrol sesi** — docs_specs_0004_shell_domain_contracts_index_sessionid, docs_specs_0004_shell_domain_contracts_index_focuskey, docs_specs_0004_shell_domain_contracts_index_navigator [EXTRACTED 1.00]
- **Kontrak identitas sesi** — plan_workpaces_appid, plan_workpaces_sessionid, plan_workpaces_viewid [EXTRACTED 1.00]
- **Profil kinerja rilis** — docs_specs_0017_release_validation_verify_startup_r, docs_specs_0017_release_validation_verify_cpu_idle_r, docs_specs_0017_release_validation_verify_memori_idle_r [EXTRACTED 1.00]

## Communities (7 total, 0 thin omitted)

### Community 0 - "Integrasi aplikasi dan sesi"
Cohesion: 0.08
Nodes (44): Integrasi internal, S11 Snapshot AppSource dan MiniDock dinamis, S12 Sesi generik dan bukti AC-11, S13 Komposisi tampilan kontekstual, 0011. Snapshot AppSource dan MiniDock dinamis, Keputusan satu respons, MiniDock dinamis, Validasi sebelum commit penuh. (+36 more)

### Community 1 - "Jendela dan navigasi"
Cohesion: 0.07
Nodes (39): Jendela dan alur shell, S05 Siklus jendela tunggal, S06 Token visual dan kontrol dasar, S07 Beranda kosong dan Tambah Aplikasi, S08 Navigasi, menu dan fokus, ClosePolicy.Ask, Verifikasi 0001, V1 Bundle arm64 luring (+31 more)

### Community 2 - "Fondasi dan tahapan pengembangan"
Cohesion: 0.11
Nodes (26): Fondasi teknis dan kontrak, S01 Kelayakan teknis Blood Native UI, S02 Fondasi proyek dan bundle, S03 Standar kode dan pemeriksaan lokal, S04 Kontrak domain dan kepemilikan state, Scope: Blood Workspace Shell, Shell luring macOS Apple Silicon, Tracer Bullet (+18 more)

### Community 3 - "Pemulihan dan validasi rilis"
Cohesion: 0.10
Nodes (26): Ketahanan dan penerimaan, S14 Pemulihan sumber dan sesi, S15 Diagnostik lokal dan kegagalan simpan, S16 Stabilitas sesi dan aksesibilitas, S17 Validasi rilis mandiri, AC-28 Pemulihan slot kontekstual, AC-23 Stabilitas dua sesi, AC-24 Pelepasan seluruh sesi (+18 more)

### Community 4 - "Preferensi dan diagnostik lokal"
Cohesion: 0.14
Nodes (20): Preferensi dan pemulihan, S09 Preferensi lokal dan perlindungan berkas, S10 Pemulihan jendela dan keluar aman, 0009. Preferensi lokal dan perlindungan berkas, preferences.json, Satu dokumen berversi dengan penulis tunggal., Alternatif Berkas terpisah per kelompok, Pertimbangan 0009. Preferensi lokal dan perlindungan berkas (+12 more)

### Community 5 - "Kontrak domain shell"
Cohesion: 0.16
Nodes (20): AppDescriptor, AppId, AppSnapshot, AppSource, ContentHost, Destination, 0004. Kontrak domain dan kepemilikan state, Entry (+12 more)

### Community 6 - "Jadwal dan estimasi kerja"
Cohesion: 0.39
Nodes (12): Cadangan lingkungan dan bukti, Conservative · 758 jam aktif, batas hari 133, Timeline development Blood Workspace Shell, G00 · Keputusan kelayakan, G08a · Bukti modularitas AC-11, G10 · Akhir validasi rilis, Jalur kritis S01 hingga S17, Satu pengembang, 30 jam per minggu (+4 more)

## Knowledge Gaps
- **28 isolated node(s):** `Shell luring macOS Apple Silicon`, `Tracer Bullet`, `Workflow Beta dan GA`, `V1 Bundle arm64 luring`, `V2 Identitas jendela` (+23 more)
  These have ≤1 connection - possible missing edges or undocumented components.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `PRD v1.1 Blood Workspace Shell` connect `Integrasi aplikasi dan sesi` to `Jendela dan navigasi`, `Fondasi dan tahapan pengembangan`, `Pemulihan dan validasi rilis`, `Preferensi dan diagnostik lokal`, `Kontrak domain shell`, `Jadwal dan estimasi kerja`?**
  _High betweenness centrality (0.407) - this node is a cross-community bridge._
- **Why does `Timeline development Blood Workspace Shell` connect `Jadwal dan estimasi kerja` to `Integrasi aplikasi dan sesi`, `Jendela dan navigasi`, `Fondasi dan tahapan pengembangan`, `Pemulihan dan validasi rilis`, `Preferensi dan diagnostik lokal`, `Kontrak domain shell`?**
  _High betweenness centrality (0.198) - this node is a cross-community bridge._
- **Why does `0004. Kontrak domain dan kepemilikan state` connect `Kontrak domain shell` to `Integrasi aplikasi dan sesi`, `Jendela dan navigasi`, `Fondasi dan tahapan pengembangan`, `Jadwal dan estimasi kerja`?**
  _High betweenness centrality (0.171) - this node is a cross-community bridge._
- **What connects `Shell luring macOS Apple Silicon`, `Tracer Bullet`, `Workflow Beta dan GA` to the rest of the system?**
  _28 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Integrasi aplikasi dan sesi` be split into smaller, more focused modules?**
  _Cohesion score 0.07716701902748414 - nodes in this community are weakly interconnected._
- **Should `Jendela dan navigasi` be split into smaller, more focused modules?**
  _Cohesion score 0.06747638326585695 - nodes in this community are weakly interconnected._
- **Should `Fondasi dan tahapan pengembangan` be split into smaller, more focused modules?**
  _Cohesion score 0.11384615384615385 - nodes in this community are weakly interconnected._