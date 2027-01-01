#!/bin/sh
# Lakukan mutasi hanya pada salinan yang dibuat sesudah pemeriksaan R dan U.
set -eu
test "$#" -eq 2
tmp=$(mktemp -d /private/tmp/workspace-controls.XXXXXXXX)
trap 'rm -rf "$tmp"' EXIT
export WORKSPACE_BUILD_ROOT="$tmp"

expect_rejection() {
    reason="$1"
    shift
    code=0
    "$@" > "$tmp/result" 2>&1 || code=$?
    if [ "$code" -ne 1 ] || ! grep -Fq "$reason" "$tmp/result"; then
        echo "Kontrol tidak terbukti: $reason exit=$code" >&2
        cat "$tmp/result" >&2
        exit 1
    fi
    echo "Ditolak: $reason exit=$code"
}

# Tambah sisi ui -> penyedia uji lalu hilangkan semua sisi dari akar.
ui=$(awk '$2 == "\"ui\"" { found=1 } found && $1 == "hash:" { print substr($2,9,64); exit }' package.lock)
test "${#ui}" -eq 64
{ echo ".blood/pkgs/$ui -> tests/provider (1)"; cat "$2"; } > "$tmp/extra"
expect_rejection 'AC-10 graf: paket di luar daftar izin' awk -f checks/graph.awk package.lock "$tmp/extra"
sed '/^\. -> /d' "$2" > "$tmp/disconnected"
expect_rejection 'AC-10 graf: sisi wajib hilang' awk -f checks/graph.awk package.lock "$tmp/disconnected"

cp -R "$1/Workspace.app" "$tmp/"
contents="$tmp/Workspace.app/Contents"
touch "$contents/Resources/sample.json"
expect_rejection 'AC-10 isi bundle' sh checks/bundle.sh R "$tmp"
rm "$contents/Resources/sample.json"
plutil -insert Control -string "$(cd .. && pwd -P)/app" "$contents/Info.plist"
codesign -s - --force "$tmp/Workspace.app"
expect_rejection 'AC-10 path checkout' sh checks/bundle.sh R "$tmp"
for marker in 'TestProvider' 'Workspace Uji' 'profile_tests.blood' 'profile_tests' 'ViewProvider' \
    'pasang' 'Aplikasi yang Anda pasang nanti akan muncul di MiniDock.'; do
    plutil -replace Control -string "$marker" "$contents/Info.plist"
    codesign -s - --force "$tmp/Workspace.app"
    echo "Kontrol R: $marker"
    expect_rejection 'AC-10 data atau penyedia uji' sh checks/bundle.sh R "$tmp"
done

# Dua identitas berbeda, tetapi U memakai profil R. Jalankan uji Blood asli.
cp -R core test tests build.sh package.blood package.lock "$tmp/"
sed 's|Application Support/\$id|Application Support/io.github.ojiepermana.workspace|' core/profile.blood > "$tmp/core/profile.blood"
expect_rejection 'AC-25 each build owns only its profile' sh "$tmp/build.sh" U --test
grep -Fq '"/user/Library/Application Support/io.github.ojiepermana.workspace" != "/user/Library/Application Support/io.github.ojiepermana.workspace.test"' "$tmp/result"

# Rumus jalur tetap benar, tetapi startup U menyiapkan profil R juga.
cp core/profile.blood "$tmp/core/"
awk '
    /let home = std.sys.home_dir/ {
        print
        print "    if profile_for(home, \"io.github.ojiepermana.workspace\") is .Some(other) {"
        print "        if !prepare(other) { return .None }"
        print "    }"
        next
    }
    { print }
' core/bootstrap.blood > "$tmp/core/bootstrap.blood"
expect_rejection 'AC-25 startup prepares only the target profile' sh "$tmp/build.sh" U --test
grep -Fq '2 != 1' "$tmp/result"
