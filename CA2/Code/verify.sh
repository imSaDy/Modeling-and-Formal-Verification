#!/usr/bin/env bash
# Verify the baseline with bash verify.sh [N M]. Keep pan files and trails out of the project.
set -eu
cd "$(dirname "$0")"
n=${1:-3}
m=${2:-2}
[[ $n =~ ^[1-9][0-9]*$ && $m =~ ^[1-9][0-9]*$ ]] || exit 2
out="$PWD/../Report/verification"
mkdir -p "$out"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cp baseline/*.pml "$work/"
cd "$work"

run_check() {
    local log="$out/$1.txt"
    shift
    echo "spin $*" | tee "$log"
    spin "$@" >> "$log" 2>&1 || { cat "$log"; exit 1; }
    grep 'errors:' "$log"
}

# P1-P8 and finite executions of P10. -q requires empty queues at the end.
# P10/P11: each coordinator reaches progress_completed at most once.
# Any infinite run must therefore eventually be a non-progress cycle.
for mode in safety progress; do
    name="${mode}-N${n}-M${m}"
    if [[ $mode == safety ]]; then flag=-q; else flag=-l; fi
    run_check "$name" -DN="$n" -DM="$m" -search -w22 "$flag" main.pml
    grep -q 'errors: 0$' "$out/$name.txt"
    if grep -Eq 'Search not completed|max search depth too small' "$out/$name.txt"; then
        exit 1
    fi
done

# P11: two services suffice for a success followed by failure and recovery.
run_check retry-N2-M1 -DN=2 -DM=1 -search -w18 -l livelock.pml
grep -q 'non-progress cycle (at depth' "$out/retry-N2-M1.txt"
spin -DN=2 -DM=1 -t -r -s livelock.pml > "$out/retry-trace.txt"
grep 'START OF CYCLE' "$out/retry-trace.txt"
echo "Expected retry cycle reproduced. Logs saved in $out"
