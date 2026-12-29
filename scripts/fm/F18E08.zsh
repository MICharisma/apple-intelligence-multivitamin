#!/bin/zsh
set -eu
umask 077
work=$(mktemp -d)
print -r -- "Lesson files in $work"
fm schema object --name CertificateDraft --string citation \
  --description "One sentence reporting the three cleared culverts." \
  --string evidence.reference --description "Copy A-12 exactly" \
  --string evidence.kind --description "Use agentTaskReport" > "$work/seal.json"
python3 - "$work/seal.json" <<'PY'
import json, pathlib, sys
file = pathlib.Path(sys.argv[1])
schema = json.loads(file.read_text())
fields = schema["$defs"]["Evidence"]["properties"]
fields["reference"]["enum"] = ["A-12"]
fields["kind"]["enum"] = ["agentTaskReport"]
file.write_text(json.dumps(schema))
PY
print -r -- "Copy the observation from public report A-12. The crew cleared three culverts in Accra." > "$work/accra.txt"
fm respond --model system --no-stream --greedy --schema "$work/seal.json" \
  --save-transcript "$work/session.json" \
  "$(cat "$work/accra.txt")" > "$work/draft.json"
cat "$work/draft.json"
