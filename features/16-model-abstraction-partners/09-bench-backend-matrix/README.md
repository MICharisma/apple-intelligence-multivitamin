# Bench backend matrix

The Vienna conservator reads the same plate note through four possible backends. This comparison includes one cloud request. Each row names the model or explains why it could not run.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/16-model-abstraction-partners/09-bench-backend-matrix) · [Swift](../../../Packages/PaintedBenchKit/Sources/PaintedBenchKit/Examples/F16/E09_BenchBackendMatrix/BenchBackendMatrix.swift) · [Host](HOST.md)

## F16E09 · Painted Bench

Load backends from a CaseIterable enum and report failures per row

The cloud action may send the sample text to Private Cloud Compute. Use fictional details only. Live cloud generation requires a provisioned host with the managed entitlement.

1. Represent missing local weights as a missing backend · `LanguageModel`
2. Hold the input and response type fixed across every available model · `generating:`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
