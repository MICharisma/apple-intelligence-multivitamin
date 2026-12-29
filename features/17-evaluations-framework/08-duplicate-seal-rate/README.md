# Duplicate seal rate

Kwame examines three recorded routes through the A-12 register. Two finish cleanly. The third issues twice after a retry. Count the extra issue even if the final citation looks right.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/17-evaluations-framework/08-duplicate-seal-rate) · [Swift](../../../Packages/DeedmarkKit/Sources/DeedmarkKit/Examples/F17/E08_DuplicateSealRate/DuplicateSealRate.swift) · [Host](HOST.md)

## F17E08 · Deedmark

Measure duplicate writes in a trace and report both average and worst case

Open the example in the app for test instructions. Run the named test bundle in Xcode. Select `DeedmarkEvaluations` in the test navigator.

1. Count issuing events on each recorded request for A-12 · `ModelSubject`
2. Retain the worst trace as well as the average · `MetricsAggregator`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
