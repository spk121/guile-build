#!/usr/bin/env bash
# Summarize a Guile build for badgemaker.
#
# Usage: test-summary.sh RESULT LOGDIR
#
#   RESULT  the build job's result: success, failure or cancelled
#           (needs.<job>.result)
#   LOGDIR  directory holding the phase logs the build wrote:
#           autogen.log, configure.log, build.log, check.log
#
# Writes three outputs to $GITHUB_OUTPUT (or to stdout when it is unset):
#
#   status  text for the right side of the badge
#   color   its color
#   panel   a small table of the test-suite summaries, for a text panel
#
# Background. Each phase writes its log as it starts, so the last log that
# exists names the phase that stopped the build. 'make check' runs two
# Automake test suites, each ending with a "Testsuite summary" block:
# first test-suite/standalone (tests that cannot run in the SRFI-64
# harness), then test-suite. If standalone fails, make stops and the main
# suite never runs.

set -u

result=${1:?usage: test-summary.sh RESULT LOGDIR}
logdir=${2:?usage: test-summary.sh RESULT LOGDIR}

RED='#cf222e'
AMBER='#d4a72c'
GREEN='#2ea043'
GREY='#6e7781'

phase=
for p in check build configure autogen; do
  if [ -f "$logdir/$p.log" ]; then phase=$p; break; fi
done

# One line per summary block, in order: TOTAL PASS SKIP XFAIL FAIL XPASS ERROR.
# Missing values (a block cut off mid-way) are left empty.
summaries=
if [ -f "$logdir/check.log" ]; then
  summaries=$(tr -d '\000\r' < "$logdir/check.log" | sed 's/\x1b\[[0-9;]*m//g' | awk '
    /^Testsuite summary for / { n++; next }
    n && /^# (TOTAL|PASS|SKIP|XFAIL|FAIL|XPASS|ERROR):/ {
      key = $2; sub(/:$/, "", key); v[n, key] = $3
    }
    END {
      split("TOTAL PASS SKIP XFAIL FAIL XPASS ERROR", keys, " ")
      for (i = 1; i <= n; i++) {
        line = ""
        for (k = 1; k <= 7; k++) line = line (k > 1 ? " " : "") ((i, keys[k]) in v ? v[i, keys[k]] : "?")
        print line
      }
    }')
fi
count=0
[ -n "$summaries" ] && count=$(printf '%s\n' "$summaries" | wc -l)

# Failures are FAIL plus XPASS (Automake counts an unexpected pass as a
# failure); errors are ERROR. Summed over the suites that ran.
read -r fails errors <<EOF
$(printf '%s\n' "$summaries" | awk '{ f += ($5 ~ /^[0-9]+$/ ? $5 : 0) + ($6 ~ /^[0-9]+$/ ? $6 : 0); e += ($7 ~ /^[0-9]+$/ ? $7 : 0) } END { print f + 0, e + 0 }')
EOF

plural () { if [ "$1" = 1 ]; then echo "$1 $2"; else echo "$1 ${2}s"; fi; }

case "$result" in
  success)
    status=passing; color=$GREEN ;;
  cancelled)
    status=cancelled; color=$GREY ;;
  *)
    color=$RED
    if [ -z "$phase" ]; then
      status=failure          # no logs at all: the VM or setup failed
    elif [ "$phase" != check ]; then
      status="$phase failed"
    elif [ $((fails + errors)) -gt 0 ]; then
      parts=
      [ "$fails" -gt 0 ] && parts=$(plural "$fails" failure)
      [ "$errors" -gt 0 ] && parts="${parts:+$parts, }$(plural "$errors" error)"
      [ "$count" -eq 1 ] && parts="standalone: $parts"
      status=$parts; color=$AMBER
    elif [ "$count" -eq 1 ]; then
      status="test-suite did not finish"
    else
      status="check failed"
    fi ;;
esac

# The panel: one row per suite, or a line saying why there are none.
row () { printf '%-11s%7s%8s%6s%6s%6s%6s%6s\n' "$@"; }
if [ -z "$phase" ]; then
  panel="Tests did not run"
elif [ "$phase" != check ]; then
  panel="Tests did not run ($phase failed)"
else
  panel=$(
    row "" TOTAL PASS SKIP XFAIL FAIL XPASS ERROR
    names=(standalone test-suite)
    i=0
    if [ -n "$summaries" ]; then
      while read -r -a v; do
        row "${names[$i]:-suite $((i + 1))}" "${v[@]}"
        i=$((i + 1))
      done <<< "$summaries"
    fi
    if [ "$i" -eq 0 ]; then
      row standalone "did not finish"
      row test-suite "did not run"
    elif [ "$i" -eq 1 ]; then
      if [ $((fails + errors)) -gt 0 ]; then row test-suite "did not run"
      elif [ "$result" != success ]; then row test-suite "did not finish"
      fi
    fi
  )
fi

out=${GITHUB_OUTPUT:-/dev/stdout}
delim="EOF_$RANDOM$RANDOM"
{
  echo "status=$status"
  echo "color=$color"
  echo "panel<<$delim"
  printf '%s\n' "$panel"
  echo "$delim"
} >> "$out"
