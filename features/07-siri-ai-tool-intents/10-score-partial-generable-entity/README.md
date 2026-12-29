# Score partial generable entity

Min-jun is still deciding the pacing mark. The other two marks and his note can stay in the conversation while he hears a provisional score.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/07-siri-ai-tool-intents/10-score-partial-generable-entity) · [Swift](../../../Packages/PaintedBenchKit/Sources/PaintedBenchKit/Examples/F07/E10_ScorePartialGenerableEntity/ScorePartialGenerableEntity.swift) · [Host](HOST.md)

## F07E10 · Painted Bench

Nested generable entities model the marks and the observation separately

Run the built-in sample in the host app. Siri AI tool examples use the 27.3 preview APIs. Try **Pacing** with `94`.

1. Let Siri refine the explanation independently of the marks · `@AppEntity(.generable)`
2. Nest a generable set of marks in the wider sketch · `@Property`
3. Pass all three marks through the bench’s range checks · `TransientAppEntity`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
