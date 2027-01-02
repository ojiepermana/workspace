# Review, main, 2027-01-02 · S08-review02

**Reviewed by**: gpt-6.2-sol (penulis gpt-6.3-astra, identitas menurut verifikasi host oleh Leader)
**Scope**: 17 berkas, main terhadap basis main `923987ef0c3685f14abedcbe82d1d64febdba6b5`
**Verdict**: Approve

HEAD `e976bc3fd59cf9489928a51f1331bac1548c78c3`, tree app `a61eb6bda2544004682eb7de83c1601f4281591d`.

## Ringkasan

[BUG-001](bugs/BUG-001.md) dari review01 selesai. Satu perintah Edit menghasilkan maksimal satu pengiriman ke field yang berfokus, termasuk ketika pemilik berubah saat pengiriman. Implementasi dan bukti lokal S08 memenuhi ruang lingkup G05. V5 masih gagal pada pin G00a dan wajib diselesaikan di S16 G00b.

## Kekuatan

- Sebelum perbaikan pada `56b311e9d5c1193ddd92311c13a8d381be9543e0`, `app/core/commands.blood:131` memberi sifat Copy pada CommandTarget. Baris 163–164 mengonsumsi event saat dispatch, tetapi baris 195–202 hanya membaca hasil. Pemanggil dapat memanggil edit_input dua kali dengan pemilik yang sama. Uji lama di `app/tests/edit_tests.blood:75` bahkan memakai kembali target setelah percobaan pada ID lain.
- Kini `app/core/commands.blood:131–132` menghapus Copy. Baris 162–178 mengonsumsi event lalu memeriksa jendela, urutan pilihan serta izin dan pemilik saat penerbitan dan saat dispatch. Baris 196–203 mengganti target dengan Rejected **sebelum** memeriksa fokus. Pemilik sah menerima satu input. Salah fokus menghabiskan target, termasuk bila fokus kembali sebelum percobaan kedua.
- Roda gigi dan Cmd+, memakai Navigator yang sama dengan menu. Pemicu pertama bertahan saat panel berganti. Binding panel dan generasi ikon mencegah aksi lama mencapai tujuan pengganti. Pemulihan fokus menunggu kontrol baru tampil dan berhenti setelah fokus sesuai, sehingga Tab berikutnya tetap berfungsi.

## Cakupan pengujian

Saya meninjau diff dan isi berkas secara statis terhadap aturan proyek, PRD §3, §4.1–4.4, §5.4, §7.1, spesifikasi 0008 dan G05. Pemeriksaan baca saja mencakup `git diff --check` di luar graf dan lima artefak Graphify. Seluruh 114 hash sumber dalam manifes cocok. JSON dan HTML memuat 928 ID simpul yang sama dan 3.764 sisi yang cocok pada graf tak berarah. Seluruh ujung sisi, referensi 21 hyperedge dan label 25 komunitas valid.

- **AC-19, BUG-001.** `app/tests/edit_tests.blood:72–93` mencoba dispatch ulang lalu memakai hasil yang sama dua kali pada TextField melalui menu dan keyboard. Tempel harus menghasilkan tepat satu perubahan dan nilai `"b "`. Baris 108–117 menguji fokus keliru lalu kembali ke pemilik. Kedua percobaan harus kosong. [Catatan reproduksi](bugs/BUG-001.md) mencatat teks ganda dan hitungan 7 alih-alih 6 sebelum perbaikan. [Laporan pengembangan](development-report.md) mencatat 71/71 per profil dan empat peluncuran smoke setelah perbaikan. Hasil eksekusi berasal dari tim pengembangan.
- **Navigasi dan fokus.** Tes Navigator dan sesi mencakup tujuh transisi §4.4 secara terkendali. Runner menguji kedua pemicu Tambah Aplikasi, penggantian panel, Cmd+, berulang, sakelar, Esc, Kembali, putaran Tab dua arah dan hilangnya node AX tersembunyi. RC2 menahan klik dan keyboard secara terpisah lalu menguji pendaftaran baru di atas B dan panel. Catatan AX native R dan U menunjukkan sakelar berfokus, status langsung tersembunyi dan fokus kembali ke roda gigi.
- **Menu dan batas host.** Fixture menguji lima kelompok, 14 aksi, 11 pintasan, Edit pada TextField, modal, pemilik berubah dan target host. Saya memeriksa `ui/menu.blood:405–450` dan `ui/mac/shell_mac.m:2249–2298` pada pin G00a. Codec menyediakan snapshot dan pengambilan payload. Host memasang empat kelompok tetap. `app/core/window.blood:196–198` menyegarkan snapshot lokal. `app/core/home.blood:101–102` memasang Cmd+W dan Cmd+,. [S16 T5](../../../docs/specs/0001-technical-feasibility/verify.md#g00b) harus membuktikan pemasangan lima menu Indonesia, pembaruan enabled dan checked, satu pengiriman lintas menu dan keyboard fisik, Edit dengan papan klip sistem serta VoiceOver pada produk terintegrasi.

# Review, main, 2027-01-02 · S08-review01

**Reviewed by**: gpt-6.2-sol (penulis gpt-6.3-astra, identitas menurut verifikasi host oleh Leader)
**Scope**: 15 berkas, main terhadap basis main `923987ef0c3685f14abedcbe82d1d64febdba6b5`
**Verdict**: Approve with nits

HEAD `56b311e9d5c1193ddd92311c13a8d381be9543e0`, tree app `ef0cbc62eecda2f06ce9fcab6d8563cb5795ee79`.

## Ringkasan

S08 menyatukan roda gigi, Cmd+, dan item Pengaturan melalui Navigator, lalu memulihkan fokus asal saat panel ditutup. Bukti lokal memenuhi G05. Adapter Edit masih memungkinkan pemanggil memakai ulang hasil dispatch yang sama. V5 tetap gagal pada pin G00a dan menjadi kewajiban S16 G00b.

## Minor

### 🟡 Hasil dispatch Edit dapat dipakai berulang, `app/core/commands.blood:195`

**Masalah**
Dispatcher menandai event terpakai pada baris 163–164. Hasil Field dapat disalin pada baris 131–132 dan fungsi pembentuk input hanya membaca hasil serta ID fokus. Dua pemanggilan dengan hasil Tempel yang sama dan fokus tetap sah menghasilkan dua input. Uji di `app/tests/edit_tests.blood:73` menolak dispatch kedua, memeriksa ID lain lalu memanggil konversi sekali untuk ID yang benar.

**Dampak**
Saat ini fixture mengirim satu input dan shell kosong menonaktifkan Edit. Ketika adapter terhubung ke field produk, pemanggil yang mengulangi pengiriman setelah dispatch dapat menempel dua kali dari satu perintah, melanggar AC-19.

**Perbaikan yang disarankan**
Buat hasil pengiriman ke field habis pakai atau satukan validasi fokus dan pengiriman dalam satu jalur yang mengonsumsi event. Uji dua percobaan pengiriman hasil Tempel yang sama pada field yang tetap berfokus dan periksa satu perubahan teks.

## Kekuatan

- Deklarasi menu dan pintasan memakai satu daftar aksi. Dispatcher memeriksa ulang jendela, urutan pilihan, kontrol pemilik dan kemampuan Edit saat perintah tiba. Binding panel dan generasi ikon melindungi tujuan baru dari event lama.
- Lima perjalanan Runner memeriksa fokus logis dan fisik, asal kedua pemicu Tambah Aplikasi dan penggantian panel. Tab dan Shift+Tab memutar kontrol aktif. Esc dan Kembali memakai identitas panel yang sama.

## Cakupan pengujian

Tinjauan statis independen atas diff dan isi berkas terhadap aturan proyek, PRD §3, §4.1–4.4, §5.4 dan §7.1, spesifikasi 0008, S08 serta G05. Saya meninjau hasil yang dicatat tim. Saya menjalankan pemeriksaan baca saja dengan `git diff --check` di luar graf dan validasi programatis lima artefak graf. Seluruh 112 hash manifes cocok. Graf memiliki 917 ID unik, 3.734 sisi dengan kedua ujung valid, 21 hyperedge dengan referensi sah dan 18 komunitas berlabel. ID node dan jumlah sisi HTML sesuai dengan JSON.

[Pengembangan S08](development-report.md) mencatat 70/70 tes pada masing-masing profil dan empat peluncuran smoke. Fixture terkendali memeriksa lima kelompok, 14 aksi dan 11 pintasan, penolakan ID tak dikenal, hak Edit yang berubah, modal, pemilik lama, ikon yang didaftarkan ulang dan sakelar dari panel lama. TextField memakai dua jalur terpisah untuk lima aksi Edit. Spasi dan ketikan mengubah field. Cmd+, mencapai binding global sekali. Uji konsumsi ulang berlaku pada objek event yang sama.

Pada catatan regresi native R dan U, sakelar mendapat fokus, bilah status menghilang dan pilihan bertahan setelah Cmd+, membuka ulang Pengaturan. Esc atau Kembali memulihkan fokus roda gigi. Bukti berasal dari laporan pengamatan AX pada bundle yang hash executable-nya sesuai hasil build. Delapan jejak RC5 tetap terkait revisi S07.

Pin macOS membentuk empat kelompok tetap di `ui/mac/shell_mac.m:2249`. Jalur ekuivalen tombol host melewati submenu Edit ketika Blood memiliki fokus dan mengonsumsi pintasan sistem yang ditangani menu. Shell memasang Cmd+, dan cadangan Cmd+W. Adapter lokal menyimpan hasil enkode lima menu. S16 perlu memverifikasi pemasangan menu, satu pengiriman lintas callback dan keyboard fisik, Edit dengan papan klip sistem, fokus dan VoiceOver pada host terintegrasi.
