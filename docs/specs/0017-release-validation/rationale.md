# 0017. Validasi rilis mandiri

[Spesifikasi](index.md)

## Context

§10 meminta regresi lengkap pada profil yang tepat. Keberhasilan di lingkungan proyek bisa menyamarkan library tertaut langsung, jalur checkout atau upaya jaringan yang gagal.

Angka §8.2 adalah sasaran awal. Pengukuran dan keputusan penyimpangan tetap wajib.

## Options considered

### Option 1: Pasangan kandidat bersih dengan bukti per build

Bekukan dua artefak dari sumber inti yang sama dan ikat hasil ke masing masing identitas.

**Pros**

- Dapat membedakan kemampuan U dari isi rilis.

**Cons**

- Perubahan kandidat memerlukan pengulangan bukti.

### Option 2: Validasi bertahap pada build harian

Kumpulkan bukti per perubahan saat pekerjaan berjalan.

**Pros**

- Mengungkap masalah lebih awal.

**Cons**

- Bukti gabungan tidak menjamin seluruh perilaku ada pada kandidat akhir.

## Rationale

Uji per tahap tetap diperlukan. G10 menutup risiko perbedaan antarversi dan membatasi klaim pada binary yang benar benar diukur.
