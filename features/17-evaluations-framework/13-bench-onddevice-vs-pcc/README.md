# Bench on-device vs PCC

Two gallery entrance notes go through the same scoring rubric. The jury counts a five-point difference as agreement and a ten-point difference as a reason to discuss the work.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/17-evaluations-framework/13-bench-onddevice-vs-pcc) · [Swift](../../../Packages/PaintedBenchKit/Sources/PaintedBenchKit/Examples/F17/E13_BenchOnddeviceVsPcc/BenchOnddeviceVsPcc.swift) · [Host](HOST.md)

## F17E13 · Painted Bench

Measure paired model agreement while preserving an offline fixture mode

Open the example in the app for test instructions. Run the named test bundle in Xcode. Select `PaintedBenchEvaluations` in the test navigator.

1. Use one prompt and one schema in independent sessions · `LanguageModelSession`
2. Include differences of exactly five points in the agreed range · `Metric`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
