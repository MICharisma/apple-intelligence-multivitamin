#!/usr/bin/env python3
"""Validate the Xcode workspace, shared schemes and bundled resources (safe on Linux — no Apple SDK)."""

from __future__ import annotations

import json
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
            if "SWIFT_VERSION = 6.0" not in text:
                errors.append(f"{pbx.relative_to(ROOT)}: missing SWIFT_VERSION 6.0")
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
        if "swift-tools-version: 6.4" not in text:
            errors.append(f"{manifest.relative_to(ROOT)}: need swift-tools-version 6.4")
        if ".iOS(.v27)" not in text or ".macOS(.v27)" not in text:
            errors.append(f"{manifest.relative_to(ROOT)}: need iOS/macOS v27 platforms")

    entries = json.loads((ROOT / "multivitamin.json").read_text())["examples"]
    skills = {ROOT / e["skill"] for e in entries if "skill" in e}
    if len(skills) != 13 or skills != set(ROOT.glob("Apps/*/Skills.skillsbundle/Skills/*/SKILL.md")):
        errors.append("expected 13 skills, one per chapter 08 lesson")
    for path in skills:
        if not path.exists() or not path.read_text().startswith(f"---\nname: {path.parent.name}\ndescription: "):
            errors.append(f"{path.relative_to(ROOT)}: expected matching name and description")
    for app in APPS:
        project = ROOT / "Apps" / app / f"{app}.xcodeproj"
        if not (project / "project.pbxproj").is_file():
            continue
        pbx = (project / "project.pbxproj").read_text()
        for target in ("Skills.skillsbundle in Resources", f"{app}Kit in Frameworks", "LaunchTests.swift in Sources"):
            if target not in pbx:
                errors.append(f"{app} missing {target}")
        scheme = project / "xcshareddata" / "xcschemes" / f"{app}.xcscheme"
        if not scheme.is_file():
            continue
        xml = scheme.read_text()
        for suffix in ("IntentTests", "Evaluations"):
            if f"{app}{suffix}.xctest" not in xml:
                errors.append(f"{app} scheme missing {suffix}")
        if app == "Honorarium" and "Honorarium.storekit" not in xml:
            errors.append("Honorarium requires a local StoreKit configuration")
    config = json.loads((ROOT / "Apps/Honorarium/Honorarium.storekit").read_text())
    products = config["products"] + [p for g in config["subscriptionGroups"] for p in g["subscriptions"]]
    if (len(products) != 13 or len({p["productID"] for p in products}) != 13
            or config["settings"]["_storefront"] != "PRT"):
        errors.append("expected 13 unique products in the local Portuguese storefront")
    jars = {p["productID"]: p["displayPrice"] for p in products
            if p["type"] == "Consumable" and p["productID"].startswith("lisbon.belem.tip.jar.")}
    if jars != {f"lisbon.belem.tip.jar.{n}": f"{n}.00" for n in (1, 3, 5)}:
        errors.append("Belém needs separate one, three and five euro consumables")

    # Spot-check banned placeholders in Swift app/kit sources.
    for path in ROOT.glob("Apps/**/*.swift"):
        blob = path.read_text(encoding="utf-8").lower()
        if re.search(r"(?<![a-z])com\.example(?![a-z])", blob):
            errors.append(f"{path.relative_to(ROOT)}: banned com.example")

    if errors:
        print("Workspace validation FAILED:")
        for error in errors:
            print(f"  - {error}")
        return 1

    print(
        f"Workspace OK: 13 products + 13 skills + {len(APPS)} apps + {len(SHARED)} shared "
        f"+ {len(KITS)} kits (Swift 6.4 / iOS 27 / macOS 27)"
    )
    return 0


if __name__ == "__main__":
    sys.exit(main())
