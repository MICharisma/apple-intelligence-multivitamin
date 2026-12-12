#!/usr/bin/env python3
"""Validate Xcode workspace / package scaffold shape (safe on Linux — no Apple SDK)."""

from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]

APPS = ["Honorarium", "Hashpurse", "Chitbook", "Deedmark", "PaintedBench"]
KITS = [f"{name}Kit" for name in APPS]
SHARED = ["MultivitaminCatalog", "MultivitaminSupport"]
BUNDLES = {
    "Honorarium": "studio.micharisma.Honorarium",
    "Hashpurse": "studio.micharisma.Hashpurse",
    "Chitbook": "studio.micharisma.Chitbook",
    "Deedmark": "studio.micharisma.Deedmark",
    "PaintedBench": "studio.micharisma.PaintedBench",
}


def main() -> int:
    errors: list[str] = []

    workspace = ROOT / "AppleIntelligenceMultivitamin.xcworkspace" / "contents.xcworkspacedata"
    if not workspace.is_file():
        errors.append("missing AppleIntelligenceMultivitamin.xcworkspace/contents.xcworkspacedata")
    else:
        ws = workspace.read_text(encoding="utf-8")
        for name in APPS:
            needle = f"Apps/{name}/{name}.xcodeproj"
            if needle not in ws:
                errors.append(f"workspace missing app ref {needle}")
        for pkg in SHARED + KITS:
            needle = f"Packages/{pkg}"
            if needle not in ws:
                errors.append(f"workspace missing package ref {needle}")

    for name in APPS:
        app_swift = ROOT / "Apps" / name / f"{name}App.swift"
        pbx = ROOT / "Apps" / name / f"{name}.xcodeproj" / "project.pbxproj"
        scheme = (
            ROOT
            / "Apps"
            / name
            / f"{name}.xcodeproj"
            / "xcshareddata"
            / "xcschemes"
            / f"{name}.xcscheme"
        )
        if not app_swift.is_file():
            errors.append(f"missing {app_swift.relative_to(ROOT)}")
        if not pbx.is_file():
            errors.append(f"missing {pbx.relative_to(ROOT)}")
        else:
            text = pbx.read_text(encoding="utf-8")
            if text.count("{") != text.count("}"):
                errors.append(f"{pbx.relative_to(ROOT)}: unbalanced braces")
            if "SWIFT_VERSION = 6.2" not in text:
                errors.append(f"{pbx.relative_to(ROOT)}: missing SWIFT_VERSION 6.2")
            if "IPHONEOS_DEPLOYMENT_TARGET = 27.0" not in text:
                errors.append(f"{pbx.relative_to(ROOT)}: missing iOS 27.0")
            if "MACOSX_DEPLOYMENT_TARGET = 27.0" not in text:
                errors.append(f"{pbx.relative_to(ROOT)}: missing macOS 27.0")
            if f"PRODUCT_BUNDLE_IDENTIFIER = {BUNDLES[name]}" not in text:
                errors.append(f"{pbx.relative_to(ROOT)}: unexpected bundle id")
            if "com.example" in text.lower():
                errors.append(f"{pbx.relative_to(ROOT)}: banned com.example")
        if not scheme.is_file():
            errors.append(f"missing shared scheme {scheme.relative_to(ROOT)}")

    for pkg in SHARED + KITS:
        manifest = ROOT / "Packages" / pkg / "Package.swift"
        if not manifest.is_file():
            errors.append(f"missing {manifest.relative_to(ROOT)}")
            continue
        text = manifest.read_text(encoding="utf-8")
        if "swift-tools-version: 6.2" not in text:
            errors.append(f"{manifest.relative_to(ROOT)}: need swift-tools-version 6.2")
        if ".iOS(.v27)" not in text or ".macOS(.v27)" not in text:
            errors.append(f"{manifest.relative_to(ROOT)}: need iOS/macOS v27 platforms")

    # Ensure we have not bottled feature-01 example trees yet.
    bottled = list(ROOT.glob("Packages/*Kit/Sources/*Kit/Examples/F0*"))
    if bottled:
        errors.append(
            "Examples/FNN trees present — PR #2 must stay empty of bottled features: "
            + ", ".join(str(p.relative_to(ROOT)) for p in bottled[:5])
        )

    # Spot-check banned placeholders in Swift app/kit sources.
    for path in ROOT.glob("Apps/**/*.swift"):
        blob = path.read_text(encoding="utf-8").lower()
        if re.search(r"(?<![a-z])com\.example(?![a-z])", blob):
            errors.append(f"{path.relative_to(ROOT)}: banned com.example")

    if errors:
        print("Scaffold validation FAILED:")
        for error in errors:
            print(f"  - {error}")
        return 1

    print(
        f"Scaffold OK: workspace + {len(APPS)} apps + {len(SHARED)} shared "
        f"+ {len(KITS)} kits (Swift 6.2 / iOS 27 / macOS 27)"
    )
    return 0


if __name__ == "__main__":
    sys.exit(main())
