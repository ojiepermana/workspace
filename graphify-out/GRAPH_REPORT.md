# Graph Report - workspace  (2026-12-31)

## Corpus Check
- 15 files · ~46,230 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 194 nodes · 472 edges · 8 communities
- Extraction: 97% EXTRACTED · 3% INFERRED · 0% AMBIGUOUS · INFERRED: 15 edges (avg confidence: 0.88)
- Token cost unavailable. The agent runtime did not report token usage.

## Community Hubs (Navigation)
- Progres, preferensi dan pemulihan
- Jendela dan navigasi
- Fondasi dan aturan proyek
- Kontrak domain shell
- Validasi dan kinerja rilis
- Integrasi aplikasi dan sesi
- Jadwal dan estimasi kerja
- Validasi dan penyimpanan data

## God Nodes (most connected - your core abstractions)
1. `PRD v1.1 Blood Workspace Shell` - 52 edges
2. `Timeline development Blood Workspace Shell` - 38 edges
3. `Keterlacakan persyaratan Blood Workspace Shell` - 36 edges
4. `Progres Blood Workspace Shell` - 35 edges
5. `Urutan development Blood Workspace Shell` - 31 edges
6. `0004. Kontrak domain dan kepemilikan state` - 27 edges
7. `0012. Sesi generik dan bukti AC-11` - 20 edges
8. `0010. Pemulihan jendela dan keluar aman` - 19 edges
9. `0016. Stabilitas sesi dan aksesibilitas` - 18 edges
10. `0011. Snapshot AppSource dan MiniDock dinamis` - 17 edges

## Surprising Connections (you probably didn't know these)
- `Snapshot kosong R` --semantically_similar_to--> `AppSnapshot`  [INFERRED] [semantically similar]
  docs/specs/0007-empty-home.md → plan/workpaces.md
- `Home → AddApps → Home` --semantically_similar_to--> `Destination`  [INFERRED] [semantically similar]
  docs/specs/0007-empty-home.md → plan/workpaces.md
- `MiniDock dinamis` --references--> `MiniDock`  [EXTRACTED]
  docs/specs/0011-app-source-snapshots/index.md → plan/workpaces.md
- `0011. Snapshot AppSource dan MiniDock dinamis` --references--> `AppSource`  [EXTRACTED]
  docs/specs/0011-app-source-snapshots/index.md → plan/workpaces.md
- `0012. Sesi generik dan bukti AC-11` --references--> `ContentHost`  [EXTRACTED]
  docs/specs/0012-generic-sessions/index.md → plan/workpaces.md

## Hyperedges (group relationships)
- **Profil kinerja rilis** — docs_specs_0017_release_validation_verify_startup_r, docs_specs_0017_release_validation_verify_cpu_idle_r, docs_specs_0017_release_validation_verify_memori_idle_r [EXTRACTED 1.00]
- **Kontrak identitas sesi** — plan_workpaces_appid, plan_workpaces_sessionid, plan_workpaces_viewid [EXTRACTED 1.00]
- **Identitas kontrol sesi** — docs_specs_0004_shell_domain_contracts_index_sessionid, docs_specs_0004_shell_domain_contracts_index_focuskey [EXTRACTED 1.00]

## Communities (8 total, 0 thin omitted)

### Community 0 - "Progres, preferensi dan pemulihan"
Cohesion: 0.10
Nodes (37): Scope: Blood Workspace Shell, Shell luring macOS Apple Silicon, Tracer Bullet, Workflow Beta dan GA, Preferensi dan pemulihan, S09 Preferensi lokal dan perlindungan berkas, S10 Pemulihan jendela dan keluar aman, Ketahanan dan penerimaan (+29 more)

### Community 1 - "Jendela dan navigasi"
Cohesion: 0.07
Nodes (37): Jendela dan alur shell, S05 Siklus jendela tunggal, S06 Token visual dan kontrol dasar, S07 Beranda kosong dan Tambah Aplikasi, S08 Navigasi, menu dan fokus, Verifikasi 0001, V1 Bundle arm64 luring, V2 Identitas jendela (+29 more)

### Community 2 - "Fondasi dan aturan proyek"
Cohesion: 0.09
Nodes (29): Blood UI untuk seluruh tampilan native, Bloodlang, Aturan Blood Workspace Shell, File graph portabel dalam commit yang sama, Pembaruan Graphify sebelum commit, Komponen khusus dari primitif Blood UI, Fondasi teknis dan kontrak, S01 Kelayakan teknis Blood Native UI (+21 more)

### Community 3 - "Kontrak domain shell"
Cohesion: 0.17
Nodes (25): AppId, 0004. Kontrak domain dan kepemilikan state, Entry, FocusKey, Satu transaksi di loop shell, SessionId, SourceState, ViewId (+17 more)

### Community 4 - "Validasi dan kinerja rilis"
Cohesion: 0.12
Nodes (24): S17 Validasi rilis mandiri, AC-23 Stabilitas dua sesi, 0017. Validasi rilis mandiri, G10 Regresi 28 AC, Pasangan kandidat bersih dengan bukti per build., Alternatif Validasi bertahap pada build harian, Pertimbangan 0017. Validasi rilis mandiri, Pasangan kandidat bersih dengan bukti per build (+16 more)

### Community 5 - "Integrasi aplikasi dan sesi"
Cohesion: 0.13
Nodes (21): Integrasi internal, S11 Snapshot AppSource dan MiniDock dinamis, S12 Sesi generik dan bukti AC-11, S13 Komposisi tampilan kontekstual, 0011. Snapshot AppSource dan MiniDock dinamis, Keputusan satu respons, MiniDock dinamis, AC-11 ID baru setelah build (+13 more)

### Community 6 - "Jadwal dan estimasi kerja"
Cohesion: 0.39
Nodes (12): Cadangan lingkungan dan bukti, Conservative · 758 jam aktif, batas hari 133, Timeline development Blood Workspace Shell, G00 · Keputusan kelayakan, G08a · Bukti modularitas AC-11, G10 · Akhir validasi rilis, Jalur kritis S01 hingga S17, Satu pengembang, 30 jam per minggu (+4 more)

### Community 7 - "Validasi dan penyimpanan data"
Cohesion: 0.22
Nodes (9): Satu dokumen berversi dengan penulis tunggal., Alternatif Berkas terpisah per kelompok, Pertimbangan 0009. Preferensi lokal dan perlindungan berkas, Satu dokumen berversi dengan penulis tunggal, Validasi sebelum commit penuh., Alternatif Jurnal per perubahan dan rollback, Pertimbangan 0011. Snapshot AppSource dan MiniDock dinamis, Validasi sebelum commit penuh (+1 more)

## Knowledge Gaps
- **28 isolated node(s):** `Keputusan satu respons`, `Shell`, `Shell mandiri`, `V1 Bundle arm64 luring`, `V2 Identitas jendela` (+23 more)
  These have ≤1 connection - possible missing edges or undocumented components.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `PRD v1.1 Blood Workspace Shell` connect `Kontrak domain shell` to `Progres, preferensi dan pemulihan`, `Jendela dan navigasi`, `Fondasi dan aturan proyek`, `Validasi dan kinerja rilis`, `Integrasi aplikasi dan sesi`, `Jadwal dan estimasi kerja`, `Validasi dan penyimpanan data`?**
  _High betweenness centrality (0.331) - this node is a cross-community bridge._
- **Why does `Keterlacakan persyaratan Blood Workspace Shell` connect `Validasi dan kinerja rilis` to `Progres, preferensi dan pemulihan`, `Jendela dan navigasi`, `Fondasi dan aturan proyek`, `Kontrak domain shell`, `Integrasi aplikasi dan sesi`, `Jadwal dan estimasi kerja`?**
  _High betweenness centrality (0.146) - this node is a cross-community bridge._
- **Why does `Timeline development Blood Workspace Shell` connect `Jadwal dan estimasi kerja` to `Progres, preferensi dan pemulihan`, `Jendela dan navigasi`, `Fondasi dan aturan proyek`, `Kontrak domain shell`, `Validasi dan kinerja rilis`, `Integrasi aplikasi dan sesi`?**
  _High betweenness centrality (0.142) - this node is a cross-community bridge._
- **What connects `Keputusan satu respons`, `Shell`, `Shell mandiri` to the rest of the system?**
  _28 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Progres, preferensi dan pemulihan` be split into smaller, more focused modules?**
  _Cohesion score 0.1006006006006006 - nodes in this community are weakly interconnected._
- **Should `Jendela dan navigasi` be split into smaller, more focused modules?**
  _Cohesion score 0.07207207207207207 - nodes in this community are weakly interconnected._
- **Should `Fondasi dan aturan proyek` be split into smaller, more focused modules?**
  _Cohesion score 0.09359605911330049 - nodes in this community are weakly interconnected._