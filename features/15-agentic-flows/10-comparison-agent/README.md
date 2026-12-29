# Comparison agent

The Wellington jury compares three approaches to the gallery entrance. Each turn needs the previous proposal, while the reader keeps all three notes for discussion.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/15-agentic-flows/10-comparison-agent) · [Swift](../../../Packages/PaintedBenchKit/Sources/PaintedBenchKit/Examples/F15/E10_ComparisonAgent/ComparisonAgent.swift) · [Host](HOST.md)

## F15E10 · Painted Bench

Transform the history passed to the model without losing the displayed reviews

Use a device with the local Apple Intelligence model ready. Wording may vary.

1. Retain only the preceding prompt and answer between comparisons · `historyTransform`
2. Reuse one bounded conversation for three successive submissions · `LanguageModelSession`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
