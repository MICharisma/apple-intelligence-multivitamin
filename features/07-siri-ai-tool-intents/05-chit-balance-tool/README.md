# Chit balance tool

Chiara’s hands are wet. She wants the current sheet count spoken to her without another shift posting to the ledger.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/07-siri-ai-tool-intents/05-chit-balance-tool) · [Swift](../../../Packages/ChitbookKit/Sources/ChitbookKit/Examples/F07/E05_ChitBalanceTool/ChitBalanceTool.swift) · [Host](HOST.md)

## F07E05 · Chitbook

A background tool returns an Int and leaves the book unchanged

Run the built-in sample in the host app. Siri AI tool examples use the 27.3 preview APIs.

1. Make the sheet count available without opening a window · `@AppIntent(.tool)`
2. Give Siri the live integer for its answer · `ReturnsValue`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
