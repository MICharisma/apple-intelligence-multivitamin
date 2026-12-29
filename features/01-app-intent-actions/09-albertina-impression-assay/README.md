# Albertina impression assay

Elif Berger slides ALB-441 under the lamp. A reference is enough for now. Greta will inspect the burr before either of them scores it.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/01-app-intent-actions/09-albertina-impression-assay) · [Swift](../../../Packages/PaintedBenchKit/Sources/PaintedBenchKit/Examples/F01/E09_AlbertinaImpressionAssay/AlbertinaImpressionAssay.swift) · [Host](HOST.md)

## F01E09 · Painted Bench

A foreground intent returns a draft reference with a named result

Run the built-in sample in the host app.

1. Give the follow-up shortcut a named draft · `IntentDescription`
2. Select the fourth impression in the bench · `@MainActor`
3. Hand off the draft identifier before any score exists · `.result(value:)`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
