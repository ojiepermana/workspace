# 0017. Validasi rilis mandiri

[Spesifikasi](index.md)

## Context

§10 meminta regresi lengkap pada profil yang tepat. Keberhasilan di lingkungan proyek bisa menyamarkan library tertaut langsung, jalur checkout atau upaya jaringan yang gagal.

Angka §8.2 adalah sasaran awal. Pengukuran dan keputusan penyimpangan tetap wajib.

## Options considered

### Option 1: Pasangan kandidat bersih dengan bukti per build

Bekukan dua artefak dari sumber inti yang sama dan ikat hasil ke identitas setiap artefak. (basis: PRD §2, 3, 8.1, 8.2, 9, 10 dan Regresi per kandidat dan pengukuran persentil)

**Pros**

- Dapat membedakan kemampuan U dari isi rilis.

**Cons**

- Perubahan kandidat memerlukan pengulangan bukti.

### Option 2: Validasi bertahap pada build harian

Kumpulkan bukti per perubahan saat pekerjaan berjalan. (basis: alternatif desain untuk PRD §2, 3, 8.1, 8.2, 9, 10)

**Pros**

- Mengungkap masalah lebih awal.

**Cons**

- Bukti gabungan tidak menjamin seluruh perilaku ada pada kandidat akhir.

## Rationale

Uji per tahap tetap diperlukan. G10 menutup risiko perbedaan antarversi dan membatasi klaim pada binary yang diukur.

## References

**Project sources**

- [Blood Workspace Shell PRD v1.1](../../../plan/workpaces.md) §2, 3, 8.1, 8.2, 9, 10 dan §9.

**Practices & standards**

- Regresi per kandidat dan pengukuran persentil.

**Links**

- [Apple · Bundle.bundleIdentifier](https://developer.apple.com/documentation/foundation/bundle/bundleidentifier) · Identitas berasal dari CFBundleIdentifier pada properti bundle.
- [Apple · MacOS Library Directory Details](https://developer.apple.com/library/archive/documentation/FileManagement/Conceptual/FileSystemProgrammingGuide/MacOSXDirectories/MacOSXDirectories.html) · Panduan arsip Apple untuk lokasi Application Support pengguna dan pemisahan sumber daya bundle.

Rujukan Apple memberi konteks macOS. Dukungan Blood Native UI tetap memerlukan pembuktian G00b pada S16.
