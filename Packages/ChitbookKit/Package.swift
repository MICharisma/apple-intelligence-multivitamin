// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "ChitbookKit",
    platforms: [
        .iOS(.v27),
        .macOS(.v27),
    ],
    products: [
        .library(name: "ChitbookKit", targets: ["ChitbookKit"]),
    ],
    dependencies: [
        .package(path: "../MultivitaminCatalog"),
        .package(path: "../MultivitaminSupport"),
    ],
    targets: [
        .target(
            name: "ChitbookKit",
            dependencies: [
                .product(name: "MultivitaminCatalog", package: "MultivitaminCatalog"),
                .product(name: "MultivitaminSupport", package: "MultivitaminSupport"),
            ],
            exclude: ["Examples/README.md"]
        ),
        .testTarget(
            name: "ChitbookKitTests",
            dependencies: ["ChitbookKit"]
        ),
    ]
)
