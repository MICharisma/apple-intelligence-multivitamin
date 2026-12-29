# Seal latency breakdown

Aiko sees a pause between selecting the checklist and reading the draft. Measure recognition and writing separately. A blank card should stop before the writing step.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/18-debugging-profiling-fm-cli/07-seal-latency-breakdown) · [Swift](../../../Packages/DeedmarkKit/Sources/DeedmarkKit/Examples/F18/E07_SealLatencyBreakdown/SealLatencyBreakdown.swift) · [Host](HOST.md)

## F18E07 · Deedmark

Place a monotonic timestamp between Vision recognition and the local model request

Select one photo to inspect on this device.

1. Time only the Vision pass on the chosen photo · `RecognizeTextRequest`
2. Begin the second measurement after text recognition · `LanguageModelSession`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
