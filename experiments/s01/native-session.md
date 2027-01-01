# S01 · Satu sesi validasi native

S01 G00a menggunakan [bukti build A, B dan F](README.md#bukti-native-f) serta pemeriksaan lokal. Reproduksi GUI seluruh [V1 sampai V6](../../docs/specs/0001-technical-feasibility/verify.md#g00b) milik [S16 T5 Gelombang 06](../../docs/specs/0016-stability-accessibility.md#gerbang-host-g00b) sebelum G09c. Prosedur probe di bawah adalah acuan tindakan. Rekam bukti produk per versi R dan U sesuai profil. Pertahankan uji lokal setiap scope.

| Penanggung jawab | Pekerjaan |
|---|---|
| Leader S01 | Cocokkan state, sumber, build, izin dan tiket. Jaga satu probe. Cocokkan jejak, catat status tiap baris dan tutup proses uji miliknya lewat keputusan normal. |
| Agen Computer | Baca AX dan tampilan S01, kirim input terarah, catat keadaan sebelum Tab, saat pemicu dan sesudah keluar. Jalankan langkah otomatis selama target terverifikasi. |
| Pemilik Mac | Hanya membuka sesi yang memang terkunci. Operator perangkat menangani perubahan fisik monitor, konfirmasi Dock bila akses otomatis terhalang, VoiceOver atau perubahan sistem yang memerlukan izin khusus. |
| Parent | Menilai commit lokal dan batas bukti. Menentukan publikasi sesudah gate. |

## 1. Preflight melalui terminal

Langkah ini hanya membaca metadata, catatan proses dan berkas. Ia aman saat desktop terkunci. Pisahkan waktu mulai dan akhir dari durasi kerja aktif. Jangan memanggil Computer, mengangkat jendela atau menjalankan bundle pada tahap ini.

```sh
git status --short --branch
git log -1 --format="%H %s"
git diff -- experiments/s01
git diff --cached -- experiments/s01
blood --version
sw_vers
uname -m
sysctl -n hw.model hw.memsize
xcodebuild -version
xcrun --show-sdk-version
shasum -a 256 experiments/s01/package.lock
pgrep -x S01
```

Bila xcodebuild tidak tersedia, catat versi CLT lewat `pkgutil --pkg-info=com.apple.pkg.CLTools_Executables`. Catat skala, area kerja, jumlah dan susunan layar dalam pt dan px. Samarkan nomor seri, path pengguna dan data aplikasi lain. Catat status setiap langkah beserta kode keluar. Hasil `pgrep` 1 berarti tidak ada proses. Selain itu periksa PID sebelum berpindah langkah.

| Kondisi | Tindakan berikut |
|---|---|
| Satu proses lama | Jalankan `sh experiments/s01/rc1.sh inspect` dan cocokkan dengan blok shell B di bagian 2. Setelah variabel pid terisi, baca `ps -p "$pid" -o pid=,etime=,comm=`. Periksa nama executable, bundle, hash, runner.log dan status permintaan. Gunakan profil peluncuran yang sudah tercatat oleh Leader. Hindari membaca seluruh environment proses. |
| PID cocok dengan F lama | Simpan observasi sebagai bukti F. Bila sumber produksi, hash executable, konfigurasi atau profil berbeda, beri label arsip. Selesaikan keputusan pada F sebelum membuat profil baru. Jangan memasangkan hasil binary berbeda dalam satu baris lulus. |
| Proses terhenti | Ambil operator.log dan runner.log yang ada, validasi keputusan dan exit. Identifikasi proses baru dari awal. |
| Lebih dari satu proses, PID berganti, jalur asing, profil ambigu, jendela lain atau data pengguna terlihat | Hentikan input. Rekonsiliasi kepemilikan dengan Leader. Jangan mematikan proses, mengirim pintasan global atau memilih keputusan pada jendela yang belum dikenal. |

```sh
sh experiments/s01/headless.sh
```

Gunakan hasil pemeriksaan baru dari commit yang dimaksud. Build CLI menghasilkan executable terpisah dalam direktori temporer. Perintah ini tidak mengirim input. CLI frozen untuk build mengunci dependensi. Pengujian CLI frozen memakai Runner headless untuk scene. Replay memeriksa jejak lama. Ketiganya berbeda dari interaksi dengan jendela asli.

## 2. Persiapan desktop sekali

Sesudah sesi dibuka, verifikasi keadaan pengguna, waktu, satu mesin target, paket yang tersedia dan uji yang diizinkan. Pertahankan izin AX, status tidur, menu, Dock dan aplikasi lain seperti ditemukan. Jangan mematikan proses lain, memaksa sleep, mengubah izin, mengganti pengaturan atau memutus layar milik operator. Batasi tombol dan pembacaan tampilan pada probe dan ikon S01 yang teridentifikasi.

### Dua jalur peluncuran

Semua perintah berikut dimulai di akar repo. Luncurkan hanya satu perintah per proses uji sesudah Mac terbuka dan identitas proses sebelumnya selesai. Terminal A menunggu sampai proses uji keluar. Mode collect dipakai untuk V2 dan V3 di depan. Gunakan mode ketat pada RC1 lengkap dari minimize.

```sh
# Terminal A. Contoh V2 dengan Pengaturan sudah berubah, lalu keluar normal.
sh experiments/s01/rc1.sh collect normal
```

Pada V3 dari depan, ganti perintah Terminal A dengan salah satu baris berikut. Masing masing baris memerlukan proses terpisah.

```sh
sh experiments/s01/rc1.sh collect normal
sh experiments/s01/rc1.sh collect retry
sh experiments/s01/rc1.sh collect skip
```

Untuk RC1 dari minimize, jalankan satu perintah berikut per pilihan.

```sh
sh experiments/s01/rc1.sh retry
sh experiments/s01/rc1.sh skip
```

Launcher mencetak path operator.log lalu jalur bundle sebelum menunggu. Setelah pid dan SHA tertulis, gunakan shell B dari akar repo. Variabel berikut berasal langsung dari pemeriksaan pasif. Ia menerima tepat satu proses, memastikan kepemilikan profil, lokasi binary di bundle uji, kecocokan hash, dan tanda tangan. Jika ada profil lama dan baru dengan PID sama, pemeriksa berhenti. Sebelum melakukan aksi, cocokkan jalur itu dengan peluncur, judul AX dan hash build yang dikehendaki. Hindari peluncuran baru ketika satu PID lama masih aktif. Ulangi inspeksi setelah setiap pergantian proses.

```sh
set -eu
identity=$(sh experiments/s01/rc1.sh inspect)
printf '%s\n' "$identity"
pid=$(printf '%s\n' "$identity" | sed -n 's/^pid=//p')
app=$(printf '%s\n' "$identity" | sed -n 's/^app=//p')
log=$(printf '%s\n' "$identity" | sed -n 's/^log=//p')
test -n "$app" && test -n "$log" && test -n "$pid"
profile=${log%/operator.log}
test "$(pgrep -x S01)" = "$pid"
tail -1 "$profile/runner.log"
```

Untuk profil lama, jika tidak ada launcher aktif dengan keluaran tercetak, periksa catatan sesi dan waktu peluncuran. Pada beberapa profil yang cocok, hanya gunakan path tercetak dari launcher yang telah direkonsiliasi sebagai argumen kedua inspect. Jangan menebak profil dari berkas paling baru.

Jalankan `open "$app"` dari shell B untuk baris reopen saja setelah verifikasi. Jangan memakai `open -n` atau nama generik. Bila perintah itu dijalankan agen, identitas harus sudah cocok sebelum perintah dan diperiksa lagi setelahnya. Jangan mengetik ke terminal saat fokus diukur. Saat GUI ditutup, Terminal A memeriksa exit 0, berkas satu byte 01 untuk normal serta retry atau target absen untuk skip, satu identitas jendela dan penutupan Runner setelah keputusan. Mode collect menerima perubahan konteks sebelum keluar dan mengikat penghitung selama penutupan. Mode collect mencetak `COLLECTED_NEEDS_NATIVE_REVIEW`. Nilai 0 di sini berarti integritas jejak dan berkas lolos. Status V2 dan V3 masih memerlukan pemeriksaan tindakan.

Periksa ulang dari Terminal B sesudah kedua berkas selesai ditulis. Gunakan nilai mode dari baris pertama. Perintah di bawah memakai variabel log dari pemeriksaan PID. Untuk memeriksa arsip dari awal, gunakan contoh replay di bawah.

```sh
mode=$(awk 'NR==1 {for(i=1;i<=NF;i++) if ($i ~ /^mode=/) { sub(/^mode=/,"",$i); print $i }}' "$log")
case "$mode" in normal|retry|skip) ;; *) exit 2 ;; esac
case "$(head -1 "$log")" in
    *scope=collect) sh experiments/s01/rc1.sh collect-trace "$mode" "$log" ;;
    *) sh experiments/s01/rc1.sh trace "$mode" "$log" ;;
esac
```

Replay memerlukan file log dan mode. Perbandingan byte asli dilakukan launcher langsung setelah proses selesai. Catat exit pemeriksaan itu terpisah dari baris exit aplikasi di operator.log. Mode collect tidak dapat menjadi bukti otomatis RC1 walaupun urutan input kebetulan sama. Jika pemeriksaan gagal, pertahankan log dan profil lalu hentikan pengiriman tindakan. Jangan mengubah header atau menyambung proses lain pada PID lama.

Contoh pemeriksaan luring dari root memakai [reopen dan ⌘W](evidence/rc1-d-reopen.log) serta [tombol merah](evidence/rc1-d-close.log). Keduanya harus bertanda COLLECTED_NEEDS_NATIVE_REVIEW. Uji sesi dan bukti aksi tetap milik pengamat native.

```sh
sh experiments/s01/rc1.sh collect-trace skip experiments/s01/evidence/rc1-d-reopen.log
sh experiments/s01/rc1.sh collect-trace retry experiments/s01/evidence/rc1-d-close.log
```

Di Computer, ikuti [langkah verifikasi target](README.md#sesi-computer-untuk-peluncuran-baru). Periksa kembali bundle ID, PID tunggal, judul S01 Runner, satu handle nonnol dan aplikasi tujuan sebelum setiap rangkaian. Pastikan kontrol AX sesuai tujuan. Saat minimize atau hide, hentikan pembacaan UI yang bisa mengaktifkan jendela dan gunakan pengamatan pasif. Ketika tindakan mengubah aplikasi aktif, jangan menekan tombol global. Ulangi kasus dari proses baru bila pengamat mengubah prasyarat.

Satu baris bukti per tindakan dan versi minimal memuat data berikut.

```text
build | commit | SHA256 | OS dan CLT | pin dan hash lock | sesi | V dan pemicu
PID | profil anonim | mode | handle | windows | geometri pt | skala | keadaan host
waktu | input terarah | harapan | hasil dan penghitung | kontrol AX | kondisi berkas
status | exit | sumber tindakan | log | rekaman fokus | keterbatasan | titik ulang
```

Simpan salinan tersanitasi di `experiments/s01/evidence/` dengan nama baru yang menjelaskan versi, pemicu dan pilihan. Pertahankan rekaman sebelumnya. Pada jalur berkas, catat hasil cmp atau test dari profil sementara sebelum ditutup. Catat asal bukti sebagai Computer, operator, host, Runner, injeksi, headless atau replay. Isi status dengan Lulus, Gagal, Belum diuji atau Terhalang.

## 3. S16 T5 V2 · Jendela dan konteks

1. Pilih Pengaturan dengan Tab dan tekan Spasi sekali. Catat nilai aksi dan pengaturan, fokus AX, handle, PID dan open_count. Jalankan `open "$app"` saat aktif. Pastikan hanya PID semula, satu jendela, nilai dan fokus sebelumnya tetap. Uji Spasi dan cocokkan kenaikan tepat satu.
2. Ulangi setelah ⌘H dan setelah minimize dalam dua percobaan. Periksa pemulihan lewat Dock dan lewat reopen secara terpisah. Catat keadaan OS saat tersembunyi dan saat kembali. Bandingkan kontrol serta penghitung sebelum dan sesudah. Input saat tersembunyi hanya boleh diuji bila alat mengirim ke S01 tanpa mengaktifkannya. Jika host mengaktifkan target, catat batas alat. Jangan mengetik ke aplikasi lain.
3. Untuk minimize, rekam aksi tombol kuning atau ⌘M beserta keadaan aktual dari AXMinimized atau observasi host yang tidak mengangkat jendela. Catat apakah jendela benar benar masuk Dock. Nilai `focused: false` juga timbul saat aplikasi lain aktif. Simpan bukti keadaan itu terpisah dari pengukuran fokus. Bila AX mengganti kontrol dengan berbagi, hentikan klik dan ulangi hanya pada kontrol sah.
4. Untuk sleep, pertahankan PID, fokus dan penghitung awal. Tunggu siklus alami perangkat, jangan memaksanya. Setelah perangkat kembali aktif, cocokkan waktu sleep dan wake nyata dengan catatan daya lingkungan yang disaring ke waktu eksperimen. Periksa proses, handle, jumlah jendela, fokus dan satu tindakan sesudah wake. Kunci layar, ⌘H dan aktivasi proses memiliki arti berbeda. Bila tidak ada siklus alami, tandai baris Terhalang dan lanjutkan pengukuran T2 lain yang independen.

## 4. S16 T5 V3 · Keputusan dan pelepasan

Mulai profil baru untuk setiap sel. Jalankan keputusan manual melalui Computer. Replay log dan S01_DECISION tetap di luar kolom input asli.

| Pemicu pertama | Simpan normal | Simpan gagal dan Coba Lagi | Simpan gagal dan keluar tanpa berkas |
|---|---|---|---|
| Tombol merah AX | normal, satu klik | retry, klik saat tahan dan ulangi saat pilihan | skip, pertahankan pilihan final |
| ⌘W | normal, ulangi ketika tahan | retry, ⌘W saat tahan dan pilihan | skip, periksa Enter atau Spasi |
| ⌘Q | normal, ulangi ketika tahan | retry dari depan lewat collect | skip dari depan lewat collect |

- Untuk putaran normal, satu `write=true`, target satu byte 01 dan pesan akhir. Probe wajib melewati modal. Ulang permintaan ketika hitungan masih positif dan saat keputusan menunggu pada jalur gagal. Catat tombol, bukan hanya jenis callback Runner. Jejak Close untuk ⌘Q dapat hadir tanpa callback Quit. Log Runner dan jejak input memiliki fungsi terpisah.
- Saat target macet, cocokkan 12 tick turun monoton, satu gagal awal dan `show=1`. Sebelum Tab baca fokus AX Coba Lagi, bingkai terlihat dan nama kesalahan. Tekan Tab ke Keluar Tanpa Menyimpan lalu Shift+Tab ke Coba Lagi. Gunakan Enter untuk percobaan pertama pada profil retry. Kedua pilihan tetap dapat dijangkau. Aksi latar, penghitung simpan awal dan jumlah jendela tetap. Bila kontrol sudah dipilih ketika ⌘Q berikutnya tiba, bandingkan pilihan sebelum dan sesudah.
- Tambahkan dua profil RC1 ketat di luar matriks depan. Jalankan retry dan skip pada PID terpisah. Tekan ⌘M dan buktikan minimize, lalu kirim ⌘Q dua kali ke S01 selama 12 tick. Setelah dialog terbuka, baca fokus awal sebelum Tab dan kirim ⌘Q sekali lagi pada target aktif. Pertahankan modal ketika klik ikon Dock. Baca ulang AX sebelum navigasi. Cocokkan pemulihan dengan [observasi Dock D](README.md#cara-membaca-pemulihan). Hanya jika ikon S01 sudah dipastikan, jalankan klik. Hentikan percobaan jika Dock tidak dapat dibaca. Bukti operator D tetap sah untuk versi D. Opsi buka bundle hanya menguji reopen. Bila kontrol kedua mencapai fokus saat aplikasi diaktifkan kembali, catat pilihan semula serta perubahan fokus.
- Saat Coba Lagi masih gagal, tunggu `retry_write=false`, periksa jendela tetap sama, kesalahan terbaca, fokus kembali di Coba Lagi. Tunggu watcher membuat subdirektori di profil itu. Tekan Spasi. Setelah `retry_write=true`, pastikan berkas sama berisi 01. Pada proses skip, tekan Tab sampai Keluar Tanpa Menyimpan lalu Spasi. Pastikan tidak ada penulisan ulang maupun target. Pada semua kasus periksa satu keputusan akhir, satu penutupan Runner dengan sisa dan handle nol, status proses dan exit 0. Dilarang menghitung perintah keluaran shell sebagai pemulihan fokus atau terminasi sesi produk.
- Jika Tab pertama justru mencapai Coba Lagi, amati fokus awal lagi di AX dan log sebelum Tab. Bila fokus hilang, simpan jejak sebelum tindakan koreksi dan laporkan gagal. Bila ada jendela kedua, tindakan latar, hasil byte keliru, penghitung penundaan dimulai lagi atau pelepasan dini, hentikan cabang dan tahan T2. Jika izin observasi tidak tersedia, gunakan Terhalang. Tinggalkan pilihan akhir pending bila identitas tidak pasti.
- Simpan log asli, byte dan tindakan tiap pemicu. Ikuti pembagian trace serta collect-trace di bagian 2. Mode RC1 tetap menuntut permintaan berulang, perpindahan fokus jendela dan navigasi modal. Mode observasi menunggu pemeriksaan pengamat.

**Titik henti S16.** Simpan status tiap baris. Bila bukti terhalang, lanjutkan kasus lain yang independen. Tahan G00b, G09c dan S17 selama ada kegagalan atau bukti yang kurang. Ikuti [pemulihan](../../plan/development-waves/S01/resume-report.md) hanya untuk merekonsiliasi arsip S01. Gunakan state S16 untuk integrasi.

## 5. S16 T5 V4 · Geometri dan dua layar

Operator perangkat menyiapkan dua layar aktif dengan skala berbeda dan menentukan layar eksternal yang aman dilepas. Sediakan sumber daya agar tutup laptop tidak memicu tidur tanpa sengaja. Jangan mengubah susunan monitor pengguna selama tidak ada operator. Jika layar kedua atau pengukuran host absen, tandai Terhalang.

| Urutan | Catatan sebelum dan sesudah | Syarat |
|---|---|---|
| Drag area kosong tanpa resize | Terminal mencatat waktu dan PID. AX mengukur frame jendela. Probe membaca origin, ukuran konten, skala, area kerja normal, layar dan nomor handle | Origin berubah dalam pt, ukuran sama. Handler host terpicu. |
| Resize dan lintas layar | Ukuran minimum 360 × 220 pt, skala asal serta tujuan, persegi kerja, kontrol kiri dan kedua tombol | Tidak ada kontrol penting terpotong. Bedakan area konten dari bingkai AppKit. |
| Fullscreen kemudian kembali | Simpan frame normal sebelum dan sesudah. Catat saat transisi dan saat stabil | Data normal tetap valid. Data fullscreen tidak menimpa geometri yang disimpan. |
| Lepas layar setelah keluar lalu buka lagi | Operator melepas monitor khusus uji. Gunakan profil yang sama dan PID baru. Ukur posisi normal serta penyesuaian area kerja | Judul, tombol native dan aksi masih terlihat serta dapat dioperasikan. |
| Lepas layar saat proses masih hidup dan setelah wake alami | Tangkap posisi sebelum event dan sesudah stabil. Cocokkan PID dan konteks | Sesuaikan jika diperlukan. Tunda pengukuran bila host belum siap. |

Varian polling langsung memindah origin melalui API. Ia belum membuktikan drag operator. Periksa pengukuran gerak, peringatan host dan saluran pemulihan normal pada adapter S05 dan S10 yang disetujui. Bukti G00b memerlukan bukti laporan geometri tersimpan. Probe F hanya memuat satu byte uji dan belum dapat membuktikannya.

## 6. S16 T5 V5 dan V6 · Menu serta aksesibilitas

### V5 · Menu, frame dan pemilik Edit

1. Gunakan Retina dan ambil gambar lokal jendela dengan skala dan ukuran pt. Catat pusat serta batas kontrol native, zona drag, tinggi judul dan jarak konten pada ukuran awal serta minimum. Uji drag, dua tombol aplikasi, ruang bebas dan kontrol macOS satu per satu. Catat peringatan host dan dampaknya.
2. Rekam pohon AX serta bahasa tiap menu. Lima nama PRD adalah Workspace, Edit, Tampilan, Jendela dan Bantuan. Cocokkan aksi Pengaturan dan ⌘, masing masing satu kenaikan per input, lalu Sembunyikan dan Keluar di profil sementara. Periksa arah aksi saat fokus beralih. Ctrl atau Cmd pada aplikasi lain merupakan kondisi berhenti.
3. Pada bidang teks uji S16 gunakan teks dummy dalam profil uji, seleksi lokal dan Undo. Uji Edit yang tersedia termasuk Salin, Potong, Tempel, Pilih Semua dan Ulangi. Gunakan clipboard khusus hanya pada sesi yang mengizinkannya. Periksa perubahan hanya pada pemilik input aktif dan pintasan di luar bidang. Hentikan klaim penerimaan bila kontrol yang diuji belum ada.
4. Pada pin saat ini AX menunjukkan S01, Edit, View dan Window. Status V5 terdahulu Gagal. Periksa lagi kemampuan pemasangan lewat WindowHost, label lokal dan routing Edit. Bila belum ada, laporkan bukti ke pemilik Blood UI dan usulkan pemasangan serta penerusan Edit di host. Jangan mengubah bahasa sistem atau mengganti framework. Pertahankan G00b sampai pin atau jalur yang disetujui diuji ulang.

### V6 · Fokus dan aksesibilitas

- Agen mengamati bingkai fokus dan AX saat Tab, Shift+Tab, Enter dan Spasi. Catat teks, peran, posisi pilihan, kontrol di balik keputusan dan pengumuman gagal. Periksa pilihan yang disembunyikan tidak dapat dituju. Rekam dengan dan tanpa modal.
- Operator aksesibilitas memverifikasi keluaran VoiceOver beserta urutan nama, peran, status terpilih dan perubahan error. Jika fitur belum aktif, jadwalkan pengamatan dengan operator yang berwenang. Agen tidak mengaktifkannya. Label AX saja belum membuktikan ucapan.
- Catat tema sistem serta Reduce Motion pada awal, saat berubah secara alami dan sesudahnya dengan proses tetap aktif. Perubahan terencana hanya oleh operator dengan izin. Periksa warna, kontras dan pemulihan fokus tanpa restart. Catat gerak nonesensial lewat rekaman terbatas jendela. Mode Instant sendiri belum membuktikan adaptasi.
- Pada pin ini host mengembalikan mask 32767. Dukungan bit 65536 masih belum terbukti. Bila API pengamatan belum tersedia, catat batas pin dan usulkan notifikasi Blood UI. Jangan memanipulasi nilai kemampuan.

## 7. Serah terima

Periksa berkas log, hasil per versi dan bukti tindakan dengan PID serta konfigurasi yang sama. Tandai percobaan yang diulang, ketergantungan operator dan alasan kegagalan. Tinjau system sleep hanya pada rentang sesi tanpa mengumpulkan informasi aplikasi lain. Jangan menafsirkan interval mutex, hitungan timer atau kunci desktop sebagai tidur sistem. Verifikasi minimum produk terpisah dari OS tertua diuji. Bila hanya tersedia satu versi, batasi klaim di versi tersebut.

Simpan jejak, hentikan hanya probe yang sudah dipastikan milik eksperimen melalui keyboard terarah dan periksa status proses. Hentikan worker, scan state dan beri tahu Parent tentang kasus yang tersisa. Hindari push, perubahan branch atau perubahan status penerimaan produk. Rekam pengesahan jalur adapter dan minimum macOS sebelum G00b lalu G09c dan S17.

## Penutupan validasi host di S16

Gunakan [protokol G00b](../../docs/specs/0001-technical-feasibility/verify.md#g00b) mulai dari V1. Rekam build, lock, sistem, bukti sesi terintegrasi, geometri dua layar, masukan terarah saat jendela tetap tersembunyi, tidur dan wake alami, RC1 serta keputusan akhir. Jika aksi alat membangunkan jendela atau meraih aplikasi lain, hentikan stimulus. Klik Dock harus punya catatan operator atau identifikasi AX yang sah. Fokus false dan waktu padam layar saja tidak cukup. Pertahankan kepemilikan perangkat oleh operator dan akses yang ada. Ulangi sesudah penggantian adapter dan pin. G00b juga meminta batas OS dan API akhir.
