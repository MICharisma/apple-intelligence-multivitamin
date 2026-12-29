# Tallinn fiddle tip confirm

Liis Kask stayed an extra hour to quiet a buzz in the bridge. The tip prompt should sound familiar to the Tallinn staff and still work for a visiting player.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/02-dialogs-confirmations-snippets/11-tallinn-fiddle-tip-confirm) · [Swift](../../../Packages/HonorariumKit/Sources/HonorariumKit/Examples/F02/E11_TallinnFiddleTipConfirm/TallinnFiddleTipConfirm.swift) · [Host](HOST.md)

## F02E11 · Honorarium

A localized accept label with alternate spoken answers

Preview the action here. Run it in Shortcuts for the system interaction. Use the local Honorarium.storekit configuration for any store interactions.

1. Name the action in the atelier’s language · `LocalizedStringResource`
2. Allow either Estonian or English answers · `ConfirmationActionName`
3. Pair the local label with the current price · `requestConfirmation`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
