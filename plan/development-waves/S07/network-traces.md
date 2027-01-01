# S07 · Jejak native RC5 untuk AC-02

Build main `03c1637ee69e1a714f6ab5b095a876d382ae200d`, tree app `27002f50eef0300669cd06caa666f35e21ba9282`. Delapan proses produk yang berbeda, masing-masing dengan HOME baru di luar checkout. Satu jendela native per proses. Pada setiap langkah konten 760 × 480 pt, skala 2×. Mac16,11 arm64, RAM 24 GiB, macOS 27.3.1, AC, Blood 0.0.23 d1b78d0b, CLT 27.3.0.0.1796019205, Apple clang 21.0.0. Aplikasi lain tetap berjalan. Tidak ada pengukuran performa. Proses baru diluncurkan berurutan setelah cache build dan UI terpakai. Jam dinding UTC dan CLOCK_MONOTONIC dalam ns.

## Metode dan batas

Pengamat lokal RC5 v2 dikompilasi terpisah untuk pengujian. Loader memuat pengamat bersama proses uji saat peluncuran. Pengamat hanya menerima kontrol, Workspace dan WorkspaceTest. Pengukuran dimulai sebelum main dan berakhir saat proses keluar. Setiap catatan memuat PID dan waktu monoton. Pengamat menghitung panggilan API sebelum meneruskan argumen ke sistem. Penilaian memakai getaddrinfo, gethostbyname, gethostbyname2, pembukaan socket IPv4 dan IPv6, connect, connectx, send, sendto dan sendmsg. Pengiriman internal dari send ke sendto dihitung satu kali. Pengiriman AF_UNIX dengan keluarga alamat eksplisit atau terverifikasi melalui getsockname dicatat sebagai IPC. Keluarga tak diketahui tetap dihitung. Tidak ada pencatatan isi pesan. Pemeriksaan simbol dan dependensi bundle G01b melengkapi pengukuran API. Cakupan terbatas pada jalur ini, tanpa klaim seluruh syscall kernel atau seluruh pustaka jaringan lain. S17 mengulang pada kandidat akhir.

Pengendali uji memeriksa identitas bundle, satu UiMetalView terlihat, aplikasi aktif dan jendela key. Pengendali membaca accessibilityChildren lokal dari tampilan tersebut. Pilih tombol Tambah Aplikasi berdasarkan lebar 216 pt untuk konten atau 44 pt untuk +. Aktifkan melalui accessibilityPerformPress dan periksa fokus Kembali. Kirim Escape dengan keyCode 53 pada antrean event jendela itu atau tekan Kembali melalui AX. Periksa fokus akhir pada kontrol asal sebelum meminta aplikasi keluar. Uji ini tidak mengirim input global. VoiceOver lengkap tetap di G00b. Mode offline menolak network* dengan sandbox-exec. Mode online menjalankan bundle tanpa penolakan jaringan tambahan. Tidak ada lalu lintas kalibrasi yang berasal dari produk.

## Kalibrasi terpisah

Jendela waktu 2027-01-01T23:40:12Z sampai 2027-01-01T23:40:21Z. SHA-256 pengamat `e50a37ecdff790a67ce33a56c6d39e1089247f6bd0a2b4bc37ea0f00d03fc056`, kontrol `9a6ec74989f297bde42f9e89187edcdd90dbc0571d8a32d2555f2015fca0e680`. Satu kontrol tenang dan satu kontrol aktif dengan jeda awal. Keduanya keluar 0. Resolusi alamat numerik dan localhost berhasil. Resolusi dengan AI_NUMERICHOST pada localhost gagal seperti diharapkan. Dua socket IP dan koneksi loopback gagal terukur. connectx, send, sendto dan sendmsg memakai deskriptor tidak valid. Pengiriman datagram pada socketpair AF_UNIX berhasil tanpa menambah hitungan jaringan.

~~~text
RC5 pid=27837 mono_ns=534226811569000 stage=observer-ready attempts=0
CONTROL pid=27837 mono_ns=534226811932000 event=start result=0
CONTROL pid=27837 mono_ns=534226811961000 event=quiet_begin result=0
CONTROL pid=27837 mono_ns=534227113089000 event=quiet_end result=0
RC5 pid=27837 mono_ns=534227113183000 stage=observer-end attempts=0
RC5 pid=27838 mono_ns=534227124159000 stage=observer-ready attempts=0
CONTROL pid=27838 mono_ns=534227124390000 event=start result=0
CONTROL pid=27838 mono_ns=534227124409000 event=quiet_begin result=0
CONTROL pid=27838 mono_ns=534227428775000 event=quiet_end result=0
RC5 pid=27838 mono_ns=534227428842000 call=getaddrinfo n=1
CONTROL pid=27838 mono_ns=534227431767000 event=resolve_numeric result=0
RC5 pid=27838 mono_ns=534227431812000 call=getaddrinfo n=2
CONTROL pid=27838 mono_ns=534227431821000 event=resolve_rejected result=8
RC5 pid=27838 mono_ns=534227431826000 call=getaddrinfo n=3
CONTROL pid=27838 mono_ns=534227432476000 event=resolve_localhost result=0
RC5 pid=27838 mono_ns=534227432509000 call=gethostbyname n=4
RC5 pid=27838 mono_ns=534227432695000 call=gethostbyname2 n=5
CONTROL pid=27838 mono_ns=534227432910000 event=resolve_legacy_local result=0
RC5 pid=27838 mono_ns=534227432921000 call=socket-ip n=6
RC5 pid=27838 mono_ns=534227432942000 call=socket-ip n=7
RC5 pid=27838 mono_ns=534227432968000 call=connect n=8
CONTROL pid=27838 mono_ns=534235213669000 event=connect_failed result=60
RC5 pid=27838 mono_ns=534235213788000 call=connectx n=9
CONTROL pid=27838 mono_ns=534235213806000 event=connectx_failed result=9
RC5 pid=27838 mono_ns=534235213818000 call=send n=10
CONTROL pid=27838 mono_ns=534235213834000 event=send_failed result=9
RC5 pid=27838 mono_ns=534235213843000 call=sendto n=11
CONTROL pid=27838 mono_ns=534235213856000 event=sendto_failed result=9
RC5 pid=27838 mono_ns=534235213865000 call=sendmsg n=12
CONTROL pid=27838 mono_ns=534235213873000 event=sendmsg_failed result=9
IPC pid=27838 mono_ns=534235213898000 local=sendto family=AF_UNIX
CONTROL pid=27838 mono_ns=534235213912000 event=local_ipc result=0
CONTROL pid=27838 mono_ns=534235213928000 event=complete result=0
RC5 pid=27838 mono_ns=534235213979000 stage=observer-end attempts=12
~~~

## Matriks hasil

Semua proses produk keluar 0 dan melaporkan pesan “Pemasangan aplikasi belum tersedia di versi ini.”. Pada setiap langkah terdapat 0 aplikasi. Di panel, tombol konten asli tidak dapat dijangkau. Nama, peran, ukuran, fokus dan daftar diperiksa dari node AX yang tercatat di bawah.

| Profil | Pemicu | Kembali | Mode | PID | Aktivasi ns | Fokus kembali ns | Fokus akhir | Upaya |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| R | Konten | Esc | offline | 27864 | 534236259740000 | 534237067859000 | Konten | 0 |
| R | Konten | Kembali | online | 27896 | 534238204797000 | 534239025827000 | Konten | 0 |
| R | + | Esc | online | 27928 | 534240146323000 | 534240982120000 | + | 0 |
| R | + | Kembali | offline | 27960 | 534242089068000 | 534242921608000 | + | 0 |
| U | Konten | Esc | offline | 27992 | 534244038128000 | 534244871662000 | Konten | 0 |
| U | Konten | Kembali | online | 29669 | 534648556880000 | 534649390470000 | Konten | 0 |
| U | + | Esc | online | 29752 | 534650465829000 | 534651290723000 | + | 0 |
| U | + | Kembali | offline | 29800 | 534652380142000 | 534653206385000 | + | 0 |

## Rekaman per proses

Urutan awal tiap rekaman adalah waktu mulai, mode, SHA-256 executable dan PID. Waktu akhir dicatat sesudah proses selesai.

### R · Konten · Esc · PID 27864

~~~text
start=2027-01-01T23:40:21Z
mode=offline
ad1058434dbbbf6503008b81a9167db30717d2b6fca401d97786ed09a51cb574
pid=27864
RC5 pid=27864 mono_ns=534235343013000 stage=observer-ready attempts=0
active=1 key=1 main=1
sample pid=27864 bundle=io.github.ojiepermana.workspace origin=content return=escape window=34856
RC5 pid=27864 mono_ns=534235849354000 stage=resize attempts=0
active=1 key=1 main=1
sample pid=27864 step=1 pt=760x480 scale=2 nodes=15
AX step=1 role=AXGroup name= w=760 h=480 focus=0
AX step=1 role=AXGroup name= w=64 h=480 focus=0
AX step=1 role=AXGroup name= w=44 h=44 focus=0
AX step=1 role=AXButton name=Tambah Aplikasi w=44 h=44 focus=0
AX step=1 role=AXGroup name= w=44 h=44 focus=0
AX step=1 role=AXButton name=Pengaturan w=44 h=44 focus=0
AX step=1 role=AXGroup name= w=696 h=480 focus=0
AX step=1 role=AXGroup name= w=696 h=48 focus=0
AX step=1 role=AXStaticText name=Workspace w=664 h=19 focus=0
AX step=1 role=AXGroup name= w=696 h=408 focus=0
AX step=1 role=AXStaticText name=Belum ada aplikasi w=648 h=28 focus=0
AX step=1 role=AXStaticText name=Aplikasi yang Anda pasang nanti akan muncul di MiniDock. w=648 h=19 focus=0
AX step=1 role=AXButton name=Tambah Aplikasi w=216 h=44 focus=0
AX step=1 role=AXGroup name= w=696 h=24 focus=0
AX step=1 role=AXStaticText name=0 aplikasi w=664 h=14 focus=0
RC5 pid=27864 mono_ns=534236259740000 stage=activate attempts=0
active=1 key=1 main=1
sample pid=27864 step=2 pt=760x480 scale=2 nodes=14
AX step=2 role=AXGroup name= w=760 h=480 focus=0
AX step=2 role=AXGroup name= w=64 h=480 focus=0
AX step=2 role=AXGroup name= w=44 h=44 focus=0
AX step=2 role=AXButton name=Tambah Aplikasi w=44 h=44 focus=0
AX step=2 role=AXGroup name= w=44 h=44 focus=0
AX step=2 role=AXButton name=Pengaturan w=44 h=44 focus=0
AX step=2 role=AXGroup name= w=696 h=480 focus=0
AX step=2 role=AXGroup name= w=696 h=48 focus=0
AX step=2 role=AXStaticText name=Tambah Aplikasi w=664 h=19 focus=0
AX step=2 role=AXGroup name= w=696 h=408 focus=0
AX step=2 role=AXStaticText name=Pemasangan aplikasi belum tersedia di versi ini. w=648 h=19 focus=0
AX step=2 role=AXButton name=Kembali w=216 h=44 focus=1
AX step=2 role=AXGroup name= w=696 h=24 focus=0
AX step=2 role=AXStaticText name=0 aplikasi w=664 h=14 focus=0
RC5 pid=27864 mono_ns=534236665149000 stage=return attempts=0
active=1 key=1 main=1
sample pid=27864 step=3 pt=760x480 scale=2 nodes=15
AX step=3 role=AXGroup name= w=760 h=480 focus=0
AX step=3 role=AXGroup name= w=64 h=480 focus=0
AX step=3 role=AXGroup name= w=44 h=44 focus=0
AX step=3 role=AXButton name=Tambah Aplikasi w=44 h=44 focus=0
AX step=3 role=AXGroup name= w=44 h=44 focus=0
AX step=3 role=AXButton name=Pengaturan w=44 h=44 focus=0
AX step=3 role=AXGroup name= w=696 h=480 focus=0
AX step=3 role=AXGroup name= w=696 h=48 focus=0
AX step=3 role=AXStaticText name=Workspace w=664 h=19 focus=0
AX step=3 role=AXGroup name= w=696 h=408 focus=0
AX step=3 role=AXStaticText name=Belum ada aplikasi w=648 h=28 focus=0
AX step=3 role=AXStaticText name=Aplikasi yang Anda pasang nanti akan muncul di MiniDock. w=648 h=19 focus=0
AX step=3 role=AXButton name=Tambah Aplikasi w=216 h=44 focus=1
AX step=3 role=AXGroup name= w=696 h=24 focus=0
AX step=3 role=AXStaticText name=0 aplikasi w=664 h=14 focus=0
RC5 pid=27864 mono_ns=534237067859000 stage=focus-restored attempts=0
RC5 pid=27864 mono_ns=534237081838000 stage=observer-end attempts=0
end=2027-01-01T23:40:23Z
~~~

### R · Konten · Kembali · PID 27896

~~~text
start=2027-01-01T23:40:23Z
mode=online
ad1058434dbbbf6503008b81a9167db30717d2b6fca401d97786ed09a51cb574
pid=27896
RC5 pid=27896 mono_ns=534237283202000 stage=observer-ready attempts=0
active=1 key=1 main=1
sample pid=27896 bundle=io.github.ojiepermana.workspace origin=content return=back window=34864
RC5 pid=27896 mono_ns=534237793749000 stage=resize attempts=0
active=1 key=1 main=1
sample pid=27896 step=1 pt=760x480 scale=2 nodes=15
AX step=1 role=AXGroup name= w=760 h=480 focus=0
AX step=1 role=AXGroup name= w=64 h=480 focus=0
AX step=1 role=AXGroup name= w=44 h=44 focus=0
AX step=1 role=AXButton name=Tambah Aplikasi w=44 h=44 focus=0
AX step=1 role=AXGroup name= w=44 h=44 focus=0
AX step=1 role=AXButton name=Pengaturan w=44 h=44 focus=0
AX step=1 role=AXGroup name= w=696 h=480 focus=0
AX step=1 role=AXGroup name= w=696 h=48 focus=0
AX step=1 role=AXStaticText name=Workspace w=664 h=19 focus=0
AX step=1 role=AXGroup name= w=696 h=408 focus=0
AX step=1 role=AXStaticText name=Belum ada aplikasi w=648 h=28 focus=0
AX step=1 role=AXStaticText name=Aplikasi yang Anda pasang nanti akan muncul di MiniDock. w=648 h=19 focus=0
AX step=1 role=AXButton name=Tambah Aplikasi w=216 h=44 focus=0
AX step=1 role=AXGroup name= w=696 h=24 focus=0
AX step=1 role=AXStaticText name=0 aplikasi w=664 h=14 focus=0
RC5 pid=27896 mono_ns=534238204797000 stage=activate attempts=0
active=1 key=1 main=1
sample pid=27896 step=2 pt=760x480 scale=2 nodes=14
AX step=2 role=AXGroup name= w=760 h=480 focus=0
AX step=2 role=AXGroup name= w=64 h=480 focus=0
AX step=2 role=AXGroup name= w=44 h=44 focus=0
AX step=2 role=AXButton name=Tambah Aplikasi w=44 h=44 focus=0
AX step=2 role=AXGroup name= w=44 h=44 focus=0
AX step=2 role=AXButton name=Pengaturan w=44 h=44 focus=0
AX step=2 role=AXGroup name= w=696 h=480 focus=0
AX step=2 role=AXGroup name= w=696 h=48 focus=0
AX step=2 role=AXStaticText name=Tambah Aplikasi w=664 h=19 focus=0
AX step=2 role=AXGroup name= w=696 h=408 focus=0
AX step=2 role=AXStaticText name=Pemasangan aplikasi belum tersedia di versi ini. w=648 h=19 focus=0
AX step=2 role=AXButton name=Kembali w=216 h=44 focus=1
AX step=2 role=AXGroup name= w=696 h=24 focus=0
AX step=2 role=AXStaticText name=0 aplikasi w=664 h=14 focus=0
RC5 pid=27896 mono_ns=534238624361000 stage=return attempts=0
active=1 key=1 main=1
sample pid=27896 step=3 pt=760x480 scale=2 nodes=15
AX step=3 role=AXGroup name= w=760 h=480 focus=0
AX step=3 role=AXGroup name= w=64 h=480 focus=0
AX step=3 role=AXGroup name= w=44 h=44 focus=0
AX step=3 role=AXButton name=Tambah Aplikasi w=44 h=44 focus=0
AX step=3 role=AXGroup name= w=44 h=44 focus=0
AX step=3 role=AXButton name=Pengaturan w=44 h=44 focus=0
AX step=3 role=AXGroup name= w=696 h=480 focus=0
AX step=3 role=AXGroup name= w=696 h=48 focus=0
AX step=3 role=AXStaticText name=Workspace w=664 h=19 focus=0
AX step=3 role=AXGroup name= w=696 h=408 focus=0
AX step=3 role=AXStaticText name=Belum ada aplikasi w=648 h=28 focus=0
AX step=3 role=AXStaticText name=Aplikasi yang Anda pasang nanti akan muncul di MiniDock. w=648 h=19 focus=0
AX step=3 role=AXButton name=Tambah Aplikasi w=216 h=44 focus=1
AX step=3 role=AXGroup name= w=696 h=24 focus=0
AX step=3 role=AXStaticText name=0 aplikasi w=664 h=14 focus=0
RC5 pid=27896 mono_ns=534239025827000 stage=focus-restored attempts=0
IPC pid=27896 mono_ns=534239026095000 local=sendto family=AF_UNIX
RC5 pid=27896 mono_ns=534239035358000 stage=observer-end attempts=0
end=2027-01-01T23:40:25Z
~~~

### R · + · Esc · PID 27928

~~~text
start=2027-01-01T23:40:25Z
mode=online
ad1058434dbbbf6503008b81a9167db30717d2b6fca401d97786ed09a51cb574
pid=27928
RC5 pid=27928 mono_ns=534239215364000 stage=observer-ready attempts=0
active=1 key=1 main=1
sample pid=27928 bundle=io.github.ojiepermana.workspace origin=plus return=escape window=34872
RC5 pid=27928 mono_ns=534239726610000 stage=resize attempts=0
active=1 key=1 main=1
sample pid=27928 step=1 pt=760x480 scale=2 nodes=15
AX step=1 role=AXGroup name= w=760 h=480 focus=0
AX step=1 role=AXGroup name= w=64 h=480 focus=0
AX step=1 role=AXGroup name= w=44 h=44 focus=0
AX step=1 role=AXButton name=Tambah Aplikasi w=44 h=44 focus=0
AX step=1 role=AXGroup name= w=44 h=44 focus=0
AX step=1 role=AXButton name=Pengaturan w=44 h=44 focus=0
AX step=1 role=AXGroup name= w=696 h=480 focus=0
AX step=1 role=AXGroup name= w=696 h=48 focus=0
AX step=1 role=AXStaticText name=Workspace w=664 h=19 focus=0
AX step=1 role=AXGroup name= w=696 h=408 focus=0
AX step=1 role=AXStaticText name=Belum ada aplikasi w=648 h=28 focus=0
AX step=1 role=AXStaticText name=Aplikasi yang Anda pasang nanti akan muncul di MiniDock. w=648 h=19 focus=0
AX step=1 role=AXButton name=Tambah Aplikasi w=216 h=44 focus=0
AX step=1 role=AXGroup name= w=696 h=24 focus=0
AX step=1 role=AXStaticText name=0 aplikasi w=664 h=14 focus=0
RC5 pid=27928 mono_ns=534240146323000 stage=activate attempts=0
active=1 key=1 main=1
sample pid=27928 step=2 pt=760x480 scale=2 nodes=14
AX step=2 role=AXGroup name= w=760 h=480 focus=0
AX step=2 role=AXGroup name= w=64 h=480 focus=0
AX step=2 role=AXGroup name= w=44 h=44 focus=0
AX step=2 role=AXButton name=Tambah Aplikasi w=44 h=44 focus=0
AX step=2 role=AXGroup name= w=44 h=44 focus=0
AX step=2 role=AXButton name=Pengaturan w=44 h=44 focus=0
AX step=2 role=AXGroup name= w=696 h=480 focus=0
AX step=2 role=AXGroup name= w=696 h=48 focus=0
AX step=2 role=AXStaticText name=Tambah Aplikasi w=664 h=19 focus=0
AX step=2 role=AXGroup name= w=696 h=408 focus=0
AX step=2 role=AXStaticText name=Pemasangan aplikasi belum tersedia di versi ini. w=648 h=19 focus=0
AX step=2 role=AXButton name=Kembali w=216 h=44 focus=1
AX step=2 role=AXGroup name= w=696 h=24 focus=0
AX step=2 role=AXStaticText name=0 aplikasi w=664 h=14 focus=0
RC5 pid=27928 mono_ns=534240564470000 stage=return attempts=0
active=1 key=1 main=1
sample pid=27928 step=3 pt=760x480 scale=2 nodes=15
AX step=3 role=AXGroup name= w=760 h=480 focus=0
AX step=3 role=AXGroup name= w=64 h=480 focus=0
AX step=3 role=AXGroup name= w=44 h=44 focus=0
AX step=3 role=AXButton name=Tambah Aplikasi w=44 h=44 focus=1
AX step=3 role=AXGroup name= w=44 h=44 focus=0
AX step=3 role=AXButton name=Pengaturan w=44 h=44 focus=0
AX step=3 role=AXGroup name= w=696 h=480 focus=0
AX step=3 role=AXGroup name= w=696 h=48 focus=0
AX step=3 role=AXStaticText name=Workspace w=664 h=19 focus=0
AX step=3 role=AXGroup name= w=696 h=408 focus=0
AX step=3 role=AXStaticText name=Belum ada aplikasi w=648 h=28 focus=0
AX step=3 role=AXStaticText name=Aplikasi yang Anda pasang nanti akan muncul di MiniDock. w=648 h=19 focus=0
AX step=3 role=AXButton name=Tambah Aplikasi w=216 h=44 focus=0
AX step=3 role=AXGroup name= w=696 h=24 focus=0
AX step=3 role=AXStaticText name=0 aplikasi w=664 h=14 focus=0
RC5 pid=27928 mono_ns=534240982120000 stage=focus-restored attempts=0
IPC pid=27928 mono_ns=534240982308000 local=sendto family=AF_UNIX
RC5 pid=27928 mono_ns=534240995613000 stage=observer-end attempts=0
end=2027-01-01T23:40:27Z
~~~

### R · + · Kembali · PID 27960

~~~text
start=2027-01-01T23:40:27Z
mode=offline
ad1058434dbbbf6503008b81a9167db30717d2b6fca401d97786ed09a51cb574
pid=27960
RC5 pid=27960 mono_ns=534241153739000 stage=observer-ready attempts=0
active=1 key=1 main=1
sample pid=27960 bundle=io.github.ojiepermana.workspace origin=plus return=back window=34880
RC5 pid=27960 mono_ns=534241671915000 stage=resize attempts=0
active=1 key=1 main=1
sample pid=27960 step=1 pt=760x480 scale=2 nodes=15
AX step=1 role=AXGroup name= w=760 h=480 focus=0
AX step=1 role=AXGroup name= w=64 h=480 focus=0
AX step=1 role=AXGroup name= w=44 h=44 focus=0
AX step=1 role=AXButton name=Tambah Aplikasi w=44 h=44 focus=0
AX step=1 role=AXGroup name= w=44 h=44 focus=0
AX step=1 role=AXButton name=Pengaturan w=44 h=44 focus=0
AX step=1 role=AXGroup name= w=696 h=480 focus=0
AX step=1 role=AXGroup name= w=696 h=48 focus=0
AX step=1 role=AXStaticText name=Workspace w=664 h=19 focus=0
AX step=1 role=AXGroup name= w=696 h=408 focus=0
AX step=1 role=AXStaticText name=Belum ada aplikasi w=648 h=28 focus=0
AX step=1 role=AXStaticText name=Aplikasi yang Anda pasang nanti akan muncul di MiniDock. w=648 h=19 focus=0
AX step=1 role=AXButton name=Tambah Aplikasi w=216 h=44 focus=0
AX step=1 role=AXGroup name= w=696 h=24 focus=0
AX step=1 role=AXStaticText name=0 aplikasi w=664 h=14 focus=0
RC5 pid=27960 mono_ns=534242089068000 stage=activate attempts=0
active=1 key=1 main=1
sample pid=27960 step=2 pt=760x480 scale=2 nodes=14
AX step=2 role=AXGroup name= w=760 h=480 focus=0
AX step=2 role=AXGroup name= w=64 h=480 focus=0
AX step=2 role=AXGroup name= w=44 h=44 focus=0
AX step=2 role=AXButton name=Tambah Aplikasi w=44 h=44 focus=0
AX step=2 role=AXGroup name= w=44 h=44 focus=0
AX step=2 role=AXButton name=Pengaturan w=44 h=44 focus=0
AX step=2 role=AXGroup name= w=696 h=480 focus=0
AX step=2 role=AXGroup name= w=696 h=48 focus=0
AX step=2 role=AXStaticText name=Tambah Aplikasi w=664 h=19 focus=0
AX step=2 role=AXGroup name= w=696 h=408 focus=0
AX step=2 role=AXStaticText name=Pemasangan aplikasi belum tersedia di versi ini. w=648 h=19 focus=0
AX step=2 role=AXButton name=Kembali w=216 h=44 focus=1
AX step=2 role=AXGroup name= w=696 h=24 focus=0
AX step=2 role=AXStaticText name=0 aplikasi w=664 h=14 focus=0
RC5 pid=27960 mono_ns=534242506782000 stage=return attempts=0
active=1 key=1 main=1
sample pid=27960 step=3 pt=760x480 scale=2 nodes=15
AX step=3 role=AXGroup name= w=760 h=480 focus=0
AX step=3 role=AXGroup name= w=64 h=480 focus=0
AX step=3 role=AXGroup name= w=44 h=44 focus=0
AX step=3 role=AXButton name=Tambah Aplikasi w=44 h=44 focus=1
AX step=3 role=AXGroup name= w=44 h=44 focus=0
AX step=3 role=AXButton name=Pengaturan w=44 h=44 focus=0
AX step=3 role=AXGroup name= w=696 h=480 focus=0
AX step=3 role=AXGroup name= w=696 h=48 focus=0
AX step=3 role=AXStaticText name=Workspace w=664 h=19 focus=0
AX step=3 role=AXGroup name= w=696 h=408 focus=0
AX step=3 role=AXStaticText name=Belum ada aplikasi w=648 h=28 focus=0
AX step=3 role=AXStaticText name=Aplikasi yang Anda pasang nanti akan muncul di MiniDock. w=648 h=19 focus=0
AX step=3 role=AXButton name=Tambah Aplikasi w=216 h=44 focus=0
AX step=3 role=AXGroup name= w=696 h=24 focus=0
AX step=3 role=AXStaticText name=0 aplikasi w=664 h=14 focus=0
RC5 pid=27960 mono_ns=534242921608000 stage=focus-restored attempts=0
RC5 pid=27960 mono_ns=534242942510000 stage=observer-end attempts=0
end=2027-01-01T23:40:29Z
~~~

### U · Konten · Esc · PID 27992

~~~text
start=2027-01-01T23:40:29Z
mode=offline
5c330f3ffe06733439a5a3572bfbac9d360ba7c8f0c9ff0612f9e62352fdcf4e
pid=27992
RC5 pid=27992 mono_ns=534243102544000 stage=observer-ready attempts=0
active=1 key=1 main=1
sample pid=27992 bundle=io.github.ojiepermana.workspace.test origin=content return=escape window=34888
RC5 pid=27992 mono_ns=534243627708000 stage=resize attempts=0
active=1 key=1 main=1
sample pid=27992 step=1 pt=760x480 scale=2 nodes=15
AX step=1 role=AXGroup name= w=760 h=480 focus=0
AX step=1 role=AXGroup name= w=64 h=480 focus=0
AX step=1 role=AXGroup name= w=44 h=44 focus=0
AX step=1 role=AXButton name=Tambah Aplikasi w=44 h=44 focus=0
AX step=1 role=AXGroup name= w=44 h=44 focus=0
AX step=1 role=AXButton name=Pengaturan w=44 h=44 focus=0
AX step=1 role=AXGroup name= w=696 h=480 focus=0
AX step=1 role=AXGroup name= w=696 h=48 focus=0
AX step=1 role=AXStaticText name=Workspace w=664 h=19 focus=0
AX step=1 role=AXGroup name= w=696 h=408 focus=0
AX step=1 role=AXStaticText name=Belum ada aplikasi w=648 h=28 focus=0
AX step=1 role=AXStaticText name=Aplikasi yang Anda pasang nanti akan muncul di MiniDock. w=648 h=19 focus=0
AX step=1 role=AXButton name=Tambah Aplikasi w=216 h=44 focus=0
AX step=1 role=AXGroup name= w=696 h=24 focus=0
AX step=1 role=AXStaticText name=0 aplikasi w=664 h=14 focus=0
RC5 pid=27992 mono_ns=534244038128000 stage=activate attempts=0
active=1 key=1 main=1
sample pid=27992 step=2 pt=760x480 scale=2 nodes=14
AX step=2 role=AXGroup name= w=760 h=480 focus=0
AX step=2 role=AXGroup name= w=64 h=480 focus=0
AX step=2 role=AXGroup name= w=44 h=44 focus=0
AX step=2 role=AXButton name=Tambah Aplikasi w=44 h=44 focus=0
AX step=2 role=AXGroup name= w=44 h=44 focus=0
AX step=2 role=AXButton name=Pengaturan w=44 h=44 focus=0
AX step=2 role=AXGroup name= w=696 h=480 focus=0
AX step=2 role=AXGroup name= w=696 h=48 focus=0
AX step=2 role=AXStaticText name=Tambah Aplikasi w=664 h=19 focus=0
AX step=2 role=AXGroup name= w=696 h=408 focus=0
AX step=2 role=AXStaticText name=Pemasangan aplikasi belum tersedia di versi ini. w=648 h=19 focus=0
AX step=2 role=AXButton name=Kembali w=216 h=44 focus=1
AX step=2 role=AXGroup name= w=696 h=24 focus=0
AX step=2 role=AXStaticText name=0 aplikasi w=664 h=14 focus=0
RC5 pid=27992 mono_ns=534244454734000 stage=return attempts=0
active=1 key=1 main=1
sample pid=27992 step=3 pt=760x480 scale=2 nodes=15
AX step=3 role=AXGroup name= w=760 h=480 focus=0
AX step=3 role=AXGroup name= w=64 h=480 focus=0
AX step=3 role=AXGroup name= w=44 h=44 focus=0
AX step=3 role=AXButton name=Tambah Aplikasi w=44 h=44 focus=0
AX step=3 role=AXGroup name= w=44 h=44 focus=0
AX step=3 role=AXButton name=Pengaturan w=44 h=44 focus=0
AX step=3 role=AXGroup name= w=696 h=480 focus=0
AX step=3 role=AXGroup name= w=696 h=48 focus=0
AX step=3 role=AXStaticText name=Workspace w=664 h=19 focus=0
AX step=3 role=AXGroup name= w=696 h=408 focus=0
AX step=3 role=AXStaticText name=Belum ada aplikasi w=648 h=28 focus=0
AX step=3 role=AXStaticText name=Aplikasi yang Anda pasang nanti akan muncul di MiniDock. w=648 h=19 focus=0
AX step=3 role=AXButton name=Tambah Aplikasi w=216 h=44 focus=1
AX step=3 role=AXGroup name= w=696 h=24 focus=0
AX step=3 role=AXStaticText name=0 aplikasi w=664 h=14 focus=0
RC5 pid=27992 mono_ns=534244871662000 stage=focus-restored attempts=0
RC5 pid=27992 mono_ns=534244889331000 stage=observer-end attempts=0
end=2027-01-01T23:40:31Z
~~~

### U · Konten · Kembali · PID 29669

~~~text
start=2027-01-01T23:47:14Z
mode=online
5c330f3ffe06733439a5a3572bfbac9d360ba7c8f0c9ff0612f9e62352fdcf4e
pid=29669
RC5 pid=29669 mono_ns=534647619599000 stage=observer-ready attempts=0
active=1 key=1 main=1
sample pid=29669 bundle=io.github.ojiepermana.workspace.test origin=content return=back window=34977
RC5 pid=29669 mono_ns=534648140788000 stage=resize attempts=0
active=1 key=1 main=1
sample pid=29669 step=1 pt=760x480 scale=2 nodes=15
AX step=1 role=AXGroup name= w=760 h=480 focus=0
AX step=1 role=AXGroup name= w=64 h=480 focus=0
AX step=1 role=AXGroup name= w=44 h=44 focus=0
AX step=1 role=AXButton name=Tambah Aplikasi w=44 h=44 focus=0
AX step=1 role=AXGroup name= w=44 h=44 focus=0
AX step=1 role=AXButton name=Pengaturan w=44 h=44 focus=0
AX step=1 role=AXGroup name= w=696 h=480 focus=0
AX step=1 role=AXGroup name= w=696 h=48 focus=0
AX step=1 role=AXStaticText name=Workspace w=664 h=19 focus=0
AX step=1 role=AXGroup name= w=696 h=408 focus=0
AX step=1 role=AXStaticText name=Belum ada aplikasi w=648 h=28 focus=0
AX step=1 role=AXStaticText name=Aplikasi yang Anda pasang nanti akan muncul di MiniDock. w=648 h=19 focus=0
AX step=1 role=AXButton name=Tambah Aplikasi w=216 h=44 focus=0
AX step=1 role=AXGroup name= w=696 h=24 focus=0
AX step=1 role=AXStaticText name=0 aplikasi w=664 h=14 focus=0
RC5 pid=29669 mono_ns=534648556880000 stage=activate attempts=0
active=1 key=1 main=1
sample pid=29669 step=2 pt=760x480 scale=2 nodes=14
AX step=2 role=AXGroup name= w=760 h=480 focus=0
AX step=2 role=AXGroup name= w=64 h=480 focus=0
AX step=2 role=AXGroup name= w=44 h=44 focus=0
AX step=2 role=AXButton name=Tambah Aplikasi w=44 h=44 focus=0
AX step=2 role=AXGroup name= w=44 h=44 focus=0
AX step=2 role=AXButton name=Pengaturan w=44 h=44 focus=0
AX step=2 role=AXGroup name= w=696 h=480 focus=0
AX step=2 role=AXGroup name= w=696 h=48 focus=0
AX step=2 role=AXStaticText name=Tambah Aplikasi w=664 h=19 focus=0
AX step=2 role=AXGroup name= w=696 h=408 focus=0
AX step=2 role=AXStaticText name=Pemasangan aplikasi belum tersedia di versi ini. w=648 h=19 focus=0
AX step=2 role=AXButton name=Kembali w=216 h=44 focus=1
AX step=2 role=AXGroup name= w=696 h=24 focus=0
AX step=2 role=AXStaticText name=0 aplikasi w=664 h=14 focus=0
RC5 pid=29669 mono_ns=534648973083000 stage=return attempts=0
active=1 key=1 main=1
sample pid=29669 step=3 pt=760x480 scale=2 nodes=15
AX step=3 role=AXGroup name= w=760 h=480 focus=0
AX step=3 role=AXGroup name= w=64 h=480 focus=0
AX step=3 role=AXGroup name= w=44 h=44 focus=0
AX step=3 role=AXButton name=Tambah Aplikasi w=44 h=44 focus=0
AX step=3 role=AXGroup name= w=44 h=44 focus=0
AX step=3 role=AXButton name=Pengaturan w=44 h=44 focus=0
AX step=3 role=AXGroup name= w=696 h=480 focus=0
AX step=3 role=AXGroup name= w=696 h=48 focus=0
AX step=3 role=AXStaticText name=Workspace w=664 h=19 focus=0
AX step=3 role=AXGroup name= w=696 h=408 focus=0
AX step=3 role=AXStaticText name=Belum ada aplikasi w=648 h=28 focus=0
AX step=3 role=AXStaticText name=Aplikasi yang Anda pasang nanti akan muncul di MiniDock. w=648 h=19 focus=0
AX step=3 role=AXButton name=Tambah Aplikasi w=216 h=44 focus=1
AX step=3 role=AXGroup name= w=696 h=24 focus=0
AX step=3 role=AXStaticText name=0 aplikasi w=664 h=14 focus=0
RC5 pid=29669 mono_ns=534649390470000 stage=focus-restored attempts=0
IPC pid=29669 mono_ns=534649390567000 local=sendto family=AF_UNIX
RC5 pid=29669 mono_ns=534649400204000 stage=observer-end attempts=0
end=2027-01-01T23:47:15Z
~~~

### U · + · Esc · PID 29752

~~~text
start=2027-01-01T23:47:16Z
mode=online
5c330f3ffe06733439a5a3572bfbac9d360ba7c8f0c9ff0612f9e62352fdcf4e
pid=29752
RC5 pid=29752 mono_ns=534649525742000 stage=observer-ready attempts=0
active=1 key=1 main=1
sample pid=29752 bundle=io.github.ojiepermana.workspace.test origin=plus return=escape window=34986
RC5 pid=29752 mono_ns=534650050419000 stage=resize attempts=0
active=1 key=1 main=1
sample pid=29752 step=1 pt=760x480 scale=2 nodes=15
AX step=1 role=AXGroup name= w=760 h=480 focus=0
AX step=1 role=AXGroup name= w=64 h=480 focus=0
AX step=1 role=AXGroup name= w=44 h=44 focus=0
AX step=1 role=AXButton name=Tambah Aplikasi w=44 h=44 focus=0
AX step=1 role=AXGroup name= w=44 h=44 focus=0
AX step=1 role=AXButton name=Pengaturan w=44 h=44 focus=0
AX step=1 role=AXGroup name= w=696 h=480 focus=0
AX step=1 role=AXGroup name= w=696 h=48 focus=0
AX step=1 role=AXStaticText name=Workspace w=664 h=19 focus=0
AX step=1 role=AXGroup name= w=696 h=408 focus=0
AX step=1 role=AXStaticText name=Belum ada aplikasi w=648 h=28 focus=0
AX step=1 role=AXStaticText name=Aplikasi yang Anda pasang nanti akan muncul di MiniDock. w=648 h=19 focus=0
AX step=1 role=AXButton name=Tambah Aplikasi w=216 h=44 focus=0
AX step=1 role=AXGroup name= w=696 h=24 focus=0
AX step=1 role=AXStaticText name=0 aplikasi w=664 h=14 focus=0
RC5 pid=29752 mono_ns=534650465829000 stage=activate attempts=0
active=1 key=1 main=1
sample pid=29752 step=2 pt=760x480 scale=2 nodes=14
AX step=2 role=AXGroup name= w=760 h=480 focus=0
AX step=2 role=AXGroup name= w=64 h=480 focus=0
AX step=2 role=AXGroup name= w=44 h=44 focus=0
AX step=2 role=AXButton name=Tambah Aplikasi w=44 h=44 focus=0
AX step=2 role=AXGroup name= w=44 h=44 focus=0
AX step=2 role=AXButton name=Pengaturan w=44 h=44 focus=0
AX step=2 role=AXGroup name= w=696 h=480 focus=0
AX step=2 role=AXGroup name= w=696 h=48 focus=0
AX step=2 role=AXStaticText name=Tambah Aplikasi w=664 h=19 focus=0
AX step=2 role=AXGroup name= w=696 h=408 focus=0
AX step=2 role=AXStaticText name=Pemasangan aplikasi belum tersedia di versi ini. w=648 h=19 focus=0
AX step=2 role=AXButton name=Kembali w=216 h=44 focus=1
AX step=2 role=AXGroup name= w=696 h=24 focus=0
AX step=2 role=AXStaticText name=0 aplikasi w=664 h=14 focus=0
RC5 pid=29752 mono_ns=534650885529000 stage=return attempts=0
active=1 key=1 main=1
sample pid=29752 step=3 pt=760x480 scale=2 nodes=15
AX step=3 role=AXGroup name= w=760 h=480 focus=0
AX step=3 role=AXGroup name= w=64 h=480 focus=0
AX step=3 role=AXGroup name= w=44 h=44 focus=0
AX step=3 role=AXButton name=Tambah Aplikasi w=44 h=44 focus=1
AX step=3 role=AXGroup name= w=44 h=44 focus=0
AX step=3 role=AXButton name=Pengaturan w=44 h=44 focus=0
AX step=3 role=AXGroup name= w=696 h=480 focus=0
AX step=3 role=AXGroup name= w=696 h=48 focus=0
AX step=3 role=AXStaticText name=Workspace w=664 h=19 focus=0
AX step=3 role=AXGroup name= w=696 h=408 focus=0
AX step=3 role=AXStaticText name=Belum ada aplikasi w=648 h=28 focus=0
AX step=3 role=AXStaticText name=Aplikasi yang Anda pasang nanti akan muncul di MiniDock. w=648 h=19 focus=0
AX step=3 role=AXButton name=Tambah Aplikasi w=216 h=44 focus=0
AX step=3 role=AXGroup name= w=696 h=24 focus=0
AX step=3 role=AXStaticText name=0 aplikasi w=664 h=14 focus=0
RC5 pid=29752 mono_ns=534651290723000 stage=focus-restored attempts=0
IPC pid=29752 mono_ns=534651290825000 local=sendto family=AF_UNIX
RC5 pid=29752 mono_ns=534651299635000 stage=observer-end attempts=0
end=2027-01-01T23:47:17Z
~~~

### U · + · Kembali · PID 29800

~~~text
start=2027-01-01T23:47:17Z
mode=offline
5c330f3ffe06733439a5a3572bfbac9d360ba7c8f0c9ff0612f9e62352fdcf4e
pid=29800
RC5 pid=29800 mono_ns=534651439980000 stage=observer-ready attempts=0
active=1 key=1 main=1
sample pid=29800 bundle=io.github.ojiepermana.workspace.test origin=plus return=back window=34995
RC5 pid=29800 mono_ns=534651962412000 stage=resize attempts=0
active=1 key=1 main=1
sample pid=29800 step=1 pt=760x480 scale=2 nodes=15
AX step=1 role=AXGroup name= w=760 h=480 focus=0
AX step=1 role=AXGroup name= w=64 h=480 focus=0
AX step=1 role=AXGroup name= w=44 h=44 focus=0
AX step=1 role=AXButton name=Tambah Aplikasi w=44 h=44 focus=0
AX step=1 role=AXGroup name= w=44 h=44 focus=0
AX step=1 role=AXButton name=Pengaturan w=44 h=44 focus=0
AX step=1 role=AXGroup name= w=696 h=480 focus=0
AX step=1 role=AXGroup name= w=696 h=48 focus=0
AX step=1 role=AXStaticText name=Workspace w=664 h=19 focus=0
AX step=1 role=AXGroup name= w=696 h=408 focus=0
AX step=1 role=AXStaticText name=Belum ada aplikasi w=648 h=28 focus=0
AX step=1 role=AXStaticText name=Aplikasi yang Anda pasang nanti akan muncul di MiniDock. w=648 h=19 focus=0
AX step=1 role=AXButton name=Tambah Aplikasi w=216 h=44 focus=0
AX step=1 role=AXGroup name= w=696 h=24 focus=0
AX step=1 role=AXStaticText name=0 aplikasi w=664 h=14 focus=0
RC5 pid=29800 mono_ns=534652380142000 stage=activate attempts=0
active=1 key=1 main=1
sample pid=29800 step=2 pt=760x480 scale=2 nodes=14
AX step=2 role=AXGroup name= w=760 h=480 focus=0
AX step=2 role=AXGroup name= w=64 h=480 focus=0
AX step=2 role=AXGroup name= w=44 h=44 focus=0
AX step=2 role=AXButton name=Tambah Aplikasi w=44 h=44 focus=0
AX step=2 role=AXGroup name= w=44 h=44 focus=0
AX step=2 role=AXButton name=Pengaturan w=44 h=44 focus=0
AX step=2 role=AXGroup name= w=696 h=480 focus=0
AX step=2 role=AXGroup name= w=696 h=48 focus=0
AX step=2 role=AXStaticText name=Tambah Aplikasi w=664 h=19 focus=0
AX step=2 role=AXGroup name= w=696 h=408 focus=0
AX step=2 role=AXStaticText name=Pemasangan aplikasi belum tersedia di versi ini. w=648 h=19 focus=0
AX step=2 role=AXButton name=Kembali w=216 h=44 focus=1
AX step=2 role=AXGroup name= w=696 h=24 focus=0
AX step=2 role=AXStaticText name=0 aplikasi w=664 h=14 focus=0
RC5 pid=29800 mono_ns=534652790406000 stage=return attempts=0
active=1 key=1 main=1
sample pid=29800 step=3 pt=760x480 scale=2 nodes=15
AX step=3 role=AXGroup name= w=760 h=480 focus=0
AX step=3 role=AXGroup name= w=64 h=480 focus=0
AX step=3 role=AXGroup name= w=44 h=44 focus=0
AX step=3 role=AXButton name=Tambah Aplikasi w=44 h=44 focus=1
AX step=3 role=AXGroup name= w=44 h=44 focus=0
AX step=3 role=AXButton name=Pengaturan w=44 h=44 focus=0
AX step=3 role=AXGroup name= w=696 h=480 focus=0
AX step=3 role=AXGroup name= w=696 h=48 focus=0
AX step=3 role=AXStaticText name=Workspace w=664 h=19 focus=0
AX step=3 role=AXGroup name= w=696 h=408 focus=0
AX step=3 role=AXStaticText name=Belum ada aplikasi w=648 h=28 focus=0
AX step=3 role=AXStaticText name=Aplikasi yang Anda pasang nanti akan muncul di MiniDock. w=648 h=19 focus=0
AX step=3 role=AXButton name=Tambah Aplikasi w=216 h=44 focus=0
AX step=3 role=AXGroup name= w=696 h=24 focus=0
AX step=3 role=AXStaticText name=0 aplikasi w=664 h=14 focus=0
RC5 pid=29800 mono_ns=534653206385000 stage=focus-restored attempts=0
RC5 pid=29800 mono_ns=534653214519000 stage=observer-end attempts=0
end=2027-01-01T23:47:19Z
~~~
