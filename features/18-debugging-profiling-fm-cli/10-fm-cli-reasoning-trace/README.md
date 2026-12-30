# fm CLI reasoning trace

Ji-woo compares the cost of a short panel prompt with a saved cloud conversation. This CLI has no reasoning-level switch in its manual. Use F14E10 for the three-level comparison.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/18-debugging-profiling-fm-cli/10-fm-cli-reasoning-trace) · [Swift](../../../Packages/PaintedBenchKit/Sources/PaintedBenchKit/Examples/F18/E10_FmCliReasoningTrace/FmCliReasoningTrace.swift) · [Host](HOST.md) · [Terminal recipe](../../../scripts/fm/F18E10.zsh)

## F18E10 · Painted Bench

Use a saved transcript for token counts and leave reasoning selection to Swift

Read the recipe in the app. Run the linked script with zsh on a configured Mac.

1. Show where to find the panel transcript if the cloud step runs · `print -r`
2. Measure the prompt before choosing a backend · `fm count-tokens`
3. Require explicit opt-in before sending the fictional panel note to PCC · `fm respond`
4. Compare the full conversation with the raw prompt · `fm count-tokens`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
