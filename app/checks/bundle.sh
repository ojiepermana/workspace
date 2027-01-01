#!/bin/sh
# Dipanggil dari app. Bukti alat harus ada sebelum isi diperiksa.
set -eu
export LC_ALL=C
test "$#" -eq 2
case "$1" in
    R) name=Workspace; id=io.github.ojiepermana.workspace ;;
    U) name=WorkspaceTest; id=io.github.ojiepermana.workspace.test ;;
    *) exit 2 ;;
esac
bundle="$2/$name.app"
exe="$bundle/Contents/MacOS/$name"
plist="$bundle/Contents/Info.plist"
out=$(mktemp -d /private/tmp/bundle-check.XXXXXXXX)
trap 'rm -rf "$out"' EXIT
reject() { echo "$1" >&2; exit 1; }

# Tidak ada aset tambahan, tautan, atau entri khusus dalam bundle fondasi.
(cd "$bundle" && find . -print) > "$out/all"
sort "$out/all" > "$out/actual"
cat > "$out/expected" <<LIST
.
./Contents
./Contents/Info.plist
./Contents/MacOS
./Contents/MacOS/$name
./Contents/Resources
./Contents/_CodeSignature
./Contents/_CodeSignature/CodeResources
LIST
cmp -s "$out/expected" "$out/actual" || reject "AC-10 isi bundle"
test ! -L "$bundle"
find "$bundle" ! -type f ! -type d -print > "$out/special"
test ! -s "$out/special" || reject "AC-10 entri khusus"
test -d "$bundle/Contents/Resources"
test -x "$exe"
test "$(plutil -extract CFBundleIdentifier raw "$plist")" = "$id"
test "$(plutil -extract CFBundleExecutable raw "$plist")" = "$name"
test "$(plutil -extract CFBundlePackageType raw "$plist")" = APPL
test "$(lipo -archs "$exe")" = arm64

otool -L "$exe" > "$out/links"
sed -E '1d; s/^[[:blank:]]+//; s/ \(compatibility version .*$//' "$out/links" > "$out/libs"
sort "$out/libs" > "$out/sorted"
test -s "$out/sorted"
diff -u checks/host-libraries.txt "$out/sorted" || reject "AC-10 pustaka host"
nm -u "$exe" > "$out/symbols"
grep -qx '_objc_msgSend' "$out/symbols"

# Pemeriksaan negatif membedakan tidak cocok (1) dari kegagalan grep (>1).
exclude() {
    status=0
    grep -Eiq -- "$1" "$2" || status=$?
    test "$status" -eq 1 || reject "$3"
}
exclude '^_(dlopen|dlopen_preflight|NSLinkModule)$' "$out/symbols" 'AC-10 loader'
exclude '^_(connect|socket|execve|fork|posix_spawnp?|system)$' "$out/symbols" 'AC-25 jaringan atau proses'
strings -a "$exe" > "$out/strings"
grep -Fxq "$id" "$out/strings"
grep -Fxq 'Library/Application Support/' "$out/strings"
# Hanya satu literal Empty wajib S07 di executable. Penanda pasang pada
# salinan kedua, konteks lain, plist, sumber daya dan simbol tetap ditolak.
if [ "$1" = R ]; then
    awk -v detail='Aplikasi yang Anda pasang nanti akan muncul di MiniDock.' '
        $0 == detail && !seen++ { next }
        { print }
    ' "$out/strings" > "$out/filtered"
    mv "$out/filtered" "$out/strings"
fi
cat "$plist" "$bundle/Contents/_CodeSignature/CodeResources" "$out/symbols" >> "$out/strings"
root=$(cd .. && pwd -P)
status=0
grep -Fq -- "$root/" "$out/strings" || status=$?
test "$status" -eq 1 || reject "AC-10 path checkout"
exclude '/(Users|private/tmp|tmp|Volumes)/' "$out/strings" 'AC-10 path lokal'
exclude 'bloodminiapps|mini.?app.?loader|lib(tables|notes)|(^|[^a-z])(tables|notes)([^a-z]|$)|plugin.?loader' "$out/strings" 'AC-10 PoC'
if [ "$1" = R ]; then
    exclude 'Workspace Uji|profile_tests|ViewProvider' "$out/strings" 'AC-10 data atau penyedia uji'
    exclude 'workspace\.test|WorkspaceTest|test.?provider|provider.?test|mock.?provider|fixture|sample.?data|test.?data|simulat(ion|or)|simulasi|pasang' "$out/strings" 'AC-10 data atau penyedia uji'
fi
codesign --verify --strict "$bundle"
(cd "$bundle/Contents/MacOS" && shasum -a 256 "$name")
