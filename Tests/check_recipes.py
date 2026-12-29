#!/usr/bin/env python3
"""Exercise the shell plumbing with a fixture executable. Never runs the system fm."""
from pathlib import Path
import json
import os
import shutil
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[1]
STUB = r'''
import argparse
from pathlib import Path
import json
import sys

command, *args = sys.argv[1:]
parser = argparse.ArgumentParser(allow_abbrev=False)
if command == "schema":
    assert args[:3] == ["object", "--name", args[2]]
    assert args[2] in ("RadioSplit", "OvertimeSlip", "CertificateDraft")
    parser.add_argument("--string", action="append")
    parser.add_argument("--integer")
    parser.add_argument("--array", action="store_true")
    parser.add_argument("--description", action="append")
    fields = parser.parse_args(args[3:])
    assert fields.string
    properties = {name: {"type": "string"} for name in fields.string}
    evidence = {"properties": {"kind": {}, "reference": {}}}
    print(json.dumps({"fixture": args[2], "properties": properties, "$defs": {"Evidence": evidence}}))
elif command == "respond":
    parser.add_argument("--model", required=True, choices=["system", "pcc"])
    parser.add_argument("--no-stream", action="store_true")
    parser.add_argument("--greedy", action="store_true")
    parser.add_argument("--schema", type=Path)
    parser.add_argument("--instructions")
    parser.add_argument("--save-transcript", type=Path)
    parser.add_argument("prompt")
    options = parser.parse_args(args)
    assert options.no_stream and options.prompt.strip()
    if options.save_transcript:
        options.save_transcript.write_text("synthetic transcript")
    name = json.loads(options.schema.read_text())["fixture"] if options.schema else None
    if name == "OvertimeSlip":
        print(json.dumps({"hours": 1, "reason": "lateProof"}))
    else:
        print(options.prompt)
elif command == "count-tokens":
    if args[0] == "--transcript":
        assert Path(args[1]).read_text() == "synthetic transcript"
    print(12)
else:
    raise ValueError(command)
'''


def main():
    zsh = shutil.which("zsh")
    if zsh is None:
        raise SystemExit("Recipe checks require zsh.")
    with tempfile.TemporaryDirectory() as sandbox:
        temp = Path(sandbox)
        stub = temp / "fm"
        stub.write_text("#!/usr/bin/env python3\n" + STUB)
        stub.chmod(0o700)
        recipes = sorted((ROOT / "scripts/fm").glob("*.zsh"))
        assert len(recipes) == 5
        for script in recipes:
            subprocess.run([zsh, "-fn", script], check=True)
            for enabled in (["0", "1"] if script.stem == "F18E10" else ["0"]):
                env = dict(os.environ, TMPDIR=sandbox, MV_PCC_EVALS=enabled,
                           PATH=f"{temp}:{Path(sys.executable).parent}:/usr/bin:/bin")
                assert shutil.which("fm", path=env["PATH"]) == str(stub)
                result = subprocess.run([zsh, "-f", script], cwd=temp, env=env,
                                        capture_output=True, text=True)
                if result.returncode:
                    raise SystemExit(f"{script.name} failed\n{result.stderr}")
                work = Path(result.stdout.splitlines()[0].removeprefix("Lesson files in "))
                if script.stem == "F18E10":
                    assert (work / "panel.json").exists() == (enabled == "1")
                if script.stem == "F18E13":
                    batch = json.loads((work / "posters.json").read_text())
                    assert [row["expected"] for row in batch] == ["left", "center", "right"]
                    assert all(row["expected"] in row["input"] for row in batch)
            print(f"{script.name} syntax and fixture run passed")


if __name__ == "__main__":
    main()
