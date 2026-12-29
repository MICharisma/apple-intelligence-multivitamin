# Lisbon offering entity

Inês returns for the Christmas order pack. The counter can suggest it even though the receipt for her earlier tip confers no pack entitlement.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/03-app-entities-and-queries/01-lisbon-offering-entity) · [Swift](../../../Packages/HonorariumKit/Sources/HonorariumKit/Examples/F03/E01_LisbonOfferingEntity/LisbonOfferingEntity.swift) · [Host](HOST.md)

## F03E01 · Honorarium

A default EntityQuery resolves product IDs separately from seasonal suggestions

Run the built-in sample in the host app. Use the local Honorarium.storekit configuration for any store interactions.

1. Give Shortcuts one way back to the shop · `AppEntity`
2. Resolve permanent product IDs in the caller’s order · `EntityQuery`
3. Put the seasonal pack first without claiming it is owned · `suggestedEntities()`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
