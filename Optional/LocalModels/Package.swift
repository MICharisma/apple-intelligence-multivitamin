// swift-tools-version: 6.4
import PackageDescription

// These dependencies are isolated from all five ordinary builds.
let package = Package(
    name: "LocalModels",
    platforms: [.macOS(.v27), .iOS(.v27)],
    products: [.library(name: "LocalModels", targets: ["LocalModels"])],
    dependencies: [
        .package(path: "../../Packages/MultivitaminSupport"),
        .package(url: "https://github.com/apple/coreai-models", exact: "1.0.0"),
        .package(url: "https://github.com/ml-explore/mlx-swift-lm", exact: "3.33.0"),
        .package(url: "https://github.com/huggingface/swift-transformers", exact: "1.4.0"),
    ],
    targets: [
        .target(name: "LocalModels", dependencies: [
            "MultivitaminSupport",
            .product(name: "CoreAILM", package: "coreai-models"),
            .product(name: "MLXFoundationModels", package: "mlx-swift-lm"),
            .product(name: "MLXHuggingFace", package: "mlx-swift-lm"),
            .product(name: "MLXLLM", package: "mlx-swift-lm"),
            .product(name: "MLXLMCommon", package: "mlx-swift-lm"),
            .product(name: "Tokenizers", package: "swift-transformers"),
        ]),
    ]
)
