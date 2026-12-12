#!/usr/bin/env python3
"""Generate the empty AppleIntelligenceMultivitamin Xcode workspace scaffold.

Safe to re-run: overwrites generated project/package files with the same layout.
Does not bottle Multivitamin examples (no features/*/NN-… scenario code).
"""

from __future__ import annotations

import hashlib
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]

APPS = [
    {
        "name": "Honorarium",
        "kit": "HonorariumKit",
        "bundle": "studio.micharisma.Honorarium",
        "tagline": "StoreKit tips, tiers, unlock packs, entitlements",
    },
    {
        "name": "Hashpurse",
        "kit": "HashpurseKit",
        "bundle": "studio.micharisma.Hashpurse",
        "tagline": "Simulated multi-chain bounties, splits, and payouts",
    },
    {
        "name": "Chitbook",
        "kit": "ChitbookKit",
        "bundle": "studio.micharisma.Chitbook",
        "tagline": "Internal ledger: credits, IOUs, simple settlements",
    },
    {
        "name": "Deedmark",
        "kit": "DeedmarkKit",
        "bundle": "studio.micharisma.Deedmark",
        "tagline": "Certificates as rewards, backed by evidenced deeds",
    },
    {
        "name": "PaintedBench",
        "kit": "PaintedBenchKit",
        "bundle": "studio.micharisma.PaintedBench",
        "display": "Painted Bench",
        "tagline": "Identify and evaluate remarkable art and concepts",
    },
]

SHARED_PACKAGES = ["MultivitaminCatalog", "MultivitaminSupport"]

KIT_SUBDIRS = [
    "Domain",
    "Intents",
    "Entities",
    "Skills",
    "FoundationModels",
    "Examples",
]

MEGA_APP_PROPERTY = {
    "Honorarium": "honorarium",
    "Hashpurse": "hashpurse",
    "Chitbook": "chitbook",
    "Deedmark": "deedmark",
    "PaintedBench": "paintedBench",
}


def uid(seed: str) -> str:
    """Stable 24-hex Xcode-style identifier derived from a seed string."""
    return hashlib.sha1(seed.encode("utf-8")).hexdigest().upper()[:24]


def write(path: Path, contents: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    if not contents.endswith("\n"):
        contents += "\n"
    path.write_text(contents, encoding="utf-8")


def write_shared_package_swift(name: str) -> None:
    write(
        ROOT / "Packages" / name / "Package.swift",
        f"""// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "{name}",
    platforms: [
        .iOS(.v27),
        .macOS(.v27),
    ],
    products: [
        .library(name: "{name}", targets: ["{name}"]),
    ],
    targets: [
        .target(
            name: "{name}"
        ),
        .testTarget(
            name: "{name}Tests",
            dependencies: ["{name}"]
        ),
    ]
)
""",
    )


def write_kit_package_swift(kit: str) -> None:
    write(
        ROOT / "Packages" / kit / "Package.swift",
        f"""// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "{kit}",
    platforms: [
        .iOS(.v27),
        .macOS(.v27),
    ],
    products: [
        .library(name: "{kit}", targets: ["{kit}"]),
    ],
    dependencies: [
        .package(path: "../MultivitaminCatalog"),
        .package(path: "../MultivitaminSupport"),
    ],
    targets: [
        .target(
            name: "{kit}",
            dependencies: [
                .product(name: "MultivitaminCatalog", package: "MultivitaminCatalog"),
                .product(name: "MultivitaminSupport", package: "MultivitaminSupport"),
            ]
        ),
        .testTarget(
            name: "{kit}Tests",
            dependencies: ["{kit}"]
        ),
    ]
)
""",
    )


def write_catalog_sources() -> None:
    write(
        ROOT / "Packages/MultivitaminCatalog/Sources/MultivitaminCatalog/MegaAppID.swift",
        """import Foundation

/// Stable mega-app identifiers used by the Multivitamin catalog and HOST pointers.
public struct MegaAppID: RawRepresentable, Hashable, Sendable, Codable {
    public let rawValue: String

    public init(rawValue: String) {
        self.rawValue = rawValue
    }

    public static let honorarium = MegaAppID(rawValue: "honorarium")
    public static let hashpurse = MegaAppID(rawValue: "hashpurse")
    public static let chitbook = MegaAppID(rawValue: "chitbook")
    public static let deedmark = MegaAppID(rawValue: "deedmark")
    public static let paintedBench = MegaAppID(rawValue: "painted-bench")

    public static let all: [MegaAppID] = [
        .honorarium, .hashpurse, .chitbook, .deedmark, .paintedBench,
    ]
}

/// Scaffold anchor for shared catalog / transfer DTO types (filled as features bottle).
public enum MultivitaminCatalogAnchor {
    public static let theme = "compensation"
    public static let repo = "MICharisma/apple-intelligence-multivitamin"
}
""",
    )
    write(
        ROOT
        / "Packages/MultivitaminCatalog/Tests/MultivitaminCatalogTests/MultivitaminCatalogTests.swift",
        """import Testing
@testable import MultivitaminCatalog

@Test func megaAppIDsMatchCatalogContract() {
    #expect(MegaAppID.all.map(\\.rawValue) == [
        "honorarium",
        "hashpurse",
        "chitbook",
        "deedmark",
        "painted-bench",
    ])
    #expect(MultivitaminCatalogAnchor.theme == "compensation")
}
""",
    )


def write_support_sources() -> None:
    write(
        ROOT
        / "Packages/MultivitaminSupport/Sources/MultivitaminSupport/ScaffoldRootView.swift",
        """import SwiftUI

/// Minimal shared shell used by empty mega-app targets before feature bottling.
public struct ScaffoldRootView: View {
    public let appName: String
    public let tagline: String

    public init(appName: String, tagline: String) {
        self.appName = appName
        self.tagline = tagline
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(appName)
                .font(.largeTitle.weight(.semibold))
            Text(tagline)
                .font(.body)
                .foregroundStyle(.secondary)
            Text("Empty Multivitamin scaffold — no examples bottled yet.")
                .font(.footnote)
                .foregroundStyle(.tertiary)
        }
        .padding(24)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
    }
}
""",
    )
    write(
        ROOT
        / "Packages/MultivitaminSupport/Tests/MultivitaminSupportTests/MultivitaminSupportTests.swift",
        """import Testing
@testable import MultivitaminSupport

@Test func scaffoldRootViewStoresIdentity() {
    let view = ScaffoldRootView(appName: "Honorarium", tagline: "tips")
    #expect(view.appName == "Honorarium")
    #expect(view.tagline == "tips")
}
""",
    )


def write_kit_sources(kit: str, app_name: str, display: str) -> None:
    sources = ROOT / "Packages" / kit / "Sources" / kit
    prop = MEGA_APP_PROPERTY[app_name]
    write(
        sources / f"{kit}.swift",
        f"""import Foundation
import MultivitaminCatalog

/// Public anchor for the {display} kit. Feature examples land under `Examples/FNN/…`.
public enum {kit} {{
    public static let megaApp: MegaAppID = .{prop}
    public static let displayName = "{display}"
}}
""",
    )
    for sub in KIT_SUBDIRS:
        write(sources / sub / ".gitkeep", "")
    write(
        sources / "Examples" / "README.md",
        f"""# {kit} Examples

Bottled Multivitamin scenarios land here as `FNN/Eaton…/` folders matching
`multivitamin.json` `kitPath` values. PR #2 leaves this tree empty on purpose.
""",
    )
    write(
        ROOT / "Packages" / kit / "Tests" / f"{kit}Tests" / f"{kit}Tests.swift",
        f"""import Testing
@testable import {kit}
import MultivitaminCatalog

@Test func kitAnchorsExpectedMegaApp() {{
    #expect({kit}.megaApp == MegaAppID.{prop})
    #expect({kit}.displayName == "{display}")
}}
""",
    )


def write_app_sources(app: dict) -> None:
    name = app["name"]
    kit = app["kit"]
    tagline = app["tagline"]
    app_dir = ROOT / "Apps" / name
    write(
        app_dir / f"{name}App.swift",
        f"""import SwiftUI
import {kit}
import MultivitaminCatalog
import MultivitaminSupport

@main
struct {name}App: App {{
    private let hostMegaApp: MegaAppID = {kit}.megaApp

    var body: some Scene {{
        WindowGroup {{
            ScaffoldRootView(
                appName: {kit}.displayName,
                tagline: "{tagline}"
            )
            .accessibilityIdentifier(hostMegaApp.rawValue)
        }}
    }}
}}
""",
    )
    write(
        app_dir / "Assets.xcassets" / "Contents.json",
        """{
  "info" : {
    "author" : "xcode",
    "version" : 1
  }
}
""",
    )
    write(
        app_dir / "Assets.xcassets" / "AccentColor.colorset" / "Contents.json",
        """{
  "colors" : [
    {
      "idiom" : "universal"
    }
  ],
  "info" : {
    "author" : "xcode",
    "version" : 1
  }
}
""",
    )
    write(
        app_dir / "Assets.xcassets" / "AppIcon.appiconset" / "Contents.json",
        """{
  "images" : [
    {
      "idiom" : "universal",
      "platform" : "ios",
      "size" : "1024x1024"
    },
    {
      "idiom" : "mac",
      "scale" : "1x",
      "size" : "16x16"
    },
    {
      "idiom" : "mac",
      "scale" : "2x",
      "size" : "16x16"
    },
    {
      "idiom" : "mac",
      "scale" : "1x",
      "size" : "32x32"
    },
    {
      "idiom" : "mac",
      "scale" : "2x",
      "size" : "32x32"
    },
    {
      "idiom" : "mac",
      "scale" : "1x",
      "size" : "128x128"
    },
    {
      "idiom" : "mac",
      "scale" : "2x",
      "size" : "128x128"
    },
    {
      "idiom" : "mac",
      "scale" : "1x",
      "size" : "256x256"
    },
    {
      "idiom" : "mac",
      "scale" : "2x",
      "size" : "256x256"
    },
    {
      "idiom" : "mac",
      "scale" : "1x",
      "size" : "512x512"
    },
    {
      "idiom" : "mac",
      "scale" : "2x",
      "size" : "512x512"
    }
  ],
  "info" : {
    "author" : "xcode",
    "version" : 1
  }
}
""",
    )


def write_xcodeproj(app: dict) -> None:
    name = app["name"]
    kit = app["kit"]
    bundle = app["bundle"]
    display = app.get("display", name)
    project_dir = ROOT / "Apps" / name / f"{name}.xcodeproj"

    project_id = uid(f"project:{name}")
    target_id = uid(f"target:{name}")
    sources_phase = uid(f"sources:{name}")
    resources_phase = uid(f"resources:{name}")
    frameworks_phase = uid(f"frameworks:{name}")
    app_file_ref = uid(f"file:{name}App.swift")
    assets_file_ref = uid(f"file:{name}:Assets")
    app_build_file = uid(f"build:{name}App.swift")
    assets_build_file = uid(f"build:{name}:Assets")
    products_group = uid(f"group:{name}:Products")
    main_group = uid(f"group:{name}:main")
    app_group = uid(f"group:{name}:app")
    packages_group = uid(f"group:{name}:packages")
    product_ref = uid(f"product:{name}.app")
    config_list_project = uid(f"cfglist:project:{name}")
    config_list_target = uid(f"cfglist:target:{name}")
    config_project_debug = uid(f"cfg:project:debug:{name}")
    config_project_release = uid(f"cfg:project:release:{name}")
    config_target_debug = uid(f"cfg:target:debug:{name}")
    config_target_release = uid(f"cfg:target:release:{name}")

    pkg_catalog = uid(f"pkgref:{name}:MultivitaminCatalog")
    pkg_support = uid(f"pkgref:{name}:MultivitaminSupport")
    pkg_kit = uid(f"pkgref:{name}:{kit}")
    prod_catalog_build = uid(f"prodbuild:{name}:MultivitaminCatalog")
    prod_support_build = uid(f"prodbuild:{name}:MultivitaminSupport")
    prod_kit_build = uid(f"prodbuild:{name}:{kit}")
    prod_catalog_ref = uid(f"productref:{name}:MultivitaminCatalog")
    prod_support_ref = uid(f"productref:{name}:MultivitaminSupport")
    prod_kit_ref = uid(f"productref:{name}:{kit}")

    pbx = f"""// !$*UTF8*$!
{{
	archiveVersion = 1;
	classes = {{
	}};
	objectVersion = 56;
	objects = {{

/* Begin PBXBuildFile section */
		{app_build_file} /* {name}App.swift in Sources */ = {{isa = PBXBuildFile; fileRef = {app_file_ref} /* {name}App.swift */; }};
		{assets_build_file} /* Assets.xcassets in Resources */ = {{isa = PBXBuildFile; fileRef = {assets_file_ref} /* Assets.xcassets */; }};
		{prod_catalog_build} /* MultivitaminCatalog in Frameworks */ = {{isa = PBXBuildFile; productRef = {prod_catalog_ref} /* MultivitaminCatalog */; }};
		{prod_support_build} /* MultivitaminSupport in Frameworks */ = {{isa = PBXBuildFile; productRef = {prod_support_ref} /* MultivitaminSupport */; }};
		{prod_kit_build} /* {kit} in Frameworks */ = {{isa = PBXBuildFile; productRef = {prod_kit_ref} /* {kit} */; }};
/* End PBXBuildFile section */

/* Begin PBXFileReference section */
		{app_file_ref} /* {name}App.swift */ = {{isa = PBXFileReference; lastKnownFileType = sourcecode.swift; path = {name}App.swift; sourceTree = "<group>"; }};
		{assets_file_ref} /* Assets.xcassets */ = {{isa = PBXFileReference; lastKnownFileType = folder.assetcatalog; path = Assets.xcassets; sourceTree = "<group>"; }};
		{product_ref} /* {name}.app */ = {{isa = PBXFileReference; explicitFileType = wrapper.application; includeInIndex = 0; path = {name}.app; sourceTree = BUILT_PRODUCTS_DIR; }};
/* End PBXFileReference section */

/* Begin PBXFrameworksBuildPhase section */
		{frameworks_phase} /* Frameworks */ = {{
			isa = PBXFrameworksBuildPhase;
			buildActionMask = 2147483647;
			files = (
				{prod_kit_build} /* {kit} in Frameworks */,
				{prod_catalog_build} /* MultivitaminCatalog in Frameworks */,
				{prod_support_build} /* MultivitaminSupport in Frameworks */,
			);
			runOnlyForDeploymentPostprocessing = 0;
		}};
/* End PBXFrameworksBuildPhase section */

/* Begin PBXGroup section */
		{main_group} = {{
			isa = PBXGroup;
			children = (
				{app_group} /* {name} */,
				{packages_group} /* Packages */,
				{products_group} /* Products */,
			);
			sourceTree = "<group>";
		}};
		{app_group} /* {name} */ = {{
			isa = PBXGroup;
			children = (
				{app_file_ref} /* {name}App.swift */,
				{assets_file_ref} /* Assets.xcassets */,
			);
			name = {name};
			sourceTree = "<group>";
		}};
		{packages_group} /* Packages */ = {{
			isa = PBXGroup;
			children = (
			);
			name = Packages;
			sourceTree = "<group>";
		}};
		{products_group} /* Products */ = {{
			isa = PBXGroup;
			children = (
				{product_ref} /* {name}.app */,
			);
			name = Products;
			sourceTree = "<group>";
		}};
/* End PBXGroup section */

/* Begin PBXNativeTarget section */
		{target_id} /* {name} */ = {{
			isa = PBXNativeTarget;
			buildConfigurationList = {config_list_target} /* Build configuration list for PBXNativeTarget "{name}" */;
			buildPhases = (
				{sources_phase} /* Sources */,
				{frameworks_phase} /* Frameworks */,
				{resources_phase} /* Resources */,
			);
			buildRules = (
			);
			dependencies = (
			);
			name = {name};
			packageProductDependencies = (
				{prod_kit_ref} /* {kit} */,
				{prod_catalog_ref} /* MultivitaminCatalog */,
				{prod_support_ref} /* MultivitaminSupport */,
			);
			productName = {name};
			productReference = {product_ref} /* {name}.app */;
			productType = "com.apple.product-type.application";
		}};
/* End PBXNativeTarget section */

/* Begin PBXProject section */
		{project_id} /* Project object */ = {{
			isa = PBXProject;
			attributes = {{
				BuildIndependentTargetsInParallel = 1;
				LastSwiftUpdateCheck = 2700;
				LastUpgradeCheck = 2700;
				TargetAttributes = {{
					{target_id} = {{
						CreatedOnToolsVersion = 27.0;
					}};
				}};
			}};
			buildConfigurationList = {config_list_project} /* Build configuration list for PBXProject "{name}" */;
			compatibilityVersion = "Xcode 15.0";
			developmentRegion = en;
			hasScannedForEncodings = 0;
			knownRegions = (
				en,
				Base,
			);
			mainGroup = {main_group};
			packageReferences = (
				{pkg_kit} /* XCLocalSwiftPackageReference "../../Packages/{kit}" */,
				{pkg_catalog} /* XCLocalSwiftPackageReference "../../Packages/MultivitaminCatalog" */,
				{pkg_support} /* XCLocalSwiftPackageReference "../../Packages/MultivitaminSupport" */,
			);
			productRefGroup = {products_group} /* Products */;
			projectDirPath = "";
			projectRoot = "";
			targets = (
				{target_id} /* {name} */,
			);
		}};
/* End PBXProject section */

/* Begin PBXResourcesBuildPhase section */
		{resources_phase} /* Resources */ = {{
			isa = PBXResourcesBuildPhase;
			buildActionMask = 2147483647;
			files = (
				{assets_build_file} /* Assets.xcassets in Resources */,
			);
			runOnlyForDeploymentPostprocessing = 0;
		}};
/* End PBXResourcesBuildPhase section */

/* Begin PBXSourcesBuildPhase section */
		{sources_phase} /* Sources */ = {{
			isa = PBXSourcesBuildPhase;
			buildActionMask = 2147483647;
			files = (
				{app_build_file} /* {name}App.swift in Sources */,
			);
			runOnlyForDeploymentPostprocessing = 0;
		}};
/* End PBXSourcesBuildPhase section */

/* Begin XCBuildConfiguration section */
		{config_project_debug} /* Debug */ = {{
			isa = XCBuildConfiguration;
			buildSettings = {{
				ALWAYS_SEARCH_USER_PATHS = NO;
				CLANG_ENABLE_MODULES = YES;
				COPY_PHASE_STRIP = NO;
				DEBUG_INFORMATION_FORMAT = dwarf;
				ENABLE_TESTABILITY = YES;
				GCC_DYNAMIC_NO_PIC = NO;
				IPHONEOS_DEPLOYMENT_TARGET = 27.0;
				MACOSX_DEPLOYMENT_TARGET = 27.0;
				ONLY_ACTIVE_ARCH = YES;
				SDKROOT = auto;
				SUPPORTED_PLATFORMS = "iphoneos iphonesimulator macosx";
				SWIFT_ACTIVE_COMPILATION_CONDITIONS = "DEBUG $(inherited)";
				SWIFT_OPTIMIZATION_LEVEL = "-Onone";
				SWIFT_STRICT_CONCURRENCY = complete;
				SWIFT_VERSION = 6.2;
			}};
			name = Debug;
		}};
		{config_project_release} /* Release */ = {{
			isa = XCBuildConfiguration;
			buildSettings = {{
				ALWAYS_SEARCH_USER_PATHS = NO;
				CLANG_ENABLE_MODULES = YES;
				COPY_PHASE_STRIP = NO;
				DEBUG_INFORMATION_FORMAT = "dwarf-with-dsym";
				IPHONEOS_DEPLOYMENT_TARGET = 27.0;
				MACOSX_DEPLOYMENT_TARGET = 27.0;
				SDKROOT = auto;
				SUPPORTED_PLATFORMS = "iphoneos iphonesimulator macosx";
				SWIFT_STRICT_CONCURRENCY = complete;
				SWIFT_VERSION = 6.2;
			}};
			name = Release;
		}};
		{config_target_debug} /* Debug */ = {{
			isa = XCBuildConfiguration;
			buildSettings = {{
				ASSETCATALOG_COMPILER_APPICON_NAME = AppIcon;
				ASSETCATALOG_COMPILER_GLOBAL_ACCENT_COLOR_NAME = AccentColor;
				CODE_SIGN_STYLE = Automatic;
				CURRENT_PROJECT_VERSION = 1;
				ENABLE_HARDENED_RUNTIME = YES;
				ENABLE_PREVIEWS = YES;
				GENERATE_INFOPLIST_FILE = YES;
				INFOPLIST_KEY_CFBundleDisplayName = "{display}";
				INFOPLIST_KEY_LSApplicationCategoryType = "public.app-category.developer-tools";
				LD_RUNPATH_SEARCH_PATHS = (
					"$(inherited)",
					"@executable_path/Frameworks",
				);
				"LD_RUNPATH_SEARCH_PATHS[sdk=macosx*]" = (
					"$(inherited)",
					"@executable_path/../Frameworks",
				);
				MARKETING_VERSION = 0.1.0;
				PRODUCT_BUNDLE_IDENTIFIER = {bundle};
				PRODUCT_NAME = "$(TARGET_NAME)";
				SDKROOT = auto;
				SUPPORTED_PLATFORMS = "iphoneos iphonesimulator macosx";
				SUPPORTS_MACCATALYST = NO;
				SWIFT_EMIT_LOC_STRINGS = YES;
				SWIFT_STRICT_CONCURRENCY = complete;
				SWIFT_VERSION = 6.2;
				TARGETED_DEVICE_FAMILY = "1,2";
			}};
			name = Debug;
		}};
		{config_target_release} /* Release */ = {{
			isa = XCBuildConfiguration;
			buildSettings = {{
				ASSETCATALOG_COMPILER_APPICON_NAME = AppIcon;
				ASSETCATALOG_COMPILER_GLOBAL_ACCENT_COLOR_NAME = AccentColor;
				CODE_SIGN_STYLE = Automatic;
				CURRENT_PROJECT_VERSION = 1;
				ENABLE_HARDENED_RUNTIME = YES;
				ENABLE_PREVIEWS = YES;
				GENERATE_INFOPLIST_FILE = YES;
				INFOPLIST_KEY_CFBundleDisplayName = "{display}";
				INFOPLIST_KEY_LSApplicationCategoryType = "public.app-category.developer-tools";
				LD_RUNPATH_SEARCH_PATHS = (
					"$(inherited)",
					"@executable_path/Frameworks",
				);
				"LD_RUNPATH_SEARCH_PATHS[sdk=macosx*]" = (
					"$(inherited)",
					"@executable_path/../Frameworks",
				);
				MARKETING_VERSION = 0.1.0;
				PRODUCT_BUNDLE_IDENTIFIER = {bundle};
				PRODUCT_NAME = "$(TARGET_NAME)";
				SDKROOT = auto;
				SUPPORTED_PLATFORMS = "iphoneos iphonesimulator macosx";
				SUPPORTS_MACCATALYST = NO;
				SWIFT_EMIT_LOC_STRINGS = YES;
				SWIFT_STRICT_CONCURRENCY = complete;
				SWIFT_VERSION = 6.2;
				TARGETED_DEVICE_FAMILY = "1,2";
			}};
			name = Release;
		}};
/* End XCBuildConfiguration section */

/* Begin XCConfigurationList section */
		{config_list_project} /* Build configuration list for PBXProject "{name}" */ = {{
			isa = XCConfigurationList;
			buildConfigurations = (
				{config_project_debug} /* Debug */,
				{config_project_release} /* Release */,
			);
			defaultConfigurationIsVisible = 0;
			defaultConfigurationName = Release;
		}};
		{config_list_target} /* Build configuration list for PBXNativeTarget "{name}" */ = {{
			isa = XCConfigurationList;
			buildConfigurations = (
				{config_target_debug} /* Debug */,
				{config_target_release} /* Release */,
			);
			defaultConfigurationIsVisible = 0;
			defaultConfigurationName = Release;
		}};
/* End XCConfigurationList section */

/* Begin XCLocalSwiftPackageReference section */
		{pkg_kit} /* XCLocalSwiftPackageReference "../../Packages/{kit}" */ = {{
			isa = XCLocalSwiftPackageReference;
			relativePath = ../../Packages/{kit};
		}};
		{pkg_catalog} /* XCLocalSwiftPackageReference "../../Packages/MultivitaminCatalog" */ = {{
			isa = XCLocalSwiftPackageReference;
			relativePath = ../../Packages/MultivitaminCatalog;
		}};
		{pkg_support} /* XCLocalSwiftPackageReference "../../Packages/MultivitaminSupport" */ = {{
			isa = XCLocalSwiftPackageReference;
			relativePath = ../../Packages/MultivitaminSupport;
		}};
/* End XCLocalSwiftPackageReference section */

/* Begin XCSwiftPackageProductDependency section */
		{prod_kit_ref} /* {kit} */ = {{
			isa = XCSwiftPackageProductDependency;
			package = {pkg_kit} /* XCLocalSwiftPackageReference "../../Packages/{kit}" */;
			productName = {kit};
		}};
		{prod_catalog_ref} /* MultivitaminCatalog */ = {{
			isa = XCSwiftPackageProductDependency;
			package = {pkg_catalog} /* XCLocalSwiftPackageReference "../../Packages/MultivitaminCatalog" */;
			productName = MultivitaminCatalog;
		}};
		{prod_support_ref} /* MultivitaminSupport */ = {{
			isa = XCSwiftPackageProductDependency;
			package = {pkg_support} /* XCLocalSwiftPackageReference "../../Packages/MultivitaminSupport" */;
			productName = MultivitaminSupport;
		}};
/* End XCSwiftPackageProductDependency section */
	}};
	rootObject = {project_id} /* Project object */;
}}
"""
    write(project_dir / "project.pbxproj", pbx)

    write(
        project_dir / "project.xcworkspace" / "contents.xcworkspacedata",
        """<?xml version="1.0" encoding="UTF-8"?>
<Workspace
   version = "1.0">
   <FileRef
      location = "self:">
   </FileRef>
</Workspace>
""",
    )

    write(
        project_dir / "xcshareddata" / "xcschemes" / f"{name}.xcscheme",
        f"""<?xml version="1.0" encoding="UTF-8"?>
<Scheme
   LastUpgradeVersion = "2700"
   version = "1.7">
   <BuildAction
      parallelizeBuildables = "YES"
      buildImplicitDependencies = "YES">
      <BuildActionEntries>
         <BuildActionEntry
            buildForTesting = "YES"
            buildForRunning = "YES"
            buildForProfiling = "YES"
            buildForArchiving = "YES"
            buildForAnalyzing = "YES">
            <BuildableReference
               BuildableIdentifier = "primary"
               BlueprintIdentifier = "{target_id}"
               BuildableName = "{name}.app"
               BlueprintName = "{name}"
               ReferencedContainer = "container:{name}.xcodeproj">
            </BuildableReference>
         </BuildActionEntry>
      </BuildActionEntries>
   </BuildAction>
   <TestAction
      buildConfiguration = "Debug"
      selectedDebuggerIdentifier = "Xcode.DebuggerFoundation.Debugger.LLDB"
      selectedLauncherIdentifier = "Xcode.DebuggerFoundation.Launcher.LLDB"
      shouldUseLaunchSchemeArgsEnv = "YES"
      shouldAutocreateTestPlan = "YES">
   </TestAction>
   <LaunchAction
      buildConfiguration = "Debug"
      selectedDebuggerIdentifier = "Xcode.DebuggerFoundation.Debugger.LLDB"
      selectedLauncherIdentifier = "Xcode.DebuggerFoundation.Launcher.LLDB"
      launchStyle = "0"
      useCustomWorkingDirectory = "NO"
      ignoresPersistentStateOnLaunch = "NO"
      debugDocumentVersioning = "YES"
      debugServiceExtension = "internal"
      allowLocationSimulation = "YES">
      <BuildableProductRunnable
         runnableDebuggingMode = "0">
         <BuildableReference
            BuildableIdentifier = "primary"
            BlueprintIdentifier = "{target_id}"
            BuildableName = "{name}.app"
            BlueprintName = "{name}"
            ReferencedContainer = "container:{name}.xcodeproj">
         </BuildableReference>
      </BuildableProductRunnable>
   </LaunchAction>
   <ProfileAction
      buildConfiguration = "Release"
      shouldUseLaunchSchemeArgsEnv = "YES"
      savedToolIdentifier = ""
      useCustomWorkingDirectory = "NO"
      debugDocumentVersioning = "YES">
      <BuildableProductRunnable
         runnableDebuggingMode = "0">
         <BuildableReference
            BuildableIdentifier = "primary"
            BlueprintIdentifier = "{target_id}"
            BuildableName = "{name}.app"
            BlueprintName = "{name}"
            ReferencedContainer = "container:{name}.xcodeproj">
         </BuildableReference>
      </BuildableProductRunnable>
   </ProfileAction>
   <AnalyzeAction
      buildConfiguration = "Debug">
   </AnalyzeAction>
   <ArchiveAction
      buildConfiguration = "Release"
      revealArchiveInOrganizer = "YES">
   </ArchiveAction>
</Scheme>
""",
    )


def write_workspace() -> None:
    refs: list[str] = []
    for app in APPS:
        refs.append(
            f"""   <FileRef
      location = "group:Apps/{app["name"]}/{app["name"]}.xcodeproj">
   </FileRef>"""
        )
    for pkg in SHARED_PACKAGES + [a["kit"] for a in APPS]:
        refs.append(
            f"""   <FileRef
      location = "group:Packages/{pkg}">
   </FileRef>"""
        )
    body = "\n".join(refs)
    write(
        ROOT / "AppleIntelligenceMultivitamin.xcworkspace" / "contents.xcworkspacedata",
        f"""<?xml version="1.0" encoding="UTF-8"?>
<Workspace
   version = "1.0">
{body}
</Workspace>
""",
    )
    write(
        ROOT
        / "AppleIntelligenceMultivitamin.xcworkspace"
        / "xcshareddata"
        / "WorkspaceSettings.xcsettings",
        """<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
	<key>IDEWorkspaceSharedSettings_AutocreateContextsIfNeeded</key>
	<false/>
</dict>
</plist>
""",
    )


def write_readmes() -> None:
    write(
        ROOT / "Apps/README.md",
        """# Apps

Five multiplatform (iOS 27 + macOS 27) app targets live here:

| Directory | Scheme | Bundle ID | Kit |
| --- | --- | --- | --- |
| `Honorarium/` | `Honorarium` | `studio.micharisma.Honorarium` | `HonorariumKit` |
| `Hashpurse/` | `Hashpurse` | `studio.micharisma.Hashpurse` | `HashpurseKit` |
| `Chitbook/` | `Chitbook` | `studio.micharisma.Chitbook` | `ChitbookKit` |
| `Deedmark/` | `Deedmark` | `studio.micharisma.Deedmark` | `DeedmarkKit` |
| `PaintedBench/` | `PaintedBench` | `studio.micharisma.PaintedBench` | `PaintedBenchKit` |

Open the root workspace:

```sh
open AppleIntelligenceMultivitamin.xcworkspace
```

Each app is a thin SwiftUI shell that imports its `*Kit`, `MultivitaminCatalog`,
and `MultivitaminSupport`. Example bottling belongs in the kits, not here.
""",
    )
    write(
        ROOT / "Packages/README.md",
        """# Packages

Local Swift packages referenced by `AppleIntelligenceMultivitamin.xcworkspace`:

| Package | Role |
| --- | --- |
| `MultivitaminCatalog` | Shared index types + cross-app transfer DTOs |
| `MultivitaminSupport` | Tiny shared SwiftUI / verification helpers |
| `HonorariumKit` | Honorarium domain, intents, entities, examples |
| `HashpurseKit` | Hashpurse domain, intents, entities, examples |
| `ChitbookKit` | Chitbook domain, intents, entities, examples |
| `DeedmarkKit` | Deedmark domain, intents, entities, examples |
| `PaintedBenchKit` | Painted Bench domain, intents, entities, examples |

Kits depend on `MultivitaminCatalog` and `MultivitaminSupport` only — **never**
on each other. Bottled scenarios land under
`Packages/<Kit>/Sources/<Kit>/Examples/FNN/…` with a `HOST.md` pointer from
`features/…`.
""",
    )


def main() -> None:
    for name in SHARED_PACKAGES:
        write_shared_package_swift(name)
    write_catalog_sources()
    write_support_sources()

    for app in APPS:
        display = app.get("display", app["name"])
        write_kit_package_swift(app["kit"])
        write_kit_sources(app["kit"], app["name"], display)
        write_app_sources(app)
        write_xcodeproj(app)

    write_workspace()
    write_readmes()
    print(
        "Scaffold written under Apps/, Packages/, and "
        "AppleIntelligenceMultivitamin.xcworkspace"
    )


if __name__ == "__main__":
    main()
