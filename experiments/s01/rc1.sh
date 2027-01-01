#!/bin/sh
# Run a separate S01 process for each operator decision, or check a saved trace.
set -eu
base=$(CDPATH= cd "$(dirname "$0")" && pwd)

review=0
check_trace() {
    case "$1" in normal|retry|skip) ;; *) return 2 ;; esac
    if [ "$2" = - ]; then
        LC_ALL=C awk -v review="$review" -v choice="$1" -f "$base/trace.awk"
    else
        LC_ALL=C awk -v review="$review" -v choice="$1" -f "$base/trace.awk" < "$2"
    fi
}

case "${1:-}" in
    inspect)
        # Read identity only. Never activate, restart or signal any process.
        [ "$#" -le 2 ] || exit 2
        live=$(pgrep -x S01) || exit 2
        case "$live" in ''|*[!0-9]*) echo "expected one S01 PID" >&2; exit 2 ;; esac
        binary=$(ps -p "$live" -o comm= | sed 's/^[[:space:]]*//')
        case "$binary" in /private/tmp/s01.*/S01.app/Contents/MacOS/S01) ;; *) exit 2 ;; esac
        if [ "$#" -eq 2 ]; then
            current=$2
        else
            current=
            for candidate in /private/tmp/rc1.*/operator.log; do
                [ -f "$candidate" ] && [ -O "$candidate" ] && [ ! -L "$candidate" ] || continue
                if [ "$(awk 'NR==1 {print $1; exit}' "$candidate")" = "pid=$live" ]; then
                    [ -z "$current" ] || exit 2
                    current=$candidate
                fi
            done
        fi
        case "$current" in /private/tmp/rc1.*/operator.log) ;; *) exit 2 ;; esac
        folder=${current%/operator.log}
        [ -O "$folder" ] && [ ! -L "$folder" ] && [ -f "$current" ] && [ ! -L "$current" ] || exit 2
        [ -f "$folder/runner.log" ] && [ ! -L "$folder/runner.log" ] || exit 2
        [ "$(awk 'NR==1 {print $1}' "$current")" = "pid=$live" ] || exit 2
        hash=$(shasum -a 256 "$binary" | awk '{print $1}')
        grep -qx "sha256=$hash" "$current" || exit 2
        bundle=${binary%/Contents/MacOS/S01}
        codesign --verify --strict "$bundle"
        [ "$(pgrep -x S01)" = "$live" ] || exit 2
        printf 'pid=%s\napp=%s\nlog=%s\nsha256=%s\n' "$live" "$bundle" "$current" "$hash"
        exit 0
        ;;
    trace|collect-trace)
        if [ "$1" = collect-trace ]; then review=1; fi
        [ "$#" -eq 3 ] || exit 2
        check_trace "$2" "$3"
        exit 0
        ;;
    check)
        cd "$base"
        check_trace normal evidence/v3-e-red.log
        check_trace normal evidence/v3-e-cmdw.log
        check_trace normal evidence/v3-e-cmdq.log
        check_trace retry evidence/rc1-d-retry.log
        check_trace skip evidence/rc1-d-skip.log
        check_trace retry evidence/rc1-d-wake.log
        check_trace retry evidence/rc1-d-live-retry.log
        check_trace skip evidence/rc1-d-live-skip.log
        check_trace skip evidence/rc1-d-restore.log
        exit 0
        ;;
    collect)
        [ "$#" -eq 2 ] || exit 2
        case "$2" in normal|retry|skip) choice=$2 ;; *) exit 2 ;; esac
        review=1
        ;;
    normal|retry|skip) choice=$1 ;;
    *) echo "usage: sh rc1.sh inspect [LOG] | check | trace MODE FILE | collect-trace MODE FILE | collect MODE | normal | retry | skip" >&2; exit 2 ;;
esac

cd "$base"
procs=0
pgrep -x S01 >/dev/null || procs=$?
if [ "$procs" -ne 1 ]; then
    echo "S01 sudah berjalan" >&2
    exit 2
fi
build=$(sh build.sh)
exe="$(printf '%s\n' "$build" | tail -1)/S01.app/Contents/MacOS/S01"
profile=$(mktemp -d /private/tmp/rc1.XXXXXXXX)
export S01_PROFILE="$profile"
unset S01_DECISION S01_POLL
log="$profile/operator.log"
printf '%s\n' "$log"
printf 'bundle=%s\n' "${exe%/Contents/MacOS/S01}"
if [ "$choice" = normal ]; then mkdir "$profile/missing"; fi
"$exe" 2>"$profile/runner.log" &
pid=$!
case "$review" in 1) kind=collect ;; *) kind=rc1 ;; esac
echo "pid=$pid decision=manual mode=$choice scope=$kind" >"$log"
shasum -a 256 "$exe" | awk '{print "sha256=" $1}' >>"$log"
# Only repair the empty test profile after the first keyboard retry failed.
if [ "$choice" = retry ]; then
    (
        while [ ! -f "$profile/exited" ]; do
            if grep -q '^retry_write=false$' "$profile/runner.log"; then
                mkdir "$profile/missing"
                exit 0
            fi
            sleep 0.1
        done
    ) &
    watcher=$!
fi
code=0
wait "$pid" || code=$?
if [ "$choice" = retry ]; then
    touch "$profile/exited"
    wait "$watcher"
fi
cat "$profile/runner.log" >>"$log"
echo "exit=$code" >>"$log"
[ "$code" -eq 0 ] || exit "$code"
if [ "$choice" != skip ]; then
    printf '\001' | cmp - "$profile/missing/state"
else
    test ! -e "$profile/missing/state"
fi
check_trace "$choice" "$log"
if [ "$review" -eq 1 ]; then
    echo "COLLECTED: periksa kembali tindakan dan bukti host sebelum menentukan status native."
fi
