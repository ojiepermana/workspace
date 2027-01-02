#!/bin/sh
# Fixture proses mandiri. Tidak memasukkan titik masuk ini ke R atau U.
set -eu
cd "$(dirname "$0")/.."
export DEVELOPER_DIR="${DEVELOPER_DIR:-/Library/Developer/CommandLineTools}"
work=$(mktemp -d /private/tmp/restoration.XXXXXXXX)
trap 'rm -rf "$work"' EXIT
mkdir "$work/src"
cp core/*.blood package.blood package.lock "$work/src/"
cat > "$work/src/main.blood" <<'BLOOD'
namespace workspace

priv fn scenario(move profile: Profile, action: str) -> u8 needs { std.sys.Fs, std.sys.Env } {
    let state = WorkspaceWindow { title: "Workspace", profile: move profile }
    state.prefs = load_preferences(state.profile, temporary_defaults())
    state.life.shell.status_visible = state.prefs.active.showStatusBar
    read_local(mut state.life.shell)
    if !state.life.attach(77) || state.life.shell.project().destination != .Home(.Empty) { return 1 }
    let _ = state.life.observe(WindowStatus { visible: true, focused: true, screen_valid: true })
    let first = SavedFrame { x: 20.0, y: 40.0, width: 850.0, height: 520.0 }
    let moved = SavedFrame { x: -1200.0, ..first }
    let sized = SavedFrame { width: 960.0, height: 640.0, ..moved }
    let left = WorkArea { area: SavedFrame { x: -1440.0, y: 0.0, width: 1440.0, height: 900.0 }, primary: false, scale: 1.0 }
    let main = WorkArea { area: SavedFrame { x: 0.0, y: 20.0, width: 1280.0, height: 800.0 }, primary: true, scale: 2.0 }
    let start = state.restore.desired(state.prefs.active, first)
    state.restore.sample(.Normal, start, 0)
    if action == "burst" {
        let writes = 0u64
        for i in 1u64..101u64 {
            state.restore.sample(.Normal, SavedFrame { x: i.to_f32(), ..first }, i * 1_000_000)
            if save_if_due(mut state, i * 1_000_000) { writes += 1 }
        }
        if writes != 0 || save_if_due(mut state, 399_999_999) { return 21 }
        if save_if_due(mut state, 400_000_000) { writes += 1 }
        if writes != 1 || state.prefs.dirty || save_if_due(mut state, 900_000_000) { return 22 }
        if state.prefs.confirmed.normalFrame != .Some(SavedFrame { x: 100.0, ..first }) { return 23 }
    } else if action == "move" {
        if start != first || !state.life.shell.status_visible { return 2 }
        for i in 1u64..101u64 {
            let f = SavedFrame { x: first.x - i.to_f32() * 12.2, ..first }
            state.restore.sample(.Normal, f, i * 1_000_000)
            if save_if_due(mut state, i * 1_000_000) { return 3 }
        }
        state.restore.sample(.Normal, moved, 100_000_000)
        if state.restore.ready(399_999_999) || !state.restore.ready(400_000_000) { return 4 }
        state.life.shell.status_visible = false
        if !save_if_due(mut state, 400_000_000) || save_if_due(mut state, 800_000_000) { return 5 }
        if state.prefs.confirmed.normalFrame != .Some(moved) { return 6 }
    } else if action == "resize" {
        if start != moved || state.life.shell.status_visible || restored_frame(start, [main, left]) != .Some(moved) { return 7 }
        state.restore.sample(.Normal, sized, 10)
    } else if action == "fullscreen" || action == "interrupted" {
        if start != sized || state.life.shell.status_visible { return 8 }
        let area = ui.Rect.new(-1440.0, 0.0, 1440.0, 900.0)
        let full = ui.Rect.new(-1440.0, 0.0, 1440.0, 940.0)
        let growing = SavedFrame { x: -1390.0, y: 10.0, width: 1350.0, height: 880.0 }
        let whole = SavedFrame { height: 940.0, ..left.area }
        for f in [sized, sized, growing, whole] {
            let info = ui.WindowInfo { w: f.width, h: f.height, scale: 1.0, focused: true }
            record_host_frame(mut state, info, f, area, full, 20)
            if action == "interrupted" && f == growing { missing_display(mut state) }
        }
        if state.life.mode != .Fullscreen || state.restore.last != .Some(sized) { return 23 }
    } else if action == "detach" {
        if start != sized || state.life.shell.status_visible { return 9 }
        let _ = host_signal(mut state.life, .Sleep)
        missing_display(mut state)
        let _ = host_signal(mut state.life, .Wake)
        let .Some(result) = restored_frame(start, [main]) else { return 10 }
        if result != (SavedFrame { x: 160.0, y: 100.0, ..sized }) { return 11 }
        state.restore.sample(.Normal, result, 100)
    } else if action == "check" {
        if start != (SavedFrame { x: 160.0, y: 100.0, ..sized }) || state.life.shell.status_visible { return 12 }
    } else {
        state.restore.sample(.Normal, moved, 10)
    }
    let controlled = action == "retry" || action == "skip"
    if controlled { let _ = host_signal(mut state.life, .Minimize) }
    let _ = state.life.request_exit(.Quit)
    if controlled {
        for n in 0u64..2u64 {
            if !state.life.begin_flush() || flush_exit(mut state, true) != .Failed { return 13 }
            state.life.flushed(false)
            if state.life.shell.host.stopped || !state.life.release().is_empty() || state.life.handle != 77 { return 14 }
            let _ = host_signal(mut state.life, .Reopen)
            state.life.shown(true)
            let info = ui.WindowInfo { w: moved.width, h: moved.height, scale: 2.0, focused: true }
            let full = ui.Rect.new(0.0, 0.0, 1280.0, 860.0)
            let .Some(target) = observe_choice(mut state, info, moved, main, full) else { return 24 }
            if state.life.modal_ready() || target.x != 215.0 || target.y != 160.0 { return 25 }
            if observe_choice(mut state, info, target, main, full).is_some() ||
                state.prefs.active.normalFrame != .Some(moved) { return 26 }
            if !state.life.modal_ready() { return 15 }
            state.life.decide(n == 0 || action == "retry")
        }
    }
    if state.life.phase != .Releasing {
        if !state.life.begin_flush() || flush_exit(mut state, false) != .Saved { return 16 }
        state.life.flushed(true)
    }
    if !state.restore.frozen || state.restore.due.is_some() { return 17 }
    if !state.life.release().is_empty() || state.life.phase != .Ended || !state.life.shell.host.stopped { return 18 }
    if !state.life.release().is_empty() || state.life.handle != 0 || state.life.shell.host.mount.is_some() { return 19 }
    0
}

pub fn main() -> u8 {
    provide { std.sys.Host } {
        let id = std.sys.Env.var("CASE_ID") ?? ""
        if startup_profile(id) is .Some(profile) {
            return scenario(move profile, std.sys.Env.var("CASE_ACTION") ?? "")
        }
        20
    }
}
BLOOD
(cd "$work/src" && blood check && cmp package.lock "$OLDPWD/package.lock" && blood build --frozen --release -o "$work/probe")
run_case() {
    action=$1
    shift
    HOME="$home" CASE_ID="$id" CASE_ACTION="$action" "$work/probe" "$@"
    echo "$action ok"
}
new_home() {
    home=$(mktemp -d "$work/home.XXXXXXXX")
    id=$(sed -n 's/^priv const BUNDLE_ID: str = "\([^"]*\)"$/\1/p' "$1/main.blood")
    test -n "$id"
    root="$home/Library/Application Support/$id"
    mkdir -p "$root"
    target="$root/preferences.json"
    marker="$root/preferences.pending"
}
new_home release
run_case burst
test -s "$target" && test ! -e "$marker"
echo "100 moves, 1 commit"
new_home release
run_case move
test ! -e "$marker"
run_case resize
cp "$target" "$work/normal"
run_case fullscreen
cmp "$target" "$work/normal"
run_case interrupted
cmp "$target" "$work/normal"
run_case detach
run_case check
cp "$target" "$work/latest"
run_case temporary --temporary-defaults
cmp "$target" "$work/latest"
test ! -e "$marker"
new_home test
run_case skip
test ! -e "$target" && test -s "$marker"
run_case retry
test -s "$target" && test ! -e "$marker"
cat "$target"
echo
printf '{"schemaVersion":99}' > "$target"
cp "$target" "$work/foreign"
run_case foreign
cmp "$target" "$work/foreign"
test ! -e "$marker"
echo 'G06b fixture lulus'
