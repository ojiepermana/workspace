# Aturan Blood Workspace Shell

Aturan ini berlaku untuk seluruh repositori.

- Gunakan **Bloodlang** (Blood Programming Language) sebagai bahasa utama untuk logika aplikasi, integrasi, dan antarmuka.
- Bangun seluruh tampilan native dengan **Blood UI** (Blood Native UI). Gunakan semua paket Blood UI yang diperlukan untuk jendela, menu, navigasi, panel, dialog, kontrol, dan tampilan kosong maupun gagal.
- Gunakan komponen dan API dari paket Blood UI yang tersedia sebelum membuat komponen khusus. Susun komponen khusus dengan primitif Blood UI.
- Jangan gunakan Rust, GPUI, WebView, atau kerangka UI lain untuk mengimplementasikan shell.
- Jika Blood UI belum mendukung fitur yang diperlukan, dokumentasikan keterbatasannya dan usulkan perbaikan pada Blood UI sebelum mengganti pendekatan.

Ikuti [PRD §3](plan/workpaces.md) dan [spesifikasi kelayakan teknis](docs/specs/0001-technical-feasibility/index.md) untuk pemilihan versi dan verifikasi dukungan native.
