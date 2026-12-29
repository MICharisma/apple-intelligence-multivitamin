#!/bin/zsh
set -eu
umask 077
work=$(mktemp -d)
print -r -- "Lesson files in $work"
prompt="Review the pause on the empty stair in Mapo panel seven. Two sentences."
fm count-tokens "$prompt"
if [[ "${MV_PCC_EVALS:-0}" != 1 ]]; then
  print -r -- "Cloud step skipped. Set MV_PCC_EVALS=1 to run the PCC example."
  exit 0
fi
fm respond --model pcc --no-stream --save-transcript "$work/panel.json" "$prompt"
fm count-tokens --transcript "$work/panel.json"
