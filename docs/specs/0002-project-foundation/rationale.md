# 0002. Fondasi proyek dan bundle

[Spesifikasi](index.md)

## Context

PRD §2 mengizinkan penyedia dan alat ukur berbeda. Hasil penautan dan data paket tetap perlu dipisahkan sejak peluncuran pertama.

Satu pengembang memelihara shell desktop luring. Belum ada namespace penerbit atau proyek untuk dijadikan acuan.

## Options considered

### Option 1: Dua titik masuk yang memilih penyedia saat build

Dua target Blood lokal memakai modul inti dan host UI yang sama.

**Pros**

- Graf dependensi R dapat diperiksa sendiri.

**Cons**

- Dua target membutuhkan pemeriksaan kesetaraan konfigurasi.

### Option 2: Satu titik masuk dengan pemilihan sumber saat kompilasi

Gunakan daftar berkas berbeda untuk tiap build, tetap dengan inti Blood yang sama.

**Pros**

- Bootstrap lebih pendek.

**Cons**

- Kesalahan pola penyertaan berkas bisa menyertakan paket simulasi.

## Rationale

Graf eksplisit memudahkan pembuktian AC-10. Membuang simbol saat optimasi saja tidak menjamin aset maupun dependensi transitif hilang.
