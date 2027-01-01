# Review, main, 2027-01-01 · S05-review03

**Reviewed by**: gpt-6.2-sol high (penulis gpt-6.3-astra, verifikasi host oleh Leader)
**Scope**: 18 berkas, main terhadap basis `de9057dbf7b28475a8620949d7616d3c5729d45b`, T1–T4 pada `5bf3f9ee003e008d325b8e367a7fba43d5f84a82`, tree app `8a13ebf951e32c53a9566245d695199a2819ccaa`.
**Verdict**: Approve

## Ringkasan

Pemulihan modal RC1 lulus penelusuran kontrak lokal G03. Setelah konfirmasi, Lifecycle menghapus permintaan tampil beserta pengakuan host. Hide, Minimize atau Sleep baru juga membatalkan permintaan yang masih tertunda sehingga aktivasi atau Wake berikutnya dapat memulai pemulihan pada handle asal.

## Kekuatan

- [Adapter jendela](../../../app/core/window.blood) menahan keputusan sampai fokus dan area kerja sah serta fokus tombol selesai diterapkan. [Lifecycle](../../../app/core/lifecycle.blood) menjaga satu urutan keluar pada tiga pemicu, termasuk permintaan sebelum handle tersedia.
- [Regresi fokus G02](../../../app/tests/sessions_tests.blood) mengganti kontribusi saat Pengaturan terbuka, menolak input dan fokus dari pemasangan lama, lalu memeriksa pengiriman tunggal ke kontrol pengganti.

## Cakupan pengujian

| Tahap | Hasil penelusuran independen |
| --- | --- |
| T1 | Handle nol mengakhiri startup. Pembukaan ulang menggunakan handle yang sama dan menjaga tujuan. Tes Runner memeriksa satu jendela. |
| T2 | Blur menahan input. Hide, Minimize dan Sleep menjeda sesi. Wake menunggu sampel layar sah sebelum input diterima. Sampel ukuran lama tertolak. |
| T3 | Dua pengukuran stabil menangkap gerak tanpa resize dan perubahan skala. Transisi, fullscreen terkendali dan sampel di luar layar menjaga frame normal terakhir. |
| T4 | Close, Cmd+W dan Cmd+Q mencapai satu prosedur. [Regresi BUG-001 hingga BUG-004](../../../app/tests/lifecycle_tests.blood) mencakup kegagalan simpan, konfirmasi host, Shift+Tab dini, fokus awal Coba Lagi, aktivasi setelah Hide atau Minimize, Wake, Reopen dan satu Release per sesi. |

## Bukti pemeriksaan

- Review statis tanpa layar dalam sesi Codex independen, mode branch, upstream-delegated check review. `git diff HEAD~3..HEAD`, `git diff --check HEAD~3..HEAD`, `git status --short --branch`, `git ls-files --others --exclude-standard` dan `git rev-parse HEAD:app` keluar 0. Checkout awal bersih. Rentang meliputi tujuh berkas aplikasi, lima artefak graf dan enam catatan S05.
- Pemeriksaan graf via Python 3 keluar 0. Seluruh ujung 2995 sisi memiliki referensi sah pada 728 simpul. BUG-004 tercatat dalam graf, manifest dan HTML.
- Leader melaporkan `sh app/check.sh` lulus 53/53 pada R dan U serta `sh app/smoke.sh` keluar 0 pada tree app di atas. Pada U, dua permintaan terminasi saat simulasi gagal simpan mempertahankan nomor jendela CG yang sama. Bukti ini berasal dari eksekusi Leader.
- [Laporan pengembangan](development-report.md) mencatat keterbatasan notifikasi pin dan klasifikasi fullscreen berbasis ukuran. S16 memegang konfirmasi fisik Dock, input saat tersembunyi, fokus modal native, sleep dan geometri dua layar pada G00b.

**Handoff**: S05-review03, PASS. Lanjutkan pengujian independen G03 pada tree app di atas. Leader memegang commit lokal dan verifikasi akhir gerbang.

---

# Review, main, 2027-01-01 · S05-review02

**Reviewed by**: gpt-6.2-sol high (penulis gpt-6.3-astra, verifikasi host oleh Leader)
**Scope**: 17 berkas, main terhadap basis `de9057dbf7b28475a8620949d7616d3c5729d45b`, T1–T4 pada `078573bf47ac3f73fd3e47f8e1d2b92203cf4639`, tree app `c5d46d515ffcb37cdf144de9c05bd9ccecaa78b4`.
**Verdict**: Changes requested

## Ringkasan

Perbaikan BUG-002 memulihkan modal setelah minimize dan gagal simpan pada urutan terkendali pertama. BUG-003 kini menguji Shift+Tab dini langsung pada Scene serta fokus awal Coba Lagi. RC1 masih tertahan ketika pengguna menyembunyikan modal yang sudah siap lalu mengaktifkan aplikasi kembali lewat perubahan fokus.

## Major

### 🟠 BUG-004 · Modal terkunci setelah aktivasi berikutnya, `app/core/window.blood:22`

**Masalah.** Setelah permintaan tampil diterima, sampel fokus dan layar sah memulihkan modal. Di `app/core/lifecycle.blood:83`, konfirmasi menghapus `reveal` dan mempertahankan `show_sent=true`. Kirim Hide atau Minimize, lalu Focus(true) melalui adapter. Flag lama menahan panggilan reopen di baris 22. Sampel baru yang terfokus dengan geometri sah juga melewati Restored di baris 137 karena `reveal=false`. Akibatnya status tetap tersembunyi atau diminimalkan dan pemulihan di baris 166 tidak meminta tampil lagi.

**Dampak.** Modal menunggu terus pada handle lama. Pengguna kehilangan akses ke kedua keputusan saat aktivasi ulang. Callback on_change di baris 56 memasok Focus. Pengujian di `app/tests/lifecycle_tests.blood:199` selalu mengirim Reopen secara eksplisit setelah Hide, sehingga melewati jalur aktivasi ini. RC1 pada spesifikasi 0005 mensyaratkan pengulangan pemulihan saat aktivasi atau wake. Urutan tersebut dapat diperiksa secara terkendali di G03.

**Perbaikan yang disarankan.** Batasi umur pengakuan tampil pada permintaan yang sedang menunggu konfirmasi. Saat aktivasi baru menemukan modal tersembunyi atau diminimalkan, minta pemulihan lagi pada handle yang sama. Pertahankan konfirmasi terpisah untuk fokus dan layar. Ulangi urutan enam putaran dengan Hide dan Minimize, lalu Focus(true) sebagai satu-satunya sinyal aktivasi. Periksa penolakan input sebelum sampel sah, fokus terakhir setelah konfirmasi, sesi tetap dijeda dan satu pelepasan sesudah keputusan eksplisit. Pertahankan kasus Reopen tersendiri.

## Kekuatan

- Dua cabang keputusan diuji melalui keyboard Scene. Penjagaan fase menolak pemicu keluar berulang saat flush maupun saat menunggu keputusan.
- Regresi G02 memeriksa penggantian kontrol di balik panel sampai fokus pulih, input lama tertolak dan kontrol baru menerima aksi.

## Cakupan pengujian

| Tahap | Penelusuran independen |
| --- | --- |
| T1 | Pemeriksaan handle tunggal, kegagalan bootstrap, pembukaan berulang dan konteks panel ada dalam tes. |
| T2 | Adapter terkendali membedakan blur, hide, minimize, sleep dan wake. Tes mencakup penolakan input dan konfirmasi layar yang gagal. |
| T3 | Dua sampel stabil, perpindahan tanpa resize, area di luar layar serta transisi dan fullscreen terkendali tercakup. Pendekatan ukuran layar dan pin sementara didokumentasikan. |
| T4 | Tiga pemicu, permintaan sebelum attach, retry, keputusan kedua dan pelepasan sekali tercakup. BUG-004 menahan pemulihan lewat aktivasi berikutnya. |

## Bukti pemeriksaan

- Review statis tanpa layar melalui sesi Codex, mode branch, upstream-delegated check review. `git diff de9057dbf7b28475a8620949d7616d3c5729d45b..HEAD`, `git diff --check` pada rentang yang sama, `git status --short --branch`, `git ls-files --others --exclude-standard`, `git rev-parse HEAD:app` dan pemeriksaan jalur event dengan `rg -n` berhasil dengan exit 0. Checkout awal bersih. Rentang mencakup 7 berkas aplikasi, 5 artefak graf dan 5 catatan scope.
- Pemeriksaan JSON dengan Python 3 dan pathlib keluar 0. Seluruh ujung 2966 sisi merujuk ke 724 simpul yang sah. BUG-002 dan BUG-003 tercantum pada manifest dan HTML.
- Leader mengonfirmasi `sh app/check.sh` exit 0, 51/51 R dan U, kontrol serta smoke exit 0 pada tree di atas. [Laporan pengembangan](development-report.md) mencatat regresi native lokal dan batas notifikasi pin. Verifikasi fisik Dock, AX, sleep dan dua layar berlanjut di S16. Penilaian BUG-004 berasal dari penelusuran statis jalur terkendali.

**Handoff**: S05-review02, FAIL. Kembalikan T4 kepada pengembang untuk BUG-004, ulangi regresi lokal dan review independen pada sumber perbaikan. Leader memiliki commit dan pengulangan gate.

---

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
