# G06a · Preferensi lokal dan perlindungan berkas

S09 lulus lokal pada main. [Desain](../../../docs/specs/0009-local-preferences/index.md), [implementasi dan pemulihan](development-report.md), [review](review-report.md) dan [pengujian](test-report.md). Basis G05 `2f3a47f4ad238ed07ff776ed72ec8bd39c3e5ba7`. Tree app teruji `63e92aac98a9b429d4d74be86ee7cfca8b0cb41f`.

| Revisi lokal | Hasil |
| --- | --- |
| `d45a223265e26af61397865cf60075384fb8db44` | T1 sampai T4, implementasi Blood, integrasi UI, tes UI dan proses, laporan |
| `aa4f6eb3a85a690991efbc15adf71f305b523386` | [BUG-001](bugs/BUG-001.md), lock pada direktori profil dan pemeriksaan ulang penanda. Dua Major tertutup |
| `dd53d3de43782af7832ada6dc525d7cb623c477d` | [BUG-002](bugs/BUG-002.md), arsip pertama dibuat saat penggantian. Tiga pembukaan menghasilkan nol arsip, retry menghasilkan satu salinan identik |
| Dokumen penutupan | Checklist, status, matriks, laporan dan Graphify. SHA melalui git log -1 --format=%H -- plan/development-waves/S09/final-report.md |

## Bukti pada revisi perbaikan

- **AC-03 dan AC-25.** sh app/check.sh keluar 0. R dan U lulus 75/75 tanpa skip. Delapan paket, sepuluh sisi dan empat belas pustaka. sh app/build.sh R dan U serta sh app/smoke.sh "$R" "$U" keluar 0. PID 37498, 37565, 37731 dan 37821 masing-masing satu jendela, profil terisolasi.
- **AC-09 dan AC-20.** sh app/tests/preferences.sh keluar 0. Dua kegagalan SyncDir dengan peluncuran ulang mempertahankan hash A pada [pengujian RC3](development-report.md). Probe tambahan dua proses menolak konflik. Mode sementara, versi asing dan cadangan tak terverifikasi tidak mengganti data. Tidak ada migrasi versi lama.
- **UI native.** Pada aa4f6eb3 dua pengulangan berhenti 72 ketika jendela uji tidak aktif. Pengamat kemudian menunggu fokus aplikasi sebelum aksi. sh native sementara keluar 0 pada enam peluncuran dalam HOME terpisah. Pada dd53d3de R 41310, 41365, 41399 dan U 41522, 42378, 42502 memeriksa toggle, relaunch dan default sementara. U menampilkan pesan gagal serta Coba Lagi hingga penggantian berhasil. Nol upaya jaringan dalam sampel, tanpa Mini App. SHA berkas asli kedua profil tetap `cba20259becd6df0299fd8fa4f974aa96c28e51e47cc8558e3fb68db8a69b72b` setelah mode sementara.
- **Biaya load.** Pada aa4f6eb3 probe release sebelum membuka jendela menjalankan 1.000 pembacaan berkas valid dari cache dua kali. Hasil 26.157.500 ns dan 28.233.875 ns, sekitar 26 sampai 28 µs per load. Angka ini hanya mengukur fungsi pemuatan preferensi.

Leader Astra high menulis aplikasi dan tes. S09-dev01, dev02 dan dev03 memeriksa salinan, S09-debug01 mereproduksi konflik dan S09-debug02 mengonfirmasi duplikasi arsip. Reviewer Sol high memberi Changes requested lalu Approve with nits sebelum perbaikan pengarsipan. Review ketiga menyetujui dd53d3de dan menutup kedua isu. Tester Astra medium menjalankan verifikasi terpisah. Semua sesi dikonfirmasi melalui metadata host Codex. Graphify menyertakan deklarasi Blood pada setiap commit.

## Batas dan tindak lanjut

Jika arsip tidak dapat disalin atau diverifikasi, berkas tetap terlindung dan perlu peluncuran ulang sesudah masalah akses diperbaiki. Lock yang sibuk saat startup juga memilih mode terlindung. Jangan menghapus data pemulihan pengguna. Bila muncul regresi, tahan integrasi, gunakan default sementara dan bandingkan salinan uji dengan G05. G06b menangani geometri dan keluar. Ulangi dengan sesi aktif pada S15. V5 tetap gagal pada pin dan G00b wajib pada S16. Semua commit lokal tanpa push, PR atau merge.
