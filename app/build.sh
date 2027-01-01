#!/bin/sh
set -eu
cd "$(dirname "$0")"
export DEVELOPER_DIR="${DEVELOPER_DIR:-/Library/Developer/CommandLineTools}"

case "${1:-}" in
    R) target=release; name=Workspace ;;
    U) target=test; name=WorkspaceTest ;;
    *) echo "Gunakan sh app/build.sh R atau sh app/build.sh U" >&2; exit 1 ;;
esac

case "${2:-}" in
    ""|--test) ;;
    *) echo "Opsi yang tersedia hanya --test" >&2; exit 1 ;;
esac
test "$#" -le 2
test "$(blood --version)" = "blood 0.0.23 (#d1b78d0b, store vintage #ce5d0f30)"
test "$(shasum -a 256 package.lock | cut -d ' ' -f 1)" = "6d64c775894d3166baa8347ece9fbce0757e01801367459d4b907cd643880a75"
work=$(mktemp -d "${WORKSPACE_BUILD_ROOT:-/private/tmp}/workspace.XXXXXXXX")
echo "$work"
src="$work/source"
contents="$work/$name.app/Contents"
mkdir -p "$src"
cp package.blood package.lock core/*.blood "$target/main.blood" "$src/"
if [ "${2:-}" = "--test" ]; then
    cp tests/*.blood "$src/"
fi
cd "$src"
blood check
cmp package.lock "$OLDPWD/package.lock"
if [ "${2:-}" = "--test" ]; then
    BLOOD_NO_VERDICT_CACHE=1 blood test --frozen
    exit
fi
id=$(sed -n 's/^priv const BUNDLE_ID: str = "\([^"]*\)"$/\1/p' main.blood)
test -n "$id"
mkdir -p "$contents/MacOS" "$contents/Resources"
blood build --frozen --release -o "$contents/MacOS/$name"
cat > "$contents/Info.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<plist version="1.0"><dict>
<key>CFBundleExecutable</key><string>$name</string>
<key>CFBundleIdentifier</key><string>$id</string>
<key>CFBundleName</key><string>$name</string>
<key>CFBundlePackageType</key><string>APPL</string>
<key>CFBundleVersion</key><string>1</string>
<key>CFBundleShortVersionString</key><string>0.1.0</string>
<key>NSHighResolutionCapable</key><true/>
</dict></plist>
PLIST
plutil -lint "$contents/Info.plist"
lipo -verify_arch arm64 "$contents/MacOS/$name"
codesign -s - --force "$work/$name.app"
codesign --verify --strict "$work/$name.app"
test "$(plutil -extract CFBundleIdentifier raw "$contents/Info.plist")" = "$id"
