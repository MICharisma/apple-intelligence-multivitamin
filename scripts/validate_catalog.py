#!/usr/bin/env python3
"""Validate multivitamin.json roster (safe on Linux — no Apple SDK)."""

from __future__ import annotations

import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
CATALOG = ROOT / "multivitamin.json"

REQUIRED_EXAMPLE_KEYS = {
    "feature",
    "slot",
    "id",
    "title",
    "megaApp",
    "setting",
    "scenario",
    "idiom",
    "status",
    "kitPath",
}


def main() -> int:
    data = json.loads(CATALOG.read_text(encoding="utf-8"))
    errors: list[str] = []

    mega_ids = {m["id"] for m in data.get("megaApps", [])}
    if mega_ids != {"honorarium", "hashpurse", "chitbook", "deedmark", "painted-bench"}:
        errors.append(f"unexpected megaApps: {sorted(mega_ids)}")

    features = data.get("features", [])
    if len(features) != 18:
        errors.append(f"expected 18 features, found {len(features)}")

    feature_ids = [f["id"] for f in features]
    if len(feature_ids) != len(set(feature_ids)):
        errors.append("duplicate feature ids")

    examples = data.get("examples", [])
    if len(examples) != 234:
        errors.append(f"expected 234 examples, found {len(examples)}")

    by_feature: dict[str, list[dict]] = {}
    seen_ids: set[str] = set()
    for example in examples:
        missing = REQUIRED_EXAMPLE_KEYS - set(example)
        if missing:
            errors.append(f"{example.get('id')}: missing keys {sorted(missing)}")
        if example["megaApp"] not in mega_ids:
            errors.append(f"{example['id']}: bad megaApp {example['megaApp']}")
        if example["id"] in seen_ids:
            errors.append(f"duplicate example id {example['id']}")
        seen_ids.add(example["id"])
        blob = " ".join(
            str(example.get(k, "")).lower()
            for k in ("title", "setting", "scenario", "idiom", "id")
        )
        for banned in ("foo", "bar", "baz", "com.example", "todo", "lorem"):
            if re.search(rf"(?<![a-z]){re.escape(banned)}(?![a-z])", blob):
                errors.append(f"{example['id']}: contains banned placeholder {banned!r}")
        by_feature.setdefault(example["feature"], []).append(example)

    for feature in features:
        fid = feature["id"]
        folder = ROOT / "features" / fid
        if not folder.is_dir():
            errors.append(f"missing feature folder {fid}")
        elif not (folder / "README.md").is_file():
            errors.append(f"missing features/{fid}/README.md")
        elif not (folder / "feature.json").is_file():
            errors.append(f"missing features/{fid}/feature.json")

        slots = by_feature.get(fid, [])
        if len(slots) != 13:
            errors.append(f"{fid}: expected 13 examples, found {len(slots)}")
        slot_nums = sorted(e["slot"] for e in slots)
        if slot_nums != list(range(1, 14)):
            errors.append(f"{fid}: slots not 1..13 ({slot_nums})")

    bottled = sum(1 for e in examples if e.get("status") == "bottled")
    planned = sum(1 for e in examples if e.get("status") == "planned")
    if data.get("stats", {}).get("bottled") != bottled:
        errors.append("stats.bottled mismatch")

    if errors:
        print("Catalog validation FAILED:")
        for error in errors:
            print(f"  - {error}")
        return 1

    print(
        f"Catalog OK: {len(features)} features, {len(examples)} examples "
        f"({planned} planned, {bottled} bottled), {len(mega_ids)} mega-apps"
    )
    return 0


if __name__ == "__main__":
    sys.exit(main())
