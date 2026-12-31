# Jendela dan alur shell

[Indeks dan workflow](index.md) · [PRD v1.1](../../plan/workpaces.md) · Satu nomor S per feature. Dependency wajib dan saran integrasi memakai nomor tersebut.

## Foundation

<a id="s05"></a>

### 5. Siklus jendela tunggal · in-progress

Hubungkan satu jendela native dengan perintah proses, geometri normal dan izin input. Penyimpanan menyusul.

**Done when:** Buka ulang, Dock, hide, minimize, fullscreen, sleep dan wake menjaga konteks. Ketiga aksi keluar melalui satu prosedur. Saat keluar menunggu keputusan, Dock dapat memfokuskan modal di jendela yang sama.

S05 · PRD §3.1, 4.3, 5.1, 7.5 · Wajib S04  
SH-01, SH-06, SH-09, SH-17 · AC-01, AC-03, AC-19, AC-20, AC-21, AC-22

- [x] Design it (spec): `/architect Siklus jendela tunggal`
- [ ] Build it: `/develop Siklus jendela tunggal`
   - [ ] Satu jendela dan izin interaksi (AC-01, AC-19, AC-22)
   - [ ] Frame normal, modal terjangkau dan keluar sekali (AC-03, AC-20, AC-21, AC-22)
- [ ] Verify it: `/check verify Siklus jendela tunggal`
- [ ] Test it: `/test Siklus jendela tunggal`

Spec [0005](../specs/0005-window-lifecycle.md)

<a id="s06"></a>

### 6. Token visual dan kontrol dasar · in-progress

Satukan gaya, bahasa, tema dan perilaku kontrol shell. Batasi pada komponen bersama.

**Done when:** Kontrol terbaca dalam dua tema di Retina dan ukuran minimum. Fokus berbeda dari pilihan dan Reduce Motion dihormati.

S06 · PRD §5.1, 5.2, 5.3, 5.4, 8.1 · Wajib S04 · Disarankan S05  
SH-03, SH-10, SH-16, SH-18 · AC-02, AC-08, AC-26, AC-28

- [x] Design it (spec): `/architect Token visual dan kontrol dasar`
- [ ] Build it: `/develop Token visual dan kontrol dasar`
   - [ ] Token dan kamus Indonesia (AC-02, AC-26)
   - [ ] Kontrol adaptif dan fokus terbaca (AC-08, AC-26, AC-28)
- [ ] Verify it: `/check verify Token visual dan kontrol dasar`
- [ ] Test it: `/test Token visual dan kontrol dasar`

Spec [0006](../specs/0006-visual-controls.md)

## Slice 1

<a id="s07"></a>

### 7. Beranda kosong dan Tambah Aplikasi · in-progress

Hubungkan sumber kosong rilis ke MiniDock, toolbar, ContentHost dan status. Gunakan Navigator untuk perjalanan pertama dari dua pemicu hingga kembali.

**Done when:** Profil baru membuka Workspace kosong secara luring. Kedua pemicu menampilkan pesan yang sama dan mengembalikan fokus asal. Kedua jalur bebas upaya jaringan pada R dan U.

S07 · PRD §2, 4.1, 4.4, 5.1, 5.2, 7.3 · Wajib S05, S06  
SH-02, SH-03, SH-05, SH-10, SH-12, SH-16, SH-18 · AC-01, AC-02, AC-04, AC-17, AC-18, AC-25, AC-26

- [x] Design it (spec): `/architect Beranda kosong dan Tambah Aplikasi`
- [ ] Build it: `/develop Beranda kosong dan Tambah Aplikasi`
   - [ ] Beranda lokal melalui inti bersama (AC-01, AC-04, AC-18, AC-25, AC-26)
   - [ ] Panel dari kedua pemicu dan kembali tanpa jaringan pada R dan U (AC-02, AC-17, AC-26)
- [ ] Verify it: `/check verify Beranda kosong dan Tambah Aplikasi`
- [ ] Test it: `/test Beranda kosong dan Tambah Aplikasi`

Spec [0007](../specs/0007-empty-home.md)

## Slice 2

<a id="s08"></a>

### 8. Navigasi, menu dan fokus · in-progress

Lengkapi panel Pengaturan, menu lokal, prioritas input dan fokus. Perubahan bilah status berlaku langsung dalam sesi.

**Done when:** Satu panel dapat diganti dan ditutup sekali. Menu dan pintasan menjalankan aksi yang sama. Kontrol tersembunyi tidak menerima input. Aktivasi yang berasal dari pendaftaran lama tidak dapat membuka kembali ID yang sama.

S08 · PRD §4.1, 4.2, 4.3, 4.4, 5.4, 7.1 · Wajib S07  
SH-01, SH-05, SH-06, SH-10, SH-15, SH-16, SH-18 · AC-02, AC-03, AC-05, AC-07, AC-13, AC-17, AC-19, AC-22, AC-26, AC-28

- [x] Design it (spec): `/architect Navigasi, menu dan fokus`
- [ ] Build it: `/develop Navigasi, menu dan fokus`
   - [ ] Panel, asal tunggal dan penolakan klik usang (AC-02, AC-03, AC-05, AC-07, AC-13, AC-17, AC-28)
   - [ ] Menu native serta perute input (AC-02, AC-17, AC-19, AC-22, AC-26, AC-28)
- [ ] Verify it: `/check verify Navigasi, menu dan fokus`
- [ ] Test it: `/test Navigasi, menu dan fokus`

Spec [0008](../specs/0008-navigation-input/index.md)
