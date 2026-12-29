# Cape Town entitlement index

Thandiwe wants the District Six seat to show up while her membership lasts. After she leaves the room, refreshing the listing must retire a refunded or expired seat.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/05-spotlight-semantic-indexing/02-cape-town-entitlement-index) · [Swift](../../../Packages/HonorariumKit/Sources/HonorariumKit/Examples/F05/E02_CapeTownEntitlementIndex/CapeTownEntitlementIndex.swift) · [Host](HOST.md)

## F05E02 · Honorarium

Reconcile an entitlement with the index by exact product identifier

Add the sample to this device’s Spotlight index. Use Remove from Spotlight to undo it.

1. Describe the seat without storing the patron’s name · `IndexedEntity`
2. Withdraw just this seat on refund, expiry or manual removal · `deleteAppEntities`
3. List the member seat only after StoreKit verifies it · `indexAppEntities`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
