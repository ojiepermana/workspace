# Pengembangan kontrak S04

Pra kondisi main f144533, G01b. Leader Sol mengoordinasikan pelaksanaan dari keputusan 0004 dan menjaga Git. S04-dev01 Astra high memegang seluruh penulisan teknis pada tugas terkoordinasi tersendiri. Penempatan Codex delegated helper, mode session. Scope ini menjalankan simulasi domain tanpa jendela.

## T1

Pada commit `9e807fe`, [validator](../../../app/core/source.blood) memisahkan respons aktif, snapshot tepercaya dan kesehatan. [Enam uji sumber](../../../app/tests/source_tests.blood) membedakan data belum tersedia dan daftar sah kosong. Uji mencakup ID ASCII persis, karakter terlarang, nama serupa, entri cacat yang kemudian terwakili, sumber parsial, timeout, duplikasi dan request lama. Revisi sama dengan isi berbeda mempertahankan data sebelumnya. Worker memperbaiki anotasi Vec pada data tes saat pemeriksaan tipe pertama menolak literal. Leader menjalankan kembali `sh app/build.sh R --test` serta U dari staging baru tanpa layar. Masing masing keluar 0 dan menjalankan 11 dari 11 tes tanpa cache. Berkas yang dipakai cocok byte per byte dengan sumber tahap ini. `blood map --deps --frozen --limit 10000` dan `awk -f app/checks/graph.awk` serta perbandingan kedua map lulus. Peta masih 125 baris sesuai G01b. Aset dan fallback grafem yang digambar tetap milik lapisan host berikutnya.

## T2

[Navigator](../../../app/core/navigation.blood) memegang tujuan dan satu panel beserta asal pertama. Pergantian panel mempertahankan fokus asal yang masih sah. Penghapusan di belakang panel mengembalikan pengguna ke Beranda saat panel ditutup. Penghapusan ikon yang berfokus mengikuti urutan lama tanpa memilih tetangga. Proyeksi judul, tujuan, jumlah, status dan fokus dibaca dari keadaan yang sama. [Enam kasus berikutnya](../../../app/tests/navigation_tests.blood) meliputi pemicu konten dan MiniDock, Esc, ID yang dipertahankan, penutupan daftar dan kasus asal hilang. Worker memindahkan kepemilikan vektor lewat std.mem.take sesudah compiler menolak langkah langsung. Leader mengulang kedua perintah staging. R dan U lulus 17 dari 17 tes dan check, exit 0, inti Blood dan daftar input cocok. Peta staging lengkap tetap sama dengan G01b dan comparison exit 0. T3 mengikat kontrak ini ke sesi dan pemasangan aksi.

## T3

[ContentHost dan transaksi Shell](../../../app/core/sessions.blood) memisahkan pembukaan sementara, adopsi, suspensi, pemasangan ulang dan pelepasan. Hanya hasil cocok yang mendapat SessionId. Izin, pemilik, visibilitas, fokus kontrol, kunci dan pemasangan aktif diperiksa saat dispatch. Efek diproses setelah pinjaman mut berakhir. [Delapan tes sesi](../../../app/tests/sessions_tests.blood) mencakup hasil terlambat, kegagalan parsial dan retry, aksi lama setelah penggantian, penutupan, visibilitas serta 1.000 pergantian. Saat penyusunan tes awal, compiler menemukan ekspresi akhir mengembalikan Mount. Worker memperbaikinya dengan assertion. Leader membangun ulang R dan U dengan --test, check dan 25 dari 25 tes masing masing exit 0. Daftar input persis, staging identik dengan sumber, dan peta 125 baris sama pada kedua target setelah pemeriksaan G01b. Penghitungan resource native dilanjutkan saat penyedia terpasang.

## T4

[Pemutaran ulang](../../../app/tests/replay_tests.blood) menjalankan empat kombinasi posisi respons sumber dan hasil pembukaan yang usang. Setiap kombinasi diputar dua kali, dengan lebih dari 40 pesan per putaran. Observer memeriksa ID sesi, pemilik masukan tunggal, ordinal pemasangan, fokus valid, jumlah kontribusi dan pelepasan di setiap langkah. Urutan efek dan proyeksi pada tiap pasangan sama. Setiap putaran memeriksa tiga adopsi, tiga pelepasan, dua pembersihan sementara dan empat pengiriman. ID ketiga pada tes terpisah berasal dari data selama eksekusi. Uji penyedia acak di binary U mengikuti protokol S12.

## Verifikasi eksekusi

Leader memeriksa perilaku tanpa layar sesuai 0004 dan mengulang `sh app/build.sh R --test`, `sh app/build.sh U --test`, `sh app/check.sh` dan `git diff --check`. Semua exit 0. Pada setiap target compiler menerima masukan, 27 dari 27 tes Blood lulus. Daftar staging cocok byte per byte. Kedua peta 125 baris cocok dengan lock dan acuan G01b, 8 paket serta 10 relasi. Bundle R dan U adalah arm64 dengan 14 pustaka host. Sebelas mutasi kontrol gagal sesuai tujuan dengan exit 1. Kontrol observer memberi 0, 2, 7, 124 sesuai fixture. Sumber teknis seluruh T1 sampai T4 ditulis oleh S04-dev01 Astra high. Review independen serta pengujian tahap berikutnya memerlukan SHA hasil integrasi.

| Gerbang | Perilaku yang diperiksa | Bukti R dan U | Hasil |
| --- | --- | --- | --- |
| AC-04, 06, 14, 15 | 0 ke 1 ke 2 tanpa sesi otomatis, ID kanonik, daftar tepercaya saat data rusak, pemulihan dengan revisi identik dan perlindungan dari hasil lama | T1 dan T4 | PASS domain |
| AC-05, 07, 17, 18 | Satu sesi pilihan, tujuan setelah panel, fallback fokus dan Beranda tanpa pemilihan otomatis | T2 dan T3 | PASS domain |
| AC-09, 27 | Kesehatan daftar dipisahkan dari isi, gagal membuka dengan aksi retry dan kembali tanpa sesi parsial | T2 dan T3 | PASS domain |
| AC-11, 12, 13, 16 | ID baru dan sesi lama, hasil terlambat, pelepasan pemilik tersembunyi | T3 dan T4 | PASS domain |
| AC-19, 28 | Klik dari pendaftaran lama dan aksi dari kontribusi terganti ditolak. Pasangan baru dikirim sekali. Panel dan visibilitas menahan dispatch | T3 dan T4 | PASS domain |
| AC-23, 24 | Dua sesi hidup setelah 1.000 pergantian. Penghapusan dan keluar menutup semua sesi yang dibuat tepat sekali | T3 dan T4 | PASS domain |

Pengukuran memori, nilai milik penyedia, icon grafis, preferensi dan input perangkat diulang oleh pemilik tahap produk pada [matriks](../../requirements-traceability.md). Scope 0004 membuktikan aturan transisi dan identitas di domain tanpa menjalankan event loop jendela.

## RC2

[Review independen pertama](review-report.md) menahan G02 pada `3d9d2a5db896398b6a013996bd0cfb236d06d6c6`. Leader mengembalikan contracts ke pengembangan. S04-dev02 Astra high menulis satu kelompok perbaikan untuk [fokus lama](bugs/BUG-001.md) dan [klik pemulihan usang](bugs/BUG-002.md). S04-debug01 dan S04-debug02 Astra high masing masing membuktikan satu gejala di salinan terpisah, lalu berhenti sebelum penyerahan sumber. Pada pelacakan pertama pesan lama merebut fokus dan menghalangi satu pengiriman yang benar. Pada pelacakan kedua pengguna dapat dipulangkan ke Beranda dari sesi B dengan mengklik pesan yang dibuat oleh A.

Kandidat terpadu memeriksa pemasangan dan izin kontrol pada event fokus, serta mengikat pemulihan lokal ke tiket sebelum navigasi. R dan U masing masing lulus 28/28 saat perbaikan fokus dan 30/30 saat perbaikan pemulihan. Leader mengulang kedua staging baru, memeriksa peta dan byte inti lalu menjalankan `sh app/check.sh` dan `git diff --check`, semua exit 0. Sebelas kontrol silang ditolak sebagaimana mestinya. Simulasi observer menghasilkan 0, 2, 7 dan 124. Angka 124 berasal dari proses uji yang sengaja macet. Pengujian terpadu ini menggantikan hasil awal di T4 untuk serah terima teknis. Pemilik gerbang memerlukan review ulang penuh dari basis S03.

## Navigasi

Pada revisi `4806cf03eb9922cb028ca85608b35d0608352304`, [S04-review02](review-report.md) menutup dua temuan sebelumnya dan menahan persetujuan atas tiga pesan atau urutan tambahan. Leader mengembalikan pekerjaan pada Developer baru. S04-dev03 Astra high menulis revisi berikut. Tiga investigator Astra high selesai bergiliran sebelum perbaikan. Setiap temuan memiliki bukti gagal dan pengulangan setelah koreksi.

| Temuan | Pengamatan pembeda | Tes Blood setelah koreksi |
| --- | --- | --- |
| [BUG-003](bugs/BUG-003.md) | Tombol Kembali lama tidak menutup panel berikut, termasuk panel sejenis yang dibuka ulang. Esc masih bekerja dan aktivasi terjadi sekali | 32 dari 32 per target |
| [BUG-004](bugs/BUG-004.md) | Ikon dan tombol plus saat host tersembunyi tidak boleh mengubah susunan atau meminta sesi. Klik sah setelah tampil berlaku sekali | 34 dari 34 per target |
| [BUG-005](bugs/BUG-005.md) | Saat A dilepas, fokus yang sah pada B bertahan. Jika B juga hilang, tetangga C menerima fokus tanpa aktivasi. Konten hilang tetap meminta pemulihan | 36 dari 36 per target |

Leader memeriksa seluruh kandidat sesudah setiap pengalihan hak tulis memakai sumber staging baru. R dan U menghasilkan check exit 0 dan 36 tes lulus dari 36, peta sama 125 baris. Pemeriksaan akhir `sh app/check.sh` dan `git diff --check` exit 0. Paket, lock dan graf sesuai acuan. Sebelas kontrol negatif keluar 1 sesuai alasan yang disyaratkan. Kontrol observer tetap 0, 2, 7 dan 124. Sebelum mengikat tampilan, pertahankan pemisahan tombol lokal dengan perintah global. Gunakan binding milik kontrol saat pesan dibuat. Pengikat UI menggunakan jalur global hanya untuk permintaan host dan perintah menu yang sah. Review berikutnya harus menjangkau keseluruhan rentang terhadap G01b.
