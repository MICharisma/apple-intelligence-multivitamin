#!/bin/zsh
set -eu
umask 077
work=$(mktemp -d)
print -r -- "Lesson files in $work"
for panel in left center right; do
  fm respond --model system --no-stream \
    "Give one short contrast note about the $panel Palermo poster. Two inks, reversed curl." \
    > "$work/$panel.txt"
done
python3 - "$work" <<'PY'
import json, pathlib, sys
folder = pathlib.Path(sys.argv[1])
rows = [{"input": (folder / (name + ".txt")).read_text().strip(), "expected": name}
        for name in ("left", "center", "right")]
if not all(row["input"] for row in rows):
    raise SystemExit("One panel returned an empty note.")
with (folder / "posters.json").open("w") as stream:
    json.dump(rows, stream, ensure_ascii=False, indent=2)
print("MV_POSTER_BATCH=" + str(folder / "posters.json"))
PY
