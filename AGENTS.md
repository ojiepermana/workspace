# Aturan Blood Workspace Shell

Aturan ini berlaku untuk seluruh repositori.

- Gunakan **Bloodlang** (Blood Programming Language) sebagai bahasa utama untuk logika aplikasi, integrasi, dan antarmuka.
- Bangun seluruh tampilan native dengan **Blood UI** (Blood Native UI). Gunakan semua paket Blood UI yang diperlukan untuk jendela, menu, navigasi, panel, dialog, kontrol, dan tampilan kosong maupun gagal.
- Gunakan komponen dan API dari paket Blood UI yang tersedia sebelum membuat komponen khusus. Susun komponen khusus dengan primitif Blood UI.
- Jangan gunakan Rust, GPUI, WebView, atau kerangka UI lain untuk mengimplementasikan shell.
- Jika Blood UI belum mendukung fitur yang diperlukan, dokumentasikan keterbatasannya dan usulkan perbaikan pada Blood UI sebelum mengganti pendekatan.

Ikuti [PRD §3](plan/workpaces.md) dan [spesifikasi kelayakan teknis](docs/specs/0001-technical-feasibility/index.md) untuk pemilihan versi dan verifikasi dukungan native.

## Sebelum setiap commit

1. Jalankan skill `/graphify . --update` dari akar repositori setelah perubahan siap di-commit. Jika `graphify-out/graph.json` belum ada, jalankan `/graphify .`.
2. Pastikan pembaruan berhasil dan graph mencerminkan isi yang akan di-commit. Jika pembaruan gagal, perbaiki masalahnya dan ulangi sebelum commit.
3. Sertakan perubahan file portabel di `graphify-out/` sesuai `.gitignore` dalam commit yang sama. Periksa hasilnya dengan `git diff --cached`. Jika sumber berubah lagi, ulangi pembaruan.

## Context files

- [app/AGENTS.md](app/AGENTS.md) memuat tata letak paket, aturan profil dan perintah lokal produk.
