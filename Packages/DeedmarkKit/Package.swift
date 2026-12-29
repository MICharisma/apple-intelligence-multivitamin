// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "DeedmarkKit",
    platforms: [
        .iOS(.v27),
        .macOS(.v27),
    ],
    products: [
        .library(name: "DeedmarkKit", targets: ["DeedmarkKit"]),
    ],
    dependencies: [
        .package(path: "../MultivitaminCatalog"),
        .package(path: "../MultivitaminSupport"),
    ],
    targets: [
        .target(
            name: "DeedmarkKit",
            dependencies: [
                .product(name: "MultivitaminCatalog", package: "MultivitaminCatalog"),
                .product(name: "MultivitaminSupport", package: "MultivitaminSupport"),
            ],
            exclude: ["Examples/README.md"]
        ),
        .testTarget(
            name: "DeedmarkKitTests",
            dependencies: ["DeedmarkKit"]
        ),
    ]
)
