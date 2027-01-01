#!/bin/sh
# Run a separate S01 process for each operator decision, or check a saved trace.
set -eu
cd "$(dirname "$0")"

check_trace() {
    awk -v choice="$1" '
    function require(ok, why) {
        if (!ok) { print "RC1 line " NR ": " why > "/dev/stderr"; bad=1 }
    }
    /pid=[0-9]+ .*decision=manual/ { starts++ }
    /control=.*windows=/ {
        prior_requests=requests
        require(!closed && /windows=1 / && /actions: 0, settings: 0,/, "window or background changed")
        for (i=1; i<=NF; i++) {
            if ($i ~ /^handle=/) {
                if (!handle) handle=$i
                require(handle==$i && $i!="handle=0", "window replaced")
            }
            if ($i=="requests:") requests=$(i+1)+0
            if ($i=="ticks:") ticks=$(i+1)+0
        }
        require(requests>=prior_requests, "request counter decreased")
        if (!requests && /focused: false/) lost_focus=1
        if (requests==1 && ticks==12 && /focused: false/) start=1
        if (requests>=2 && ticks>0) repeated=1
        require(!shown || ticks==0, "hold restarted")
        if (ticks>0) {
            require(!last_tick || ticks<=last_tick, "hold restarted")
            last_tick=ticks
        }
        if (/control=(retry|skip) / || /failed: true/) modal=1
        if (shown && /focused: true/) {
            if (!first) require(/control=retry /, "wrong initial focus")
            first=1
            if (requests>before_failure && requests>=3) pending=1
            if (/control=skip /) other=1
            if (/control=retry / && other) back=1
            if (!saved && failed && /control=retry .*done: false/) retry_ready=1
            if (/control=none /) {
                require(!foreground, "lost focus while active")
                transitions++
            }
        }
        foreground=($0 ~ /focused: true/)
        if (/done: true, retry: false/) skipped=1
    }
    /^(.* )?write=true$/ {
        require(choice=="normal" && !ticks && !closed && requests>=1, "unexpected save")
        committed++
    }
    /^(.* )?write=false$/ { require(!closed && !ticks, "early failure"); writes++; before_failure=requests }
    /^(.* )?show=1$/ { require(writes==1, "missing error"); shown++ }
    /^(.* )?retry_write=false$/ { require(!saved && !closed, "early termination"); failed++ }
    /^(.* )?retry_write=true$/ { require(failed==1 && retry_ready && !closed, "retry order"); saved++ }
    /^(.* )?decision_complete$/ { require(!closed, "early close"); decisions++ }
    /runner_closed/ {
        require(decisions==1 && /remaining=0 handle=0$/, "release")
        closed++
    }
    /^(.* )?exit=0$/ { require(closed==1, "exit order"); normal++ }
    /injected=|unexpected exit/ { require(0, "unexpected automatic decision or exit") }
    END {
        require(starts==1 && handle && requests>0, "missing launch")
        if (choice=="normal") {
            require(committed==1 && !writes && !shown && !failed && !saved && !skipped && !modal, "normal path")
        } else {
            require(lost_focus && start && repeated && pending, "request sequence")
            require(writes==1 && shown==1 && first && other && back, "modal navigation")
        }
        require(decisions==1 && closed==1 && normal==1, "termination count")
        if (choice=="retry") require(failed==1 && saved==1 && !skipped, "retry")
        if (choice=="skip") require(skipped && !failed && !saved, "skip")
        if (bad) exit 1
        print choice, "requests=" requests, handle, "reactivation_samples_without_control=" transitions+0, "exit=0"
    }' "$2"
}

case "${1:-}" in
    check)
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
    normal|retry|skip) choice=$1 ;;
    *) echo "usage: sh rc1.sh check | normal | retry | skip" >&2; exit 2 ;;
esac

if pgrep -x S01 >/dev/null; then
    echo "S01 sudah berjalan" >&2
    exit 2
fi
build=$(sh build.sh)
exe="$(printf '%s\n' "$build" | tail -1)/S01.app/Contents/MacOS/S01"
profile=$(mktemp -d /private/tmp/rc1.XXXXXXXX)
export S01_PROFILE="$profile"
unset S01_DECISION S01_POLL
log="$profile/operator.log"
echo "$log"
if [ "$choice" = normal ]; then mkdir "$profile/missing"; fi
"$exe" 2>"$profile/runner.log" &
pid=$!
echo "pid=$pid decision=manual mode=$choice" >"$log"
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
