# Partner rubric fine-tune note

The Lyon design group wants to try a specialist critic without changing its score sheet. Replay a known response through a real model session to check the typed contract.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/16-model-abstraction-partners/10-partner-rubric-finetune-note) · [Swift](../../../Packages/PaintedBenchKit/Sources/PaintedBenchKit/Examples/F16/E10_PartnerRubricFinetuneNote/PartnerRubricFinetuneNote.swift) · [Host](HOST.md)

## F16E10 · Painted Bench

Inject a recorded structured response into the same Generable pipeline

Run the built-in sample in the host app.

1. Keep the verdict contract independent of any training provider · `LanguageModel`
2. Decode partner output using the same guide as a local critic · `generating:`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
