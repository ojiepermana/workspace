#!/bin/sh
# G01b. Tidak membuka jendela, profil host, atau proses Mini App.
set -eu
test "$#" -eq 0
cd "$(dirname "$0")"
export DEVELOPER_DIR="${DEVELOPER_DIR:-/Library/Developer/CommandLineTools}"
export LC_ALL=C
test "$(uname -sm)" = "Darwin arm64"
tmp=$(mktemp -d /private/tmp/workspace-check.XXXXXXXX)
trap 'rm -rf "$tmp"' EXIT
export WORKSPACE_BUILD_ROOT="$tmp"

# Hindari input tersembunyi, sumber di luar daftar dan tautan lintas target.
find . \( -name '*.blood' -o -name 'package.lock' \) -print > "$tmp/files"
sort "$tmp/files" > "$tmp/inputs"
diff -u checks/inputs.txt "$tmp/inputs"
while read -r file; do
    test -f "$file" && test ! -L "$file" || exit 1
done < "$tmp/inputs"
for dir in core release test tests checks; do
    test -d "$dir"
    test ! -L "$dir"
done
echo '77d27a870feceea06861b52c30020166b4f12204cee633deab11d3338db663a6  package.blood' | shasum -a 256 -c -
# Jalur yang diuji di MemFs harus tetap terhubung ke peluncur kedua target.
grep -Eq '^[[:blank:]]*if startup_profile\(id\) is \.Some\(profile\) \{' core/bootstrap.blood

build() {
    # build.sh memeriksa SHA lock sebelum check dan membandingkan sesudahnya.
    log="$tmp/$1$2.log"
    status=0
    sh build.sh "$1" "$2" > "$log" 2>&1 || status=$?
    if [ "$status" -ne 0 ]; then cat "$log" >&2; exit "$status"; fi
    work=$(head -n 1 "$log")
    grep -Fxq 'ok: check' "$log"
    src="$work/source"
    mode=$2
    set -- "$entry/main.blood" package.blood package.lock core/*.blood
    if [ "$mode" = --test ]; then set -- "$@" tests/*.blood; fi
    for file do
        copy="$src/${file##*/}"
        test -f "$copy"
        test ! -L "$copy"
        cmp "$file" "$copy"
    done
    # Periksa jumlah juga supaya salinan tambahan tidak lolos.
    find "$src" -mindepth 1 -print > "$tmp/staged"
    test "$(wc -l < "$tmp/staged")" -eq "$#"
}

for target in R U; do
    case "$target" in
        R) entry=release; id=io.github.ojiepermana.workspace ;;
        U) entry=test; id=io.github.ojiepermana.workspace.test ;;
    esac
    grep -Fxq "priv const BUNDLE_ID: str = \"$id\"" "$entry/main.blood"
    grep -Eq '^[[:blank:]]*launch\(BUNDLE_ID,' "$entry/main.blood"
    build "$target" --test
    count=$(awk '/^test "/ { n++ } END { print n+0 }' tests/*.blood)
    test "$count" -ge 5
    grep -Fxq "ok listed=0 picked=$count executed=$count passed=$count failed=0 skipped=0 refused=0" "$log"
    build "$target" ""
    (cd "$src" && blood map --deps --frozen --limit 10000) > "$tmp/$target.map"
    awk -f checks/graph.awk "$src/package.lock" "$tmp/$target.map"
    sh checks/bundle.sh "$target" "$work"
    lines=$(awk 'END {print NR}' "$tmp/$target.map")
    echo "$target $id arm64 tests=$count/$count map=$lines packages=8 edges=10 libraries=14"
    if [ "$target" = R ]; then release="$work"; fi
done
cmp "$tmp/R.map" "$tmp/U.map"
for file in core/*.blood; do
    cmp "$release/source/${file##*/}" "$src/${file##*/}"
done
sh tests/check_controls.sh "$release" "$tmp/R.map"
sh tests/smoke_controls.sh
echo 'G01b pemeriksaan lokal lulus'
