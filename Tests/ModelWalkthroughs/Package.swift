// swift-tools-version: 6.4
import PackageDescription

let modules = ["HonorariumKit", "HashpurseKit", "ChitbookKit", "DeedmarkKit", "PaintedBenchKit", "MultivitaminSupport"]
let package = Package(
    name: "ModelWalkthroughs",
    platforms: [.macOS(.v27)],
    dependencies: modules.map { .package(path: "../../Packages/\($0)") },
    targets: [.testTarget(
        name: "ModelWalkthroughs",
        dependencies: modules.map { .product(name: $0, package: $0) },
        path: "Tests"
    )]
)
