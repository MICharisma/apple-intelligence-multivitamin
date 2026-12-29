// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "HonorariumKit",
    platforms: [
        .iOS(.v27),
        .macOS(.v27),
    ],
    products: [
        .library(name: "HonorariumKit", targets: ["HonorariumKit"]),
    ],
    dependencies: [
        .package(path: "../MultivitaminCatalog"),
        .package(path: "../MultivitaminSupport"),
    ],
    targets: [
        .target(
            name: "HonorariumKit",
            dependencies: [
                .product(name: "MultivitaminCatalog", package: "MultivitaminCatalog"),
                .product(name: "MultivitaminSupport", package: "MultivitaminSupport"),
            ],
            exclude: ["Examples/README.md"]
        ),
        .testTarget(
            name: "HonorariumKitTests",
            dependencies: ["HonorariumKit"]
        ),
    ]
)
