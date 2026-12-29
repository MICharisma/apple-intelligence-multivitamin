# Tip intent by name

The Belém menu has no four-euro jar. The test deliberately requests one and expects the counter to name the valid prices before checkout can start.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/09-app-intents-testing/01-tip-intent-by-name) · [Swift](../../../Packages/HonorariumKit/Sources/HonorariumKit/Examples/F09/E01_TipIntentByName/TipIntentByName.swift) · [Host](HOST.md)

## F09E01 · Honorarium

Resolve a tool by bundle and name, then exercise its pre-purchase validation

Open the example in the app for test instructions. Run the named test bundle in Xcode. Use the local Honorarium.storekit configuration for any store interactions. Select `HonorariumIntentTests` in the test navigator.

1. Look up the installed intent without importing HonorariumKit · `IntentDefinitions`
2. Supply an unsupported price so no purchase sheet can open · `makeIntent`
3. Require rejection from the running app before any checkout · `run()`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
