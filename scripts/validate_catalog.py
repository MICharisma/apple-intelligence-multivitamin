#!/usr/bin/env python3
"""Verify physical lessons, Swift highlights and generated files without an Apple SDK."""
from __future__ import annotations

from collections import Counter
from functools import lru_cache
from pathlib import Path
import re
import sys

from generate_catalog import ROOT, MODES, MEGA_APPS, build_multivitamin_json, code, generate, read


@lru_cache(None)
def highlights(path: Path):
    """Match named Swift regions, including those in a shared shortcuts provider."""
    regions = {}
    active = None
    body = []
    focus = None
    for n, line in enumerate(path.read_text(encoding="utf-8").splitlines(), 1):
        marker = re.fullmatch(r"\s*// (region|focus|endregion): (.+)", line)
        if not marker:
            if active:
                body.append(line)
            continue
        kind, text = marker.groups()
        if kind == "region" and not active and text not in regions:
            active, body, focus = text, [], None
        elif kind == "focus" and active and not focus:
            focus = text
        elif kind == "endregion" and active == text:
            if not focus or focus not in "\n".join(body):
                raise ValueError(f"{path.name}:{n} missing focus {focus!r} in {text}")
            regions[text] = focus
            active = None
        else:
            raise ValueError(f"{path.name}:{n} unexpected {kind} {text}")
    if active:
        raise ValueError(f"{path.name} unclosed region {active}")
    return regions


def lesson_files(entry, seen, referenced):
    folder = ROOT / "features" / entry["feature"] / entry["id"]
    lesson = read(folder / "lesson.json")
    if lesson["title"] != entry["title"] or not lesson["steps"]:
        raise ValueError("title mismatch or missing steps")
    primary = ROOT / entry["kitPath"] / lesson["source"]
    if primary.parent != ROOT / entry["kitPath"] or primary.suffix != ".swift":
        raise ValueError("expected a local Swift file")
    if f"enum {code(entry)} " not in primary.read_text(encoding="utf-8"):
        raise ValueError("missing lesson entry point")
    seen.add(primary)
    files = {"": primary, **{k: ROOT / v for k, v in entry.get("sharedSources", {}).items()}}
    for path in files.values():
        if not path.resolve().is_relative_to(ROOT):
            raise ValueError("source outside repository")
        highlights(path)
    for step in lesson["steps"]:
        if not step["label"].strip() or not step["api"].strip():
            raise ValueError("empty step label or API")
        roles = Counter(r["role"] for r in step["regions"])
        if roles["primary"] != 1 or roles.keys() - {"primary", "setup", "result"}:
            raise ValueError(f"invalid highlight roles {roles}")
        for region in step["regions"]:
            alias, _, key = region["name"].rpartition("#")
            path = files[alias]
            if key not in highlights(path):
                raise ValueError(f"unknown highlight {region['name']}")
            if region["role"] == "primary":
                referenced.add((path, key))
    for key in ("skill", "recipe"):
        if key in entry and not (ROOT / entry[key]).is_file():
            raise ValueError(f"missing {entry[key]}")
    return [step["api"] for step in lesson["steps"]]


def main():
    data = build_multivitamin_json()
    errors = []
    entries = data["examples"]
    if data["stats"] != dict(features=18, examplesPerFeature=13, examplesTotal=234, bottled=234):
        errors.append(f"unexpected totals {data['stats']}")
    if len({e["id"] for e in entries}) != len(entries):
        errors.append("duplicate example id")
    seen, referenced, apis = set(), set(), {}
    for e in entries:
        try:
            if e["mode"] not in MODES or e["megaApp"] not in MEGA_APPS:
                raise ValueError("unknown host or mode")
            if not e["id"].startswith(f'{e["slot"]:02}-'):
                raise ValueError("id and slot disagree")
            for key in ("title", "scenario", "setting", "idiom"):
                if not e[key].strip() or re.search(r"\b(foo|bar|baz|com\.example|todo|lorem)\b", e[key], re.I):
                    raise ValueError(f"empty or placeholder {key}")
            apis.setdefault(e["feature"], set()).update(lesson_files(e, seen, referenced))
        except (ValueError, KeyError, OSError) as problem:
            errors.append(f"{code(e)} {e['id']} — {problem}")
    for index, f in enumerate(data["features"], 1):
        group = [e for e in entries if e["feature"] == f["id"]]
        if not f["id"].startswith(f"{index:02}-") or f["total"] != 13 or f["built"] != 13:
            errors.append(f"{f['id']} chapter numbering or totals")
        if [e["slot"] for e in group] != list(range(1, 14)):
            errors.append(f"{f['id']} requires slots 1–13 in order")
        for key in ("scenario", "idiom"):
            if len({e[key] for e in group}) != 13:
                errors.append(f"{f['id']} duplicate {key}")
        if set(f["covers"]) != apis.get(f["id"]):
            errors.append(f"{f['id']} coverage does not match its steps")
    for path in set(ROOT.glob("Packages/*Kit/Sources/*Kit/Examples/F*/*/*.swift")) - seen:
        errors.append(f"{path.relative_to(ROOT)} missing from catalog")
    for path in seen | {path for path, _ in referenced}:
        try:
            for name in highlights(path):
                if (path, name) not in referenced:
                    errors.append(f"{path.name} unused region {name}")
        except ValueError:
            pass  # The owning lesson already identifies the malformed source.
    expected = {ROOT / "features" / e["feature"] / e["id"] / "lesson.json" for e in entries}
    if expected != set(ROOT.glob("features/*/*/lesson.json")):
        errors.append("catalog and lesson directories disagree")
    if not errors:
        errors.extend(f"{p} is stale. Run python3 scripts/generate_catalog.py" for p in generate(check=True))
    if errors:
        print("\n".join(errors), file=sys.stderr)
        return 1
    print(f"18 chapters · {len(seen)} Swift lessons · {len(referenced)} highlighted regions · 5 hosts")
    return 0


if __name__ == "__main__":
    sys.exit(main())
