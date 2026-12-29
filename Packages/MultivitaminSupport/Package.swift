// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "MultivitaminSupport",
    platforms: [
        .iOS(.v27),
        .macOS(.v27),
    ],
    products: [
        .library(name: "MultivitaminSupport", targets: ["MultivitaminSupport"]),
    ],
    dependencies: [.package(path: "../MultivitaminCatalog")],
    targets: [
        .target(
            name: "MultivitaminSupport",
            dependencies: ["MultivitaminCatalog"]
        ),
        .testTarget(
            name: "MultivitaminSupportTests",
            dependencies: ["MultivitaminSupport"]
        ),
    ]
)
