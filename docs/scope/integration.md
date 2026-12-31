# Integrasi internal

[Indeks dan workflow](index.md) · [PRD v1.1](../../plan/workpaces.md) · Satu nomor S per feature. Dependency wajib dan saran integrasi memakai nomor tersebut.

## Slice 5

<a id="s11"></a>

### 11. Snapshot AppSource dan MiniDock dinamis · in-progress

Hubungkan daftar uji dalam memori ke empat keadaan Beranda dan rel berdasarkan ID. Pertahankan daftar terakhir saat pembaruan bermasalah.

**Done when:** Revisi, duplikasi, urutan, ikon dan jumlah benar. Keyboard menjangkau 100 entri dan perubahan daftar tidak membuka sesi. Setiap perubahan sumber U meminta pembacaan baru melalui jalur yang sama dengan startup dan retry.

S11 · PRD §4.1, 5.2, 7.2, 7.3 · Wajib S08 · Disarankan S09  
SH-02, SH-03, SH-04, SH-07, SH-08, SH-10, SH-11, SH-13, SH-15 · AC-04, AC-06, AC-08, AC-09, AC-11, AC-14, AC-15, AC-18, AC-26

- [x] Design it (spec): `/architect Snapshot AppSource dan MiniDock dinamis`
- [ ] Build it: `/develop Snapshot AppSource dan MiniDock dinamis`
   - [ ] Sumber U, pembacaan ulang dan ID baru (AC-04, AC-09, AC-11)
   - [ ] Penerimaan snapshot yang tepercaya (AC-04, AC-06, AC-14, AC-15, AC-18)
   - [ ] Rel panjang dengan fokus stabil (AC-06, AC-08, AC-26)
- [ ] Verify it: `/check verify Snapshot AppSource dan MiniDock dinamis`
- [ ] Test it: `/test Snapshot AppSource dan MiniDock dinamis`

Spec [0011](../specs/0011-app-source-snapshots/index.md)

## Slice 6

<a id="s12"></a>

### 12. Sesi generik dan bukti AC-11 · in-progress

Hubungkan satu ViewProvider sinkron khusus uji dengan Navigator dan ContentHost. Buktikan ID baru setelah build pada inti yang sama.

**Done when:** C dapat ditambah, diedit, dipindah dan dihapus pada binary yang sama. Nilai A dan B utuh dan pelepasan tepat sekali. Penggerak uji dapat mengganti data saat proses berjalan. Aktivasi lama tidak mengenai pendaftaran baru.

S12 · PRD §4.4, 5.1, 7.1, 7.2, 7.3, 7.4, 9.2 · Wajib S11 · Disarankan S10  
SH-04, SH-05, SH-06, SH-07, SH-08, SH-10, SH-13, SH-14, SH-15, SH-17 · AC-05, AC-06, AC-07, AC-08, AC-11, AC-12, AC-13, AC-17, AC-18, AC-19, AC-22, AC-23, AC-24, AC-26, AC-27

- [x] Design it (spec): `/architect Sesi generik dan bukti AC-11`
- [ ] Build it: `/develop Sesi generik dan bukti AC-11`
   - [ ] Sesi sinkron dan pergantian tujuan (AC-05, AC-06, AC-07, AC-08, AC-11, AC-17, AC-18, AC-19, AC-22, AC-26, AC-27)
   - [ ] Pelepasan, identitas baru dan penolakan aktivasi lama (AC-07, AC-12, AC-13, AC-18, AC-24)
   - [ ] Bukti modularitas dalam satu binary (AC-06, AC-11, AC-19)
   - [ ] Regresi siklus dan beban (AC-22, AC-23, AC-24)
- [ ] Verify it: `/check verify Sesi generik dan bukti AC-11`
- [ ] Test it: `/test Sesi generik dan bukti AC-11`

Spec [0012](../specs/0012-generic-sessions/index.md)

## Slice 7

<a id="s13"></a>

### 13. Komposisi tampilan kontekstual · in-progress

Uji dua susunan dari penyedia yang sama. Tukar kontribusi visual, aksi, status dan fokus bersama tujuan.

**Done when:** Setiap ruang opsional kembali penuh saat dilepas. Panel, bilah tersembunyi dan ukuran minimum tidak menyisakan aksi atau fokus lama. Nama terbaru tampil dan aksi usang ditolak meski SessionId tetap sama.

S13 · PRD §4.4, 5.1, 5.3, 5.4, 7.4 · Wajib S12  
SH-05, SH-06, SH-07, SH-10, SH-15, SH-16, SH-18 · AC-05, AC-06, AC-16, AC-17, AC-19, AC-26, AC-28

- [x] Design it (spec): `/architect Komposisi tampilan kontekstual`
- [ ] Build it: `/develop Komposisi tampilan kontekstual`
   - [ ] Dua susunan dan judul mengikuti descriptor terbaru (AC-05, AC-06, AC-28)
   - [ ] Pelepasan ruang, aksi dan fokus (AC-16, AC-17, AC-19, AC-26, AC-28)
- [ ] Verify it: `/check verify Komposisi tampilan kontekstual`
- [ ] Test it: `/test Komposisi tampilan kontekstual`

Spec [0013](../specs/0013-contextual-composition.md)
