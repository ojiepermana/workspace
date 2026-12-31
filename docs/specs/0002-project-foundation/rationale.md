# 0002. Fondasi proyek dan bundle

[Spesifikasi](index.md)

## Context

PRD §2 mengizinkan penyedia dan alat ukur berbeda. Hasil penautan dan data paket tetap perlu dipisahkan sejak peluncuran pertama.

Satu pengembang memelihara shell desktop luring. Belum ada namespace penerbit atau proyek untuk dijadikan acuan.

## Options considered

### Option 1: Dua titik masuk yang memilih penyedia saat build

Dua target Blood lokal memakai modul inti dan host UI yang sama. (basis: PRD §2, 3, 7.5, 8.1 dan Injeksi dependensi pada saat build)

**Pros**

- Graf dependensi R dapat diperiksa sendiri.

**Cons**

- Dua target membutuhkan pemeriksaan kesetaraan konfigurasi.

### Option 2: Satu titik masuk dengan pemilihan sumber saat kompilasi

Gunakan daftar berkas berbeda untuk tiap build, tetap dengan inti Blood yang sama. (basis: alternatif desain untuk PRD §2, 3, 7.5, 8.1)

**Pros**

- Bootstrap lebih pendek.

**Cons**

- Kesalahan pola penyertaan berkas bisa menyertakan paket simulasi.

## Rationale

Graf eksplisit memudahkan pembuktian AC-10. Membuang simbol saat optimasi saja tidak menjamin aset maupun dependensi transitif hilang.

## References

**Project sources**

- [Blood Workspace Shell PRD v1.1](../../../plan/workpaces.md) §2, 3, 7.5, 8.1 dan §9.

**Practices & standards**

- Injeksi dependensi pada saat build.

**Links**

- [Apple · Bundle.bundleIdentifier](https://developer.apple.com/documentation/foundation/bundle/bundleidentifier) · Identitas berasal dari CFBundleIdentifier pada properti bundle.
- [Apple · MacOS Library Directory Details](https://developer.apple.com/library/archive/documentation/FileManagement/Conceptual/FileSystemProgrammingGuide/MacOSXDirectories/MacOSXDirectories.html) · Panduan arsip Apple untuk lokasi Application Support pengguna dan pemisahan sumber daya bundle.

Rujukan Apple memberi konteks macOS. Dukungan Blood Native UI tetap memerlukan pembuktian G00.
