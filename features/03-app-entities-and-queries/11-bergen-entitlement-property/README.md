# Bergen entitlement property query

Lars looks for a lasting right after his lofting tip. The wallet can explain the empty result because a tip is consumed, while a purchased pack remains searchable.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/03-app-entities-and-queries/11-bergen-entitlement-property) · [Swift](../../../Packages/HonorariumKit/Sources/HonorariumKit/Examples/F03/E11_BergenEntitlementProperty/BergenEntitlementProperty.swift) · [Host](HOST.md)

## F03E11 · Honorarium

An equality comparator searches only current product entitlements

Run the built-in sample in the host app. Use the local Honorarium.storekit configuration for any store interactions. Try **Product ID** with `bergen.boatwright.lofting-hour`.

1. Carry the exact product ID into the filter · `EqualToComparator`
2. Start from verified active rights, leaving spent tips out · `EntityPropertyQuery`
3. Honor both conjunction and alternatives for repeated constraints · `ComparatorMode`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
