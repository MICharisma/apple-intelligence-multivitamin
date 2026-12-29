# Lyon family seat dialog

Camille Dupont has changed phones before the matinee. She asks for the shared family seat by name. A successful sync alone cannot tell her whether it is still active.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/02-dialogs-confirmations-snippets/02-lyon-family-seat-dialog) · [Swift](../../../Packages/HonorariumKit/Sources/HonorariumKit/Examples/F02/E02_LyonFamilySeatDialog/LyonFamilySeatDialog.swift) · [Host](HOST.md)

## F02E02 · Honorarium

Read the refreshed family entitlement into an interpolated IntentDialog

Preview the action here. Run it in Shortcuts for the system interaction. Use the local Honorarium.storekit configuration for any store interactions. Try **Family contact** with `Camille`.

1. Interpolate the contact into a localized success dialog · `IntentDialog`
2. Request a restore from the local store only after an explicit action · `AppStore.sync()`
3. Check the family product itself before promising a seat · `ProvidesDialog`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
