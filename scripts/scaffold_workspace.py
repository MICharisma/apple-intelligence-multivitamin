#!/usr/bin/env python3
"""Refresh Xcode projects and schemes only. Never rewrite authored code or package manifests."""
from pathlib import Path
import argparse
import json
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[1]
APPS = ["Honorarium", "Hashpurse", "Chitbook", "Deedmark", "PaintedBench"]


def project(name, *, local_models=False):
    kit = f"{name}Kit"
    identifier = f"studio.micharisma.{name}"
    examples = ROOT / "Packages" / kit / "Sources" / kit / "Examples"
    common = {
        "platform": "iOS",
        "supportedDestinations": ["iOS", "macOS"],
    }
    settings = {
        "SWIFT_VERSION": "6.0",
        "SWIFT_STRICT_CONCURRENCY": "complete",
        "GENERATE_INFOPLIST_FILE": "YES",
        "IPHONEOS_DEPLOYMENT_TARGET": "27.0",
        "MACOSX_DEPLOYMENT_TARGET": "27.0",
        "SUPPORTED_PLATFORMS": "iphoneos iphonesimulator macosx",
        "SDKROOT": "auto",
        "SUPPORTS_MACCATALYST": "NO",
        "TARGETED_DEVICE_FAMILY": "1,2",
        "CURRENT_PROJECT_VERSION": "1",
        "MARKETING_VERSION": "1.0",
    }
    sources = [
        f"{name}App.swift",
        "Assets.xcassets",
        {"path": "Skills.skillsbundle", "type": "file", "buildPhase": "resources"},
    ]
    run = {"config": "Debug"}
    if name == "Honorarium":
        sources.append({"path": "Honorarium.storekit", "buildPhase": "none"})
        run["storeKitConfiguration"] = "Honorarium.storekit"
    targets = {
        name: {
            **common, "type": "application", "sources": sources,
            "dependencies": [{"package": kit}],
            "settings": {"base": {
                "SDKROOT": "auto",
                "PRODUCT_BUNDLE_IDENTIFIER": identifier,
                "INFOPLIST_KEY_CFBundleDisplayName": "Painted Bench" if name == "PaintedBench" else name,
                "INFOPLIST_KEY_LSApplicationCategoryType": "public.app-category.developer-tools",
                "INFOPLIST_KEY_UILaunchScreen_Generation[sdk=iphone*]": "YES",
                "INFOPLIST_KEY_UIApplicationSceneManifest_Generation[sdk=iphone*]": "YES",
                "INFOPLIST_KEY_UISupportedInterfaceOrientations[sdk=iphone*]":
                    "UIInterfaceOrientationPortrait UIInterfaceOrientationPortraitUpsideDown "
                    "UIInterfaceOrientationLandscapeLeft UIInterfaceOrientationLandscapeRight",
                "ASSETCATALOG_COMPILER_APPICON_NAME": "AppIcon",
                "ASSETCATALOG_COMPILER_GLOBAL_ACCENT_COLOR_NAME": "AccentColor",
                "ENABLE_HARDENED_RUNTIME": "YES",
                "CODE_SIGN_ENTITLEMENTS": "$(MULTIVITAMIN_PCC_ENTITLEMENTS)",
                "SWIFT_EMIT_LOC_STRINGS": "YES",
            }},
        }
    }
    packages = {kit: {"path": f"../../Packages/{kit}"}}
    if local_models and name in {"Hashpurse", "PaintedBench"}:
        packages["LocalModels"] = {"path": "../../Optional/LocalModels"}
        targets[name]["dependencies"].append({"package": "LocalModels"})
        for resource in ("WorkshopMLX", "WorkshopCoreAI"):
            if (ROOT / "Optional" / "Resources" / resource).is_dir():
                sources.append({"path": "../../Optional/Resources/" + resource, "type": "folder",
                                "buildPhase": "resources"})
    tests = []
    for folder, suffix, kind, flag in [
        ("F09", "IntentTests", "bundle.ui-testing", "INTENT_TESTS"),
        ("F17", "Evaluations", "bundle.unit-test", "EVALUATION_TESTS"),
    ]:
        paths = ["../../" + str(p.relative_to(ROOT)) for p in sorted((examples / folder).glob("*/*.swift"))]
        if kind == "bundle.ui-testing":
            paths.append("../../Tests/AppIntentsScaffolding/LaunchTests.swift")
        if suffix == "Evaluations" and name == "PaintedBench":
            paths.append("../../Tests/PosterBatch.swift")
        if not paths:
            continue
        target = name + suffix
        tests.append(target)
        targets[target] = {
            **common, "type": kind,
            "sources": paths,
            "dependencies": [{"target": name}] if kind == "bundle.ui-testing" else [],
            "settings": {"base": {
                "SDKROOT": "auto",
                "PRODUCT_BUNDLE_IDENTIFIER": f"{identifier}.{suffix}",
                "SWIFT_ACTIVE_COMPILATION_CONDITIONS": f"$(inherited) {flag}",
                "GENERATE_INFOPLIST_FILE": "YES",
            }},
        }
    if name == "Honorarium":
        target = "HonorariumStoreTests"
        tests.append(target)
        targets[target] = {
            **common, "type": "bundle.unit-test",
            "dependencies": [{"target": name}],
            "sources": [
                "../../Tests/StoreTests.swift",
                {"path": "Honorarium.storekit", "buildPhase": "resources"},
            ],
            "settings": {"base": {
                "PRODUCT_BUNDLE_IDENTIFIER": f"{identifier}.StoreTests",
                "TEST_HOST[sdk=macosx*]": "$(BUILT_PRODUCTS_DIR)/Honorarium.app/Contents/MacOS/Honorarium",
                "SDKROOT": "auto",
            }},
        }
    return {
        "name": name,
        "options": {"xcodeVersion": "27.0", "createIntermediateGroups": True},
        "packages": packages,
        "settings": {"base": settings},
        "targets": targets,
        "schemes": {name: {
            "build": {"targets": {name: "all", **{test: ["test"] for test in tests}}},
            "run": run,
            "test": {"targets": tests, "gatherCoverageData": False},
        }},
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--local-models", action="store_true",
                        help="Add the optional MLX and Core AI adapters and local resource folders")
    args = parser.parse_args()
    for name in APPS:
        folder = ROOT / "Apps" / name
        with tempfile.NamedTemporaryFile(mode="w", suffix=".json", dir=folder) as spec:
            json.dump(project(name, local_models=args.local_models), spec)
            spec.flush()
            subprocess.run(["xcodegen", "generate", "--quiet", "--no-env", "--spec", spec.name],
                           cwd=folder, check=True)
        print(f"Generated {name} and its test targets")


if __name__ == "__main__":
    main()
