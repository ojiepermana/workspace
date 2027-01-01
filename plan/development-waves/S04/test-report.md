# Pengujian independen S04 · contracts

S04-test01, sesi Codex `/root/s04_test01`, menilai [G02](../../development-waves.md#gelombang-2) menurut [0004](../../../docs/specs/0004-shell-domain-contracts/index.md) dan [scope](../../../docs/scope/foundation.md#s04). Lingkungan Darwin arm64, Blood 0.0.23 (#d1b78d0b, store #ce5d0f30), Command Line Tools. Sesuai test-preferences.json, pengujian memakai Blood tanpa layar.

| Repo | Cabang | Acuan G01b | HEAD yang diuji | Pohon app |
| --- | --- | --- | --- | --- |
| workspace | main | `f144533c867a94e86271329319b04db961540978` | `77056b60793a381f51754639f920fa700530bc58` | `41a29a40499fc905bd31ccb42f2a50fa7f102a60` |

Sebelum uji, `git status --short --branch` menunjukkan main 12 commit di depan origin/main dan hanya perubahan [laporan review](review-report.md) di luar indeks. Rentang G01b..HEAD mencakup 24 berkas, termasuk tiga modul Blood, empat berkas tes serta daftar input baru di app. Diff lengkap dibaca dari Git ke berkas sementara. `git diff --check "$base"..HEAD`, `git diff --cached --quiet` dan `git diff --exit-code HEAD -- app` keluar 0.

## Reproduksi di revisi tersebut

```sh
export DEVELOPER_DIR=/Library/Developer/CommandLineTools
base=$(git log -1 --format=%H -- plan/development-waves/S03/final-report.md)
git diff --stat "$base"..HEAD
git diff --check "$base"..HEAD
d=$(mktemp -d /tmp/workspace-g02.XXXXXX)
git archive HEAD app > "$d/app.tar"
for t in "second copy" minor mutation icon; do
    mkdir "$d/$t"
    tar -xf "$d/app.tar" -C "$d/$t"
done
diff -r app "$d/second copy/app"
sh app/check.sh
(cd "$d/second copy" && sh app/check.sh)
diff -r app "$d/second copy/app"
```

## Matriks domain

| Tahap dan AC | Harapan | Hasil pada R dan U |
| --- | --- | --- |
| T1 · 04, 06, 11 | Bedakan belum tersedia dan nol. Terapkan ID ASCII persis serta wakil valid pertama | [Sumber](../../../app/tests/source_tests.blood) menolak 11 ID tidak sah, menerima lima ID, membedakan nama sama dan mengabaikan URL atau path ikon. Jumlah 0 → 1 → 2 tanpa membuka sesi dalam replay. |
| T1 · 14, 15 | Pertahankan data saat hasil meragukan atau kedaluwarsa | Daftar parsial dan ID rusak mempertahankan sesi serta revisi. Isi kanonik sama memulihkan kesehatan. Timeout lama sesudah revisi 8 diabaikan. |
| T2 · 05, 07, 17, 18 | Satu panel, pemilihan ulang tanpa perubahan, kembali ke tujuan sah | [Navigasi](../../../app/tests/navigation_tests.blood) dan sesi memulihkan asal lewat satu Esc. Kehilangan A menghasilkan Beranda Ready dengan B tanpa aktivasi, lalu Empty ketika B hilang. Fokus ikon yang sah atau tetangga bertahan. |
| T2–T3 · 09, 16, 27 | Pulihkan kegagalan hanya dari tiket terkini | [Sesi](../../../app/tests/sessions_tests.blood) membersihkan hasil batal dan parsial. Retry sah membuka sekali. Beranda lokal lama gagal memindahkan B, menutup panel atau mengambil alih pendaftaran baru. |
| T3 · 11, 12, 13 | Registrasi baru memutus input lama dan pelepasan A tidak mengganggu B | Penghapusan A tersembunyi memberi satu Release. B mempertahankan proyeksi. ID C dinamis mempertahankan sesi dan fokus saat reorder. A yang ditambahkan ulang memperoleh generation dan SessionId baru. |
| T3 · 19, 28 | Hanya binding aktif, terlihat dan berizin yang boleh mengirim | Aksi dan fokus lama ditolak meski kunci kontrol dipakai lagi. Kontrol terbaru memberi satu Dispatch. Status, sisi dan fokus mengikuti kontribusi terbaru. Back lama, toggle lama serta klik lokal tersembunyi diabaikan. |
| T3 · 23, 24 | Jumlah sesi stabil, pelepasan tepat sekali | 1.000 pergantian memberi dua sesi dan mount_seq 1002. Daftar kosong berulang serta Exit berulang tanpa pelepasan ganda. |
| T4 · 04, 14, 15, 16, 19, 24 | Proyeksi dan urutan efek identik pada pengulangan | [Replay](../../../app/tests/replay_tests.blood) membandingkan empat kombinasi kedatangan hasil baca dan buka, masing-masing dua kali, lebih dari 40 pesan per putaran. Pengamat memeriksa fokus, pemilik input, sesi serta efek setiap langkah. Tiga adopsi, tiga pelepasan, dua Cleanup dan empat Dispatch per putaran. |

Regresi [BUG-001](bugs/BUG-001.md) hingga [BUG-005](bugs/BUG-005.md) ikut dijalankan pada kedua lokasi. Pemeriksaan pesan usang di `expect_ignored` dan `Replay.stale` menuntut seluruh state tetap sama dan efek kosong.

## Uji tambahan untuk Minor review 03

Tambahkan blok ini hanya di akhir `$d/minor/app/tests/sessions_tests.blood`. Lalu jalankan `sh "$d/minor/app/build.sh" R --test` dan perintah yang sama untuk U.

```blood
test "G02 Replace under Settings invalidates toolbar focus" {
    let shell = two_apps()
    let old = start_session(mut shell, 0)
    let held = Input.Action { mount: old, key: "apply" }
    assert shell.update(.Focus(.Mounted(held.clone()))).is_empty()
    assert shell.project().focus == .Toolbar { session: old.session, key: "apply" }
    expect_effect(mut shell, .Navigate(.Present { panel: .Settings, trigger: .None }), .Suspend(old.session))
    let panel = shell.project()
    assert panel.destination == .Panel(.Settings) && panel.focus == .ToggleStatus
    assert panel.mount is .None && panel.contribution is .None && !panel.accepts_input
    let slots = Contribution { primary_control: "new" }
    assert shell.update(.Replace { session: old.session, slots: slots.clone() }).is_empty()
    assert shell.project() == panel && shell.host.mount_seq == old.mount_seq
    expect_ignored(mut shell, .Deliver(held.clone()))
    expect_effect(mut shell, .Navigate(.Escape), .Activate(old.session))
    let view = shell.project()
    let .Some(now) = view.mount else {
        assert false
        return
    }
    assert now.session == old.session && now.mount_seq == old.mount_seq + 1
    assert view.contribution == .Some(slots.clone()) && view.accepts_input
    assert view.focus == .Control { session: old.session, key: "new" }
    expect_ignored(mut shell, .Deliver(held.clone()))
    expect_ignored(mut shell, .Focus(.Mounted(held.clone())))
    let field = Input.Control { mount: now, key: "new" }
    expect_effect(mut shell, .Deliver(field.clone()), .Dispatch(field.clone()))
}
```

R dan U masing-masing keluar 0, `ok: check`, 37 dari 37 lulus tanpa skip. Saat Replace, proyeksi Pengaturan, ToggleStatus dan nomor pemasangan bertahan tanpa efek. Esc memberi satu Activate untuk sesi sama dengan pemasangan berikutnya. Fokus beralih ke kontrol baru. Aksi dan fokus lama diabaikan. Kasus ini tersimpan di laporan, sehingga pengulangan otomatis 36 tes dari checkout belum memuatnya.

## Kontrol mutasi RC2

Gunakan dua salinan awal yang terpisah dari salinan Minor dan dari kedua lokasi audit. Jalankan tiap target meski pengujian sebelumnya keluar 1.

```sh
sed 's/shell.host.mount != .Some(origin) || origin.session != session.id/origin.session != session.id/' app/core/sessions.blood > "$d/mutation/app/core/sessions.blood"
sed 's/!shell.host.visible || !shell.registered(binding)/!shell.host.visible || shell.index_of(binding.id) is .None/' app/core/navigation.blood > "$d/icon/app/core/navigation.blood"
for t in mutation icon; do
    for p in R U; do
        sh "$d/$t/app/build.sh" "$p" --test
        echo "$t $p $?"
    done
done
```

| Mutasi | Harapan | Hasil independen per target R dan U |
| --- | --- | --- |
| Terima pemasangan lama dalam sesi yang sama | Regresi fokus dan aksi terdeteksi | Check lulus, tes keluar 1. Sebanyak 31/36 lulus. Lima kegagalan pada replay, pemulihan panel, Back saat panel dibuka ulang, aksi dengan kunci lama dan fokus terlambat. |
| Periksa ID tanpa generation saat Select | Klik registrasi lama terdeteksi | Check lulus, tes keluar 1. Sebanyak 34/36 lulus. Replay dan AC-13 RC2 gagal. |

## Audit ulang G01b

| Target | SHA-256 executable arm64 | Tes | Baris peta | Paket | Sisi | Pustaka |
| --- | --- | --- | --- | --- | --- | --- |
| R | `ac80d6c2324d4aab83da1c890cfc1610299d503e3cd0ce6cba1031da06f78b48` | 36/36 | 125 | 8 | 10 | 14 |
| U | `ce969f4f30b33310df9f194a44190492b2178264f570ce4b6d4efb4cf16e1aa7` | 36/36 | 125 | 8 | 10 | 14 |

Kedua pemanggilan [check.sh](../../../app/check.sh) keluar 0. Tabel berlaku di kedua lokasi. `diff -r` sebelum dan sesudah keluar 0. Log audit identik setelah mengabaikan jalur sementara penandatanganan dan PID. Staging per target memuat satu main, enam modul inti, manifest dan lock, ditambah lima berkas tes hanya saat pengujian. Pemeriksa mencocokkan jumlah, isi byte demi byte dan peta kedua target. Blood menjalankan lima tes profil, enam sumber, enam navigasi, 17 sesi dan dua replay tanpa cache vonis.

Setiap lokasi menolak 11 kontrol dengan exit 1 sesuai alasan. Dua mutasi graf, satu berkas tambahan, satu jalur checkout, lima penanda uji pada R dan dua pelanggaran profil U. Simulasi pengamat menghasilkan intact 0, missing 2, failed 7 dan hung 124. Batas lima detik berlaku pada PID yang sengaja macet.

## Keputusan dan batas

**PASS G02 pada domain S04.** Tidak ditemukan cacat penghalang pada revisi ini. Bukti tambahan menutup pertanyaan perilaku dari review 03. Sebaiknya jadikan uji sementara itu regresi tetap saat mengikat kontrol ke host.

Identitas C dalam replay dibentuk dari nomor sesi dan jumlah langkah (`uji-2-6` menurut urutan tes). Hash di atas merujuk pada executable hasil build. Replay berjalan di mesin tes Blood. Bukti AC-11 pada binary U dengan penyedia nyata masih perlu diambil saat integrasi. Pengukuran nilai bisnis, timer dan langganan penyedia, respons input fisik, tampilan ikon dan tata letak, preferensi rusak, tren memori serta G00b S16 tetap berada di tahap produk.
