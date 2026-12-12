// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "MultivitaminCatalog",
    platforms: [
        .iOS(.v27),
        .macOS(.v27),
    ],
    products: [
        .library(name: "MultivitaminCatalog", targets: ["MultivitaminCatalog"]),
    ],
    targets: [
        .target(
            name: "MultivitaminCatalog"
        ),
        .testTarget(
            name: "MultivitaminCatalogTests",
            dependencies: ["MultivitaminCatalog"]
        ),
    ]
)
