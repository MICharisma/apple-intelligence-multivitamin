# Per-chain escrow status tool

Siriwan checks the loom before work, after release and again after 32 slots. The sample desk can distinguish a held amount from a settled payout.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/12-tool-calling-system-tools/13-escrow-status-tool) · [Swift](../../../Packages/HashpurseKit/Sources/HashpurseKit/Examples/F12/E13_EscrowStatusTool/EscrowStatusTool.swift) · [Host](HOST.md)

## F12E13 · Hashpurse

Return a Generable snapshot from the simulator’s actual escrow state

Use a device with the local Apple Intelligence model ready. Wording may vary.

1. Check the requested chain against the actual funding rail · `Tool.call`
2. Read a consistent status before returning a typed result · `Generable`
3. On refusal, read the simulator directly without resubmitting the prompt · `LanguageModelError`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
