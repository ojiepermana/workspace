# Preferensi dan pemulihan

[Indeks dan workflow](index.md) · [PRD v1.1](../../plan/workpaces.md) · Satu nomor S per feature. Dependency wajib dan saran integrasi memakai nomor tersebut.

## Slice 3

<a id="s09"></a>

### 9. Preferensi lokal dan perlindungan berkas · in-progress

Simpan pilihan bilah status secara atomik dan sediakan pemulihan lokal. Jangan simpan panel, daftar atau sesi.

**Done when:** Pilihan pulih saat mulai ulang. Data rusak diamankan, versi asing dan preferensi asli pada mode sementara tetap identik. Backup terkonfirmasi bertahan setelah dua kegagalan SyncDir dengan peluncuran ulang di antaranya.

S09 · PRD §4.2, 7.2, 7.5, 8.1 · Wajib S08  
SH-09, SH-19 · AC-03, AC-09, AC-20, AC-25

- [x] Design it (spec): `/architect Preferensi lokal dan perlindungan berkas`
- [ ] Build it: `/develop Preferensi lokal dan perlindungan berkas`
   - [ ] Nilai aktif dan isolasi profil (AC-03, AC-25)
   - [ ] Commit dan perlindungan backup saat retry lintas proses (AC-03, AC-09, AC-20)
   - [ ] Peluncuran default sementara (AC-09, AC-25)
- [ ] Verify it: `/check verify Preferensi lokal dan perlindungan berkas`
- [ ] Test it: `/test Preferensi lokal dan perlindungan berkas`

Spec [0009](../specs/0009-local-preferences/index.md)

## Slice 4

<a id="s10"></a>

### 10. Pemulihan jendela dan keluar aman · in-progress

Pulihkan posisi dan ukuran normal pada layar yang tersedia. Gabungkan simpan tertunda dengan prosedur keluar.

**Done when:** Pindah tanpa resize dan perubahan monitor aman. Gagal simpan menawarkan dua pilihan sebelum sesi dilepas sekali. Kedua pilihan dapat dicapai dengan keyboard setelah Cmd+Q dari kondisi minimize.

S10 · PRD §4.2, 4.3, 7.5 · Wajib S09, S05  
SH-01, SH-09, SH-14, SH-19 · AC-03, AC-20, AC-21, AC-22, AC-24

- [x] Design it (spec): `/architect Pemulihan jendela dan keluar aman`
- [ ] Build it: `/develop Pemulihan jendela dan keluar aman`
   - [ ] Frame normal pulih lintas layar (AC-03, AC-21)
   - [ ] Flush dan keputusan keluar pada jendela yang dipulihkan (AC-20, AC-22, AC-24)
- [ ] Verify it: `/check verify Pemulihan jendela dan keluar aman`
- [ ] Test it: `/test Pemulihan jendela dan keluar aman`

Spec [0010](../specs/0010-window-restoration.md)
