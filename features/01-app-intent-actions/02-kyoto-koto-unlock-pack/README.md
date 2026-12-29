# Kyoto koto unlock pack

Haruto Mori reaches the first crossed-string exercise. When the fingering pack will not open, he needs to know whether to ask the school or check his purchase settings.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/01-app-intent-actions/02-kyoto-koto-unlock-pack) · [Swift](../../../Packages/HonorariumKit/Sources/HonorariumKit/Examples/F01/E02_KyotoKotoUnlockPack/KyotoKotoUnlockPack.swift) · [Host](HOST.md)

## F01E02 · Honorarium

A typed StoreKit catch maps to a LocalizedError

Preview the action here. Run it in Shortcuts for the system interaction. Use the local Honorarium.storekit configuration for any store interactions.

1. Distinguish account restrictions from an unavailable pack · `Product.PurchaseError`
2. Let cancellations leave the sheet without granting access · `perform()`
3. Translate StoreKit errors at the boundary · `catch`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
