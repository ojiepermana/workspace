#!/bin/sh
# Jalankan penulis produk dalam proses baru dengan HOME terisolasi per skenario.
set -eu
cd "$(dirname "$0")/.."
export DEVELOPER_DIR="${DEVELOPER_DIR:-/Library/Developer/CommandLineTools}"
work=$(mktemp -d /private/tmp/preferences.XXXXXXXX)
trap 'rm -rf "$work"' EXIT
mkdir "$work/src"
cp core/*.blood package.blood package.lock "$work/src/"
cat > "$work/src/main.blood" <<'BLOOD'
namespace workspace

// RC3. Dua deskriptor independen memakai inode direktori yang sama.
priv fn contention(profile: Profile, mut p: Preferences) -> u8 needs { std.sys.Fs } fails { std.sys.IoError } {
    let owner = std.sys.Fs.open(profile.root, .Read)?
    defer std.sys.Fs.close(move owner)?
    std.sys.Fs.lock(owner, .ExclusiveNonBlocking)?
    if load_preferences(profile, false).mode != .Protected { return 20 }
    if load_preferences(profile, true).mode != .Temporary { return 21 }
    std.sys.Fs.lock(owner, .SharedNonBlocking)?
    p.change(Document { showStatusBar: false, ..p.active })
    if save_preferences(mut p, profile) || !p.dirty { return 22 }
    std.sys.Fs.lock(owner, .Unlock)?
    if !save_preferences(mut p, profile) { return 23 }
    0
}

priv fn scenario(profile: Profile, action: str) -> u8 needs { std.sys.Fs, std.sys.Env } {
    let p = load_preferences(profile, temporary_defaults())
    if action == "contention" {
        return try { contention(profile, mut p)? } catch { _ => 24 }
    }
    if action == "conflict" {
        let b = Document { showStatusBar: false, ..defaults() }
        p.change(b)
        if save_preferences(mut p, profile, .FinalSync) || p.step != .FinalSync { return 25 }
        let other = load_preferences(profile, false)
        other.change(defaults())
        if !save_preferences(mut other, profile) { return 26 }
        other.change(b)
        if save_preferences(mut other, profile, .SyncDir) || other.step != .SyncDir { return 27 }
        if save_preferences(mut p, profile) || !p.dirty || p.notice() != SAVE_ERROR { return 28 }
        if p.active != b { return 29 }
        return 0
    }
    if action == "check-on" { return if p.active.showStatusBar && !p.dirty && p.mode == .Normal { 0 } else { 1 } }
    if action == "check-off" { return if !p.active.showStatusBar && !p.dirty && p.mode == .Normal { 0 } else { 2 } }
    if action == "recover" {
        return if p.active.showStatusBar && p.pending && p.dirty && p.notice() != "" { 0 } else { 3 }
    }
    if action == "archive" && !p.corrupt { return 4 }
    if action == "protected" && p.mode != .Protected { return 5 }
    if action == "foreign" && p.mode != .UnknownVersion { return 6 }
    if action == "temporary" && p.mode != .Temporary { return 7 }
    p.change(Document { showStatusBar: false, ..p.active })
    if action == "unsafe" {
        if save_preferences(mut p, profile) || p.mode != .Protected || p.step != .Archive { return 15 }
        if p.notice() == "" || p.dirty || !save_preferences(mut p, profile) { return 16 }
        return 0
    }
    let fault: SaveStep = match action {
        "backup" => .Backup
        "replace" => .Replace
        "sync" => .SyncDir
        "double" => .SyncDir
        "remove" => .Remove
        "final" => .FinalSync
        "newer" => .FinalSync
        _ => .Idle
    }
    let ok = save_preferences(mut p, profile, fault)
    if fault == .Idle {
        if !ok || p.dirty || p.active.showStatusBar { return 8 }
        if p.mode == .Normal && (p.notice() != "" || p.active != p.confirmed) { return 9 }
        return 0
    }
    if ok || !p.dirty || p.step != fault || p.notice() != SAVE_ERROR || p.active.showStatusBar { return 10 }
    if action == "double" {
        if save_preferences(mut p, profile, .SyncDir) || p.step != .SyncDir { return 11 }
    }
    if action == "newer" {
        p.change(defaults())
        if save_preferences(mut p, profile, .FinalSync) || p.step != .FinalSync { return 12 }
        if !save_preferences(mut p, profile) || p.dirty || !p.confirmed.showStatusBar { return 13 }
    }
    0
}

pub fn main() -> u8 {
    provide { std.sys.Host } {
        let id = std.sys.Env.var("CASE_ID") ?? ""
        if startup_profile(id) is .Some(profile) {
            return scenario(profile, std.sys.Env.var("CASE_ACTION") ?? "")
        }
        14
    }
}
BLOOD
(cd "$work/src" && blood check && cmp package.lock "$OLDPWD/package.lock" && blood build --frozen --release -o "$work/probe")
r=$(sed -n 's/^priv const BUNDLE_ID: str = "\([^"]*\)"$/\1/p' release/main.blood)
u=$(sed -n 's/^priv const BUNDLE_ID: str = "\([^"]*\)"$/\1/p' test/main.blood)
test -n "$r" && test -n "$u" && test "$r" != "$u"
run_case() {
    action=$1
    shift
    HOME="$home" CASE_ID="$id" CASE_ACTION="$action" "$work/probe" "$@"
}
new_case() {
    home=$(mktemp -d "$work/home.XXXXXXXX")
    id=$u
    root="$home/Library/Application Support/$id"
    mkdir -p "$root"
    target="$root/preferences.json"
    marker="$root/preferences.pending"
}
digest() { shasum -a 256 "$1" | cut -d' ' -f1; }
printf ' { "showStatusBar":true, "schemaVersion":1 }\n' > "$work/A"
new_case
run_case contention
run_case check-off
new_case
run_case conflict
run_case recover
before=$(digest "$marker")
run_case recover
test "$before" = "$(digest "$marker")"
echo "RC3 interleaving backup=$before"
for fault in backup replace double sync remove final newer; do
    new_case
    cp "$work/A" "$target"
    run_case "$fault"
    case "$fault" in
        backup) cmp "$work/A" "$target"; test ! -e "$marker" ;;
        replace) cmp "$work/A" "$target"; cmp "$work/A" "$marker" ;;
        double|sync|remove)
            cmp "$work/A" "$marker"
            test "$(stat -f %Lp "$marker")" = 600
            before=$(digest "$marker")
            run_case recover
            if [ "$fault" = sync ]; then
                run_case sync
                run_case recover
                test "$before" = "$(digest "$marker")"
            fi
            echo "$fault backup=$before"
            run_case save
            test ! -e "$marker"
            run_case check-off ;;
        final)
            test ! -e "$marker"
            run_case check-off
            cp "$work/A" "$marker"
            run_case recover ;;
        newer) run_case check-on; test ! -e "$marker" ;;
    esac
done
new_case
run_case sync
run_case recover
run_case sync
run_case recover
run_case save
run_case check-off
test "$(stat -f %Lp "$target")" = 600
new_case
printf '\377\000bad' > "$work/bad"
cp "$work/bad" "$target"
for attempt in 1 2 3; do
    run_case check-on
    cmp "$work/bad" "$target"
    test -z "$(ls -A "$root/Recovery")"
    test ! -e "$marker"
done
HOME="$home" CASE_ID="$id" CASE_ACTION=unsafe sandbox-exec \
    -p "(version 1)(allow default)(deny file-write* (subpath \"$root/Recovery\"))" "$work/probe"
cmp "$work/bad" "$target"
test -z "$(ls -A "$root/Recovery")"
test ! -e "$marker"
run_case replace
cmp "$work/bad" "$target"
cmp "$work/bad" "$root"/Recovery/*.bin
saved=$(digest "$marker")
archive=$(echo "$root"/Recovery/*.bin)
test "$(stat -f %Lp "$archive")" = 600
printf 'mismatch' > "$archive"
run_case unsafe
cmp "$work/bad" "$target"
test "$saved" = "$(digest "$marker")"
printf 'mismatch' | cmp - "$archive"
cp "$work/bad" "$archive"
run_case archive
cmp "$work/bad" "$root"/Recovery/*.bin
test "$(ls -A "$root/Recovery" | wc -l)" -eq 1
test ! -e "$marker"
echo "archive idle=0 retry=1 mismatch=protected"
run_case check-off
new_case
cp "$work/bad" "$target"
run_case archive
cmp "$work/bad" "$root"/Recovery/*.bin
run_case check-off
for version in -1 18446744073709551616 999; do
    printf '{"schemaVersion":%s}' "$version" > "$target"
    initial=$(digest "$target")
    run_case foreign
    test "$initial" = "$(digest "$target")"
done
cp "$work/bad" "$marker"
old=$(digest "$target")
pending=$(digest "$marker")
run_case foreign
run_case temporary --temporary-defaults
test "$old" = "$(digest "$target")"
test "$pending" = "$(digest "$marker")"
echo "foreign=$old pending=$pending"
cp "$work/A" "$target"
run_case protected
cmp "$work/A" "$target"
new_case
id=$r
run_case save
id=$u
run_case check-on
id=$r
run_case check-off
echo "G06a RC3, arsip, versi, mode sementara dan profil lulus"
