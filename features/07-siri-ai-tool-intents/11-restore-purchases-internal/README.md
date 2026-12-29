# Restore purchases internal

Liis asks why a fiddle tip did not reappear after a restore. The wallet can refresh and report how many seats are active without offering to purchase anything.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/07-siri-ai-tool-intents/11-restore-purchases-internal) · [Swift](../../../Packages/HonorariumKit/Sources/HonorariumKit/Examples/F07/E11_RestorePurchasesInternal/RestorePurchasesInternal.swift) · [Host](HOST.md)

## F07E11 · Honorarium

Keep a restore helper out of discovery and mark its source property internal

Run the built-in sample in the host app. Use the local Honorarium.storekit configuration for any store interactions. Siri AI tool examples use the 27.3 preview APIs.

1. Keep the restore source private when reporting the count · `visibility`
2. Leave the wallet helper out of general action discovery · `isDiscoverable`
3. Exclude consumable fiddle tips from the restored seat count · `ReturnsValue`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
