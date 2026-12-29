// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "PaintedBenchKit",
    platforms: [
        .iOS(.v27),
        .macOS(.v27),
    ],
    products: [
        .library(name: "PaintedBenchKit", targets: ["PaintedBenchKit"]),
    ],
    dependencies: [
        .package(path: "../MultivitaminCatalog"),
        .package(path: "../MultivitaminSupport"),
    ],
    targets: [
        .target(
            name: "PaintedBenchKit",
            dependencies: [
                .product(name: "MultivitaminCatalog", package: "MultivitaminCatalog"),
                .product(name: "MultivitaminSupport", package: "MultivitaminSupport"),
            ],
            exclude: ["Examples/README.md"]
        ),
        .testTarget(
            name: "PaintedBenchKitTests",
            dependencies: ["PaintedBenchKit"]
        ),
    ]
)
