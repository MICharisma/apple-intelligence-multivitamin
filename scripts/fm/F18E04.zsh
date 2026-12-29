#!/bin/zsh
set -eu
umask 077
work=$(mktemp -d)
print -r -- "Lesson files in $work"
fm schema object --name RadioSplit --string funding --string destinations --array > "$work/rails.json"
print -r -- "Simulated Lagos radio. Funding lightning. Destinations base, base. Preserve both hosts." > "$work/radio.txt"
fm respond --model system --no-stream --greedy --schema "$work/rails.json" \
  --save-transcript "$work/radio-session.json" "$(cat "$work/radio.txt")"
