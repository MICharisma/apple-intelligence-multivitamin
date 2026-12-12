// swift-tools-version: 6.2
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
    targets: [
        .target(
            name: "MultivitaminSupport"
        ),
        .testTarget(
            name: "MultivitaminSupportTests",
            dependencies: ["MultivitaminSupport"]
        ),
    ]
)
