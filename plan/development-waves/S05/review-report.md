# Review, main, 2027-01-01

**Reviewed by**: gpt-6.2-sol high (penulis gpt-6.3-astra, verifikasi host oleh Leader)
**Scope**: 14 berkas, main terhadap merge base `de9057dbf7b28475a8620949d7616d3c5729d45b`, S05-review01 lifecycle T1–T4 pada `0a25346e37611fd36c31593c1d546659550ac74e`
**Verdict**: Blocked

## Summary

Satu Runner mempertahankan handle dan menyalurkan tiga pemicu keluar ke prosedur yang sama. G03 tertahan karena adapter belum dapat menyelesaikan pemulihan modal setelah rangkaian minimize dan gagal simpan yang dikendalikan. Pengujian langsung terhadap reducer melewati jalur pemulihan yang perlu dibuktikan di G03.

## Blockers

### 🔴 BUG-002 · Status host untuk pemulihan modal terputus, `app/core/window.blood:97`

**Problem**: Sesudah minimize, Quit dan hasil simpan gagal, `restore_window` meminta jendela ditampilkan. `shown(true)` hanya mencatat penerimaan. Sampel host dengan fokus dan layar valid di baris 97 tetap menyalin `minimized=true` dari status lama. Dengan demikian `present()` dan `modal_ready()` selalu salah. Cabang fokus di baris 62–66 hanya mengulang permintaan tampil. Demikian pula status tersembunyi atau tidur tidak dapat pulih melalui sampel ini. Dalam arah sebaliknya, sejak attach, loop produk menganggap jendela terlihat, terjaga dan normal terus karena tidak ada masukan untuk tiga flag tersebut. Tes di `app/tests/lifecycle_tests.blood:174` memulai minimize langsung pada reducer, lalu baris 181 mengganti seluruh status dengan `foreground()` sebelum memanggil pemulihan. Cara ini melewati permintaan tampil saat minimize dan konfirmasi yang seharusnya masuk lewat adapter.

**Why it matters**: RC1 mensyaratkan modal bisa dijangkau kembali pada handle asal. Dengan status minimize yang tercatat, pengguna tidak bisa mencoba lagi atau memutuskan keluar meski fokus dan layar telah pulih. Tanpa status tersebut, visual dapat terus diizinkan saat jendela disembunyikan. Spesifikasi 0005 bagian G03 mewajibkan replay terkendali pada adapter dan reducer sekarang.

**Suggested fix**: Sediakan jalur event status host di adapter yang dipakai bersama oleh loop dan replay headless. Teruskan perubahan visibilitas, minimize, sleep, wake dan reopen secara eksplisit. Pisahkan konfirmasi pemulihan dari hasil permintaan tampil dan sampel geometri. Untuk pin yang terbatas, catat sinyal yang benar-benar tersedia. Uji hide, minimize dan sleep melalui jalur adapter itu, termasuk kehilangan fokus, wake tanpa konfirmasi, validasi layar dan pemulihan sesudah gagal simpan. Pastikan Coba Lagi menerima fokus awal, sesi tetap dijeda dan keputusan eksplisit melepas sesi sekali.

## Major

### 🟠 BUG-003 · Fokus dapat beralih ke pilihan keluar sebelum modal siap, `app/core/window.blood:43`

**Problem**: Kedua tombol langsung aktif selama `AwaitChoice`. Penjagaan `decide` menolak keputusan dini, tetapi Blood UI menangani Tab dan Shift+Tab langsung di Scene. Pada pin ui 0.0.23, `step.blood:3739` dan `:3956` memilih tombol terakhir lewat Shift+Tab saat fokus kosong. Setelah konfirmasi host, `restore_window` di baris 121 hanya memfokuskan Coba Lagi saat fokus masih kosong.

**Why it matters**: Pada putaran ketika layar belum sah, Shift+Tab dapat memberi fokus ke Keluar Tanpa Menyimpan. Sesudah host mengonfirmasi layar dan fokus, pengguna bisa menekan Enter dengan pilihan keluar telah terfokus. RC1 mengharuskan fokus awal pada Coba Lagi dan izin input setelah konfirmasi. Tes di baris 178 mengirim pesan Skip langsung dan melewatkan navigasi internal Scene.

**Suggested fix**: Cegah kontrol keputusan yang belum aktif menerima perpindahan fokus. Tetapkan Coba Lagi saat pertama kali modal siap dan pertahankan pilihan sah setelah aktivasi ulang. Di Runner headless, gunakan helper penekanan tombol yang ada untuk mengirim Shift+Tab sebelum konfirmasi, verifikasi fokus awal setelah konfirmasi, lalu pastikan Tab dan reopen mempertahankan pilihan kedua yang dibuat saat aktif.

## Strengths

- Penutupan awal, duplikat permintaan dan pengulangan hasil flush memiliki penjagaan fase. Jalur gagal terkendali dibatasi pada target U.
- Regresi G02 di `app/tests/sessions_tests.blood:523` memeriksa perubahan kontribusi di belakang Pengaturan, satu aktivasi dan penolakan input lama.

## Test coverage

| Langkah | Hasil pemeriksaan sumber |
| --- | --- |
| T1 | Satu handle dijaga oleh attach. Reopen dan Dock saat Running baru tampak lewat panggilan langsung ke reducer dalam tes. BUG-002 menahan replay adapter. |
| T2 | Reducer menolak input saat blur, hide, minimize dan sleep. BUG-002 menahan cakupan adapter untuk status tersebut. |
| T3 | Dua sampel stabil, pindah tanpa resize, frame di luar layar dan fullscreen terkendali tercakup. Deteksi fullscreen memakai pendekatan ukuran. Dua layar fisik dan transisi host lengkap masuk S16. |
| T4 | Ketiga pemicu dan urutan flush serta release tercakup, termasuk sesi kosong dan regresi sebelum handle tersedia. BUG-002 dan BUG-003 menahan RC1. |

[Laporan pengembangan](development-report.md) mencatat 49/49 R dan U, pemeriksaan lokal serta smoke native. Review ini memakai penelusuran statis tanpa layar. Eksekusi tes independen menunggu perbaikan dan review ulang.

## Bukti pemeriksaan

| Perintah | Exit | Hasil |
| --- | --- | --- |
| `git status --short --branch`, `git ls-files --others --exclude-standard`, `git rev-parse HEAD`, `git merge-base de9057dbf7b28475a8620949d7616d3c5729d45b HEAD` | 0 masing-masing | main, satu commit lokal, checkout bersih di awal dan basis terkonfirmasi |
| `git diff de9057dbf7b28475a8620949d7616d3c5729d45b..HEAD`, `git diff --numstat de9057dbf7b28475a8620949d7616d3c5729d45b..HEAD`, `git diff --check de9057dbf7b28475a8620949d7616d3c5729d45b..HEAD` | 0 masing-masing | 7 berkas aplikasi, 5 artefak graf dan 2 catatan S05. Pemeriksaan spasi lulus |
| `rg -n` dan `sed -n` pada adapter, tes dan cache pin ui serta ui.app | 0 untuk pembacaan yang dirujuk | Alur status, pengiriman event, urutan fokus Tab dan keputusan modal ditelusuri tanpa membuka layar |
| `python3 -B -c` dengan json dan pathlib | 0 | 715 simpul dan 2912 sisi dengan referensi sah. Catatan BUG-001 dan laporan pengembangan terdapat di manifest dan HTML |

**Handoff**: S05-review01, session Codex delegated helper, upstream-delegated check review, mode branch. Hasil FAIL. Kembalikan lifecycle ke pengembangan untuk BUG-002 dan BUG-003. Pertahankan BUG-001 dan bukti S04. Leader memiliki commit lokal dan pengulangan gerbang.
