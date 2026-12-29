# Unlock parameter injection

Haruto’s saved shortcut remembers the fingering product ID. It should still open the Kyoto listing even if the order of the shop changes.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/09-app-intents-testing/02-unlock-parameter-injection) · [Swift](../../../Packages/HonorariumKit/Sources/HonorariumKit/Examples/F09/E02_UnlockParameterInjection/UnlockParameterInjection.swift) · [Host](HOST.md)

## F09E02 · Honorarium

Inject an entity reference through the dynamic parameter subscript

Open the example in the app for test instructions. Run the named test bundle in Xcode. Use the local Honorarium.storekit configuration for any store interactions. Select `HonorariumIntentTests` in the test navigator.

1. Make a reference with the real local product identifier · `makeReference`
2. Inject the entity after constructing the type-erased intent · `AnyAppIntent`
3. Confirm the target resolved the pack into its own domain · `ResolvedIntentResult`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
