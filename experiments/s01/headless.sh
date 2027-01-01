#!/bin/sh
# One offline T2 check. Never activate, launch or signal the signed GUI probe.
set -eu
cd "$(dirname "$0")"
export BLOOD_NO_VERDICT_CACHE=1
unset BLOOD_TEST_VM S01_PROFILE S01_POLL S01_DECISION
out=$(mktemp -d /private/tmp/s01-check.XXXXXXXX)
echo "artifacts=$out"
blood --version
shasum -a 256 package.lock
blood check
# The test runner returns zero on a cache hit too. Require fresh execution.
rc=0
blood test --frozen >"$out/test.log" 2>&1 || rc=$?
cat "$out/test.log"
[ "$rc" -eq 0 ] || exit "$rc"
awk '
    /^ok / {
        for (i=1; i<=NF; i++) {
            split($i, part, "=")
            n[part[1]]=part[2]
        }
    }
    END {
        if (n["picked"]+0 < 1 || n["picked"] != n["executed"] ||
            n["executed"] != n["passed"] || n["cached"]+0 ||
            n["failed"]+0 || n["refused"]+0 || n["skipped"]+0) exit 1
    }
' "$out/test.log"
sh -n rc1.sh
sh -n trace_tests.sh
sh trace_tests.sh
blood build --frozen -o "$out/S01"
file "$out/S01"
shasum -a 256 "$out/S01"
echo "T2 headless checks completed. Native validation is a separate session."
