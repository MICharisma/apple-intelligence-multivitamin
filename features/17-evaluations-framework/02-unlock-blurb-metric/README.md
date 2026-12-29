# Unlock blurb metric

Haruto’s short shelf cards never quote a price. The fixture includes an invented euro price and an equally misleading claim that the pack is free.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/17-evaluations-framework/02-unlock-blurb-metric) · [Swift](../../../Packages/HonorariumKit/Sources/HonorariumKit/Examples/F17/E02_UnlockBlurbMetric/UnlockBlurbMetric.swift) · [Host](HOST.md)

## F17E02 · Honorarium

Compare a conservative no-numbers classifier against labeled examples

Open the example in the app for test instructions. Run the named test bundle in Xcode. Use the local Honorarium.storekit configuration for any store interactions. Select `HonorariumEvaluations` in the test navigator.

1. Classify the actual draft without looking at its expected label · `ModelSubject`
2. Score both an invented price and an invented free offer as defects · `Metric`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
