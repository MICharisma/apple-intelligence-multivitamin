# Rubric query miss

The Palermo desk knows two rubrics for line work. It has none for basalt. The test checks a successful lookup before it accepts an empty answer.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/09-app-intents-testing/10-rubric-query-miss) · [Swift](../../../Packages/PaintedBenchKit/Sources/PaintedBenchKit/Examples/F09/E10_RubricQueryMiss/RubricQueryMiss.swift) · [Host](HOST.md)

## F09E10 · Painted Bench

Pair a ranked positive control with an empty-result assertion

Open the example in the app for test instructions. Run the named test bundle in Xcode. Select `PaintedBenchIntentTests` in the test navigator.

1. Verify that an unaccented word reaches both matching rubrics · `EntityStringQuery`
2. Distinguish a legitimate empty result from a broken query · `entities(matching:)`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
