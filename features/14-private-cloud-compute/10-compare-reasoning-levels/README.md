# Compare reasoning levels

Ji-woo is deciding how much reasoning a two-sentence critique deserves. This comparison sends the same panel note three times. Cancel after any answer to stop early.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/14-private-cloud-compute/10-compare-reasoning-levels) · [Swift](../../../Packages/PaintedBenchKit/Sources/PaintedBenchKit/Examples/F14/E10_CompareReasoningLevels/CompareReasoningLevels.swift) · [Host](HOST.md)

## F14E10 · Painted Bench

Loop over the three reasoning levels in isolated sessions and display partial results

The cloud action may send the sample text to Private Cloud Compute. Use fictional details only. Live cloud generation requires a provisioned host with the managed entitlement.

1. Keep the prompt fixed while changing a single setting · `ReasoningLevel`
2. Start each comparison with an empty history · `LanguageModelSession`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
