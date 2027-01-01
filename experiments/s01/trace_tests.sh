#!/bin/sh
# Mutation tests only read the archived records. Each new trace travels via stdin.
set -eu
cd "$(dirname "$0")"
sh rc1.sh check
count=0

challenge() {
    change=$1
    sample=$(awk -v change="$change" -v choice="$mode" '
    NR==1 && change=="wrong_mode" {
        $0=$0 " mode=" (choice=="skip" ? "retry" : "skip")
        changed=1
    }
    /decision_complete$/ && change=="early" { deferred=$0; next }
    /control=/ && NR>5 && !changed {
        if (change=="handle") changed=sub(/ handle=[0-9]+ /, " ")
        if (change=="replace") changed=sub(/ handle=[0-9]+ /, " handle=17 ")
        if (change=="window") changed=sub(/ windows=1 /, " windows=2 ")
        if (change=="counter") changed=sub(/ requests: [0-9]+,/, "")
        if (change=="background") changed=sub(/actions: 0,/, "actions: 2,")
    }
    /show=1$/ { shown=1 }
    /control=retry / && shown && change=="focus" && !changed { changed=sub(/control=retry /, "control=skip ") }
    /retry_write=false$/ && change=="no_retry_error" { changed=1; next }
    /decision_complete$/ && change=="two_final" { changed=1; a[++n]=$0 }
    /runner_closed/ && change=="two_close" { changed=1; a[++n]=$0 }
    /runner_closed/ && change=="leak" { changed=sub(/remaining=0/, "remaining=1") }
    /exit=0$/ && change=="no_exit" { changed=1; next }
    /write=true$/ && change=="duplicate_save" { changed=1; a[++n]=$0 }
    /write=false$/ && change=="duplicate_save" { changed=1; a[++n]=$0 }
    /show=1$/ && change=="double_show" { changed=1; a[++n]=$0 }
    /done: true, retry: false/ && change=="no_skip" { changed=1; next }
    { a[++n]=$0 }
    END {
        if (change=="early" && deferred) changed=1
        if (change=="exit") changed=1
        if (!changed) exit 2
        for (i=1; i<=n; ++i) {
            print a[i]
            if (i==1 && change=="early") print deferred
        }
        if (change=="exit") print "exit=4"
    }' "$trace")
    if reason=$(printf '%s\n' "$sample" | sh rc1.sh trace "$mode" - 2>&1); then
        echo "$mode accepted invalid $change" >&2
        exit 1
    else
        [ "$?" -eq 1 ] || exit 2
    fi
    case "$change" in
        early) why="early decision" ;;
        exit) why="trailing event after exit" ;;
        handle) why="invalid control, window count or handle" ;;
        wrong_mode) why="header mode mismatch" ;;
        two_final) why="early decision" ;;
        two_close) why="release order" ;;
        duplicate_save) why="unexpected initial save" ;;
        *) why="" ;;
    esac
    case "$reason" in
        "RC1 line "*": $why"*) ;;
        *) echo "$change failed for the wrong reason: $reason" >&2; exit 1 ;;
    esac
    count=$((count+1))
}

for mode in normal retry skip; do
    case "$mode" in
        normal) trace=evidence/v3-e-red.log ;;
        retry) trace=evidence/rc1-d-retry.log ;;
        skip) trace=evidence/rc1-d-skip.log ;;
    esac
    before=$(shasum -a 256 "$trace")
    for change in early exit handle wrong_mode replace window counter background no_exit two_close two_final leak duplicate_save; do
        challenge "$change"
    done
    # Convert the archive to the native logger layout without editing it.
    native=$(awk -v mode="$mode" 'NR==1 {sub(/^.*pid=/, "pid="); sub(/ profile=empty | target_parent=present /, " "); print $0 " mode=" mode; next}
        NR==2 && !/sha256=/ { print "sha256=" sprintf("%064d",1) }
        {sub(/^[0-9-]+T[0-9:.]+ /,""); print}' "$trace")
    printf '%s\n' "$native" | sh rc1.sh trace "$mode" - >/dev/null
    if [ "$mode" != normal ]; then
        challenge focus
        challenge double_show
    fi
    case "$mode" in
        retry) challenge no_retry_error ;;
        skip) challenge no_skip ;;
    esac
    printf '%s\n' "$native" | sed '1s/mode=/choice=/' | sh rc1.sh trace "$mode" - >/dev/null
    strict=$(printf '%s\n' "$native" | sed '1s/$/ scope=rc1/')
    printf '%s\n' "$strict" | sh rc1.sh trace "$mode" - >/dev/null
    collected=$(printf '%s\n' "$native" | sed '1s/$/ scope=collect/')
    result=$(printf '%s\n' "$collected" | sh rc1.sh collect-trace "$mode" -)
    case "$result" in COLLECTED_NEEDS_NATIVE_REVIEW*) ;; *) exit 1 ;; esac
    if reason=$(printf '%s\n' "$collected" | sh rc1.sh trace "$mode" - 2>&1); then
        echo "collection accepted as RC1" >&2
        exit 1
    else
        [ "$?" -eq 1 ] && [ "$reason" = "RC1 line 1: collection is not strict RC1" ] || exit 1
    fi
    case "$mode" in normal) mismatch=retry ;; *) mismatch=normal ;; esac
    if reason=$(printf '%s\n' "$native" | sh rc1.sh trace "$mismatch" - 2>&1); then
        echo "mode mismatch accepted" >&2
        exit 1
    else
        [ "$?" -eq 1 ] && [ "$reason" = "RC1 line 1: header mode mismatch" ] || exit 1
    fi
    count=$((count+1))
    [ "$before" = "$(shasum -a 256 "$trace")" ]
    printf '%s: mutations rejected, original unchanged\n' "$mode"
done
if sh rc1.sh trace normal evidence/v3-d-save-guard.log >/dev/null 2>&1; then
    echo "accepted historical exit 4" >&2
    exit 1
else
    [ "$?" -eq 1 ] || exit 2
fi
echo "negative controls=$count plus historical guard and 3 collection scope checks"
for pair in 'skip rc1-d-reopen' 'retry rc1-d-close'; do
    set -- $pair
    sample="evidence/$2.log"
    result=$(sh rc1.sh collect-trace "$1" "$sample")
    case "$result" in COLLECTED_NEEDS_NATIVE_REVIEW*) echo "$result" ;; *) exit 1 ;; esac
    if sh rc1.sh trace "$1" "$sample" >/dev/null 2>&1; then
        echo "RC1 accepted observational data" >&2
        exit 1
    else
        [ "$?" -eq 1 ] || exit 2
    fi
done
