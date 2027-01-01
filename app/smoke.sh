#!/bin/sh
# Jalankan hanya bundle milik build ini, satu PID pada satu waktu.
set -eu
test "$#" -eq 2
checkout=$(cd "$(dirname "$0")/.." && pwd -P)
release="$1/Workspace.app/Contents"
trial="$2/WorkspaceTest.app/Contents"
rid=io.github.ojiepermana.workspace
uid_test=io.github.ojiepermana.workspace.test
home=$(mktemp -d /private/tmp/workspace-home.XXXXXXXX)
support="$home/Library/Application Support"
mkdir -p "$support"
cd "$home"
trap 'if [ -n "${pid:-}" ]; then kill -KILL "$pid" 2>/dev/null || true; fi' EXIT

launch() {
    contents=$1
    id=$2
    sibling=$3
    binary=$(plutil -extract CFBundleExecutable raw "$contents/Info.plist")
    test "$(plutil -extract CFBundleIdentifier raw "$contents/Info.plist")" = "$id"
    profile="$support/$id"
    other="$support/$sibling"
    policy="(version 1)(allow default)(deny network*)
        (deny file-read* (subpath \"$checkout\"))
        (deny file-read* file-write* (subpath \"$other\"))
        (deny file-write* (subpath \"$HOME/Library/Application Support\"))"
    HOME="$home" sandbox-exec -p "$policy" "$contents/MacOS/$binary" &
    pid=$!
    osascript -l JavaScript - "$pid" "$id" <<'JS'
ObjC.import("AppKit")
ObjC.import("CoreGraphics")
ObjC.bindFunction("CGWindowListCopyWindowInfo", ["id", ["unsigned int", "unsigned int"]])
function run(args) {
    const pid = Number(args[0])
    for (let n = 0; n < 50; n++) {
        delay(0.2)
        const windows = ObjC.deepUnwrap($.CGWindowListCopyWindowInfo(0, 0))
            .filter(w => w.kCGWindowOwnerPID === pid && w.kCGWindowLayer === 0 && w.kCGWindowIsOnscreen)
        if (windows.length === 0) continue
        const app = $.NSRunningApplication.runningApplicationWithProcessIdentifier(pid)
        if (!app.bundleIdentifier.js) continue
        if (ObjC.unwrap(app.bundleIdentifier) !== args[1] || windows.length !== 1) {
            throw Error("Identitas atau jumlah jendela salah")
        }
        const bounds = windows[0].kCGWindowBounds
        console.log(args[1], pid, bounds.Width, bounds.Height)
        if (!app.terminate) throw Error("Permintaan keluar gagal")
        return
    }
    throw Error("Jendela belum terbuka")
}
JS
    ticks=0
    while kill -0 "$pid" 2>/dev/null; do
        if [ "$ticks" -ge 50 ]; then
            echo "$id PID $pid belum keluar setelah 5 detik" >&2
            exit 124
        fi
        sleep 0.1
        ticks=$((ticks + 1))
    done
    status=0
    wait "$pid" || status=$?
    pid=
    test "$status" -eq 0 || exit "$status"
    test -d "$profile/Recovery"
    test -d "$profile/Logs"
}

seed() {
    for file in preferences.json Recovery/probe Logs/probe; do
        test ! -e "$support/$1/$file"
        echo "$1" > "$support/$1/$file"
    done
}

check_profile() {
    for file in preferences.json Recovery/probe Logs/probe; do
        printf '%s\n' "$1" | cmp - "$support/$1/$file"
    done
}

launch "$release" "$rid" "$uid_test"
test ! -e "$support/$uid_test"
seed "$rid"
launch "$trial" "$uid_test" "$rid"
check_profile "$rid"
seed "$uid_test"
launch "$release" "$rid" "$uid_test"
check_profile "$rid"
check_profile "$uid_test"
launch "$trial" "$uid_test" "$rid"
check_profile "$rid"
check_profile "$uid_test"
echo "Isolasi R dan U lulus"
