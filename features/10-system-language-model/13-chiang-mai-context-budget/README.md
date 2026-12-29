# Chiang Mai fee-table context budget

The loom desk has thirty identical fee lines in its work log. Siriwan checks how much room the Solana notes would leave for an explanation before asking for one.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/10-system-language-model/13-chiang-mai-context-budget) · [Swift](../../../Packages/HashpurseKit/Sources/HashpurseKit/Examples/F10/E13_ChiangMaiContextBudget/ChiangMaiContextBudget.swift) · [Host](HOST.md)

## F10E13 · Hashpurse

Count input tokens against the device’s actual context size

Use a device with the local Apple Intelligence model ready. Wording may vary. Try **Repeated fee lines** with `30`.

1. Measure the entire prompt, including the instruction · `tokenCount(for:)`
2. Leave space for response tokens and formatting overhead · `contextSize`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
