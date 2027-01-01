#!/bin/sh
# Kontrol host tanpa layar. Semua perubahan dibatasi ke salinan dan profil sementara.
set -eu
cd "$(dirname "$0")/.."
tmp=$(mktemp -d /private/tmp/smoke-controls.XXXXXXXX)
trap 'rm -rf "$tmp"' EXIT
cat > "$tmp/fixture.sh" <<'SH'
plutil() {
    case "$*" in
        *CFBundleExecutable*) echo Workspace ;;
        *WorkspaceTest*) echo "$uid_test" ;;
        *) echo "$rid" ;;
    esac
}
osascript() { cat > /dev/null; }
simulate() {
    mkdir -p "$profile/Recovery" "$profile/Logs"
    case "$scenario" in
        missing)
            if [ "$id" = "$rid" ] && [ -e "$profile/preferences.json" ]; then
                mv "$profile/preferences.json" "$home/removed"
            fi ;;
        hung) exec sleep 30 ;;
        failed) exit 7 ;;
    esac
}
SH
sed -e 's/sandbox-exec /simulate /' \
    -e 's|mktemp -d /private/tmp/workspace-home|mktemp -d "$tmp"/workspace-home|' \
    smoke.sh >> "$tmp/fixture.sh"
export tmp
check() {
    code=0
    scenario=$1 sh "$tmp/fixture.sh" R U > "$tmp/log" 2>&1 || code=$?
    if [ "$code" -ne "$2" ]; then
        cat "$tmp/log" >&2
        echo "Kontrol $1 menghasilkan $code, harapan $2" >&2
        exit 1
    fi
    echo "$1 exit=$code"
}
check intact 0
check missing 2
check failed 7
check hung 124
grep -F 'PID ' "$tmp/log"
