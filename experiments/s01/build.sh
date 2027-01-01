#!/bin/sh
set -eu
cd "$(dirname "$0")"
blood check
dir=$(mktemp -d /private/tmp/s01.XXXXXXXX)
app="$dir/S01.app"
mkdir -p "$app/Contents/MacOS"
blood build --frozen -o "$app/Contents/MacOS/S01"
cat > "$app/Contents/Info.plist" <<'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<plist version="1.0"><dict>
<key>CFBundleExecutable</key><string>S01</string>
<key>CFBundleIdentifier</key><string>local.feasibility.s01</string>
<key>CFBundleName</key><string>S01</string>
<key>CFBundlePackageType</key><string>APPL</string>
<key>NSHighResolutionCapable</key><true/>
</dict></plist>
PLIST
codesign -s - --force "$app"
echo "$dir"
