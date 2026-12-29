# Belém tip as tool

Inês asks Siri to thank the pastry crew. The words Christmas and Belém could also describe her order pack, so the tool explains which purchase it can make.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/07-siri-ai-tool-intents/01-belem-tip-tool) · [Swift](../../../Packages/HonorariumKit/Sources/HonorariumKit/Examples/F07/E01_BelemTipTool/BelemTipTool.swift) · [Host](HOST.md)

## F07E01 · Honorarium

Use a focused IntentDescription on a foreground Siri tool

Preview the action here. Run it in Shortcuts for the system interaction. Use the local Honorarium.storekit configuration for any store interactions. Siri AI tool examples use the 27.3 preview APIs. Try **Whole euros** with `3`.

1. Offer a specific pastry-counter action to Siri · `@AppIntent(.tool)`
2. Distinguish gratitude from buying the Christmas pack · `IntentDescription`
3. Ask about the exact selected jar before checkout · `requestConfirmation`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
