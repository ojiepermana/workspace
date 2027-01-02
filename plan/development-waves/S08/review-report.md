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
