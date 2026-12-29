# Oaxaca mold unlock confirm

Yaretzi Morales needs the greda molds for a second firing. Before she commits, the guild counter must quote the current price and wait for her answer.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/02-dialogs-confirmations-snippets/01-oaxaca-mold-unlock-confirm) · [Swift](../../../Packages/HonorariumKit/Sources/HonorariumKit/Examples/F02/E01_OaxacaMoldUnlockConfirm/OaxacaMoldUnlockConfirm.swift) · [Host](HOST.md)

## F02E01 · Honorarium

A buy confirmation precedes a non-consumable purchase

Preview the action here. Run it in Shortcuts for the system interaction. Use the local Honorarium.storekit configuration for any store interactions.

1. Quote the storefront’s actual price in the question · `Product.displayPrice`
2. Ask before entering StoreKit · `requestConfirmation`
3. Speak the verified result, cancellation or pending state · `ProvidesDialog`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
