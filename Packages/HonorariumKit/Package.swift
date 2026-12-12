// swift-tools-version: 6.2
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
            ]
        ),
        .testTarget(
            name: "HonorariumKitTests",
            dependencies: ["HonorariumKit"]
        ),
    ]
)
