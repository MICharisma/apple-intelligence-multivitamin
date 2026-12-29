# Lisbon pack IndexedEntity

Inês remembers Natal, not the English title on her Christmas pack. The counter adds the Portuguese keyword to the public listing while keeping her receipt separate.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/05-spotlight-semantic-indexing/01-lisbon-pack-indexed-entity) · [Swift](../../../Packages/HonorariumKit/Sources/HonorariumKit/Examples/F05/E01_LisbonPackIndexedEntity/LisbonPackIndexedEntity.swift) · [Host](HOST.md)

## F05E01 · Honorarium

Extend an existing AppEntity with seasonal Spotlight attributes

Add the sample to this device’s Spotlight index. Use Remove from Spotlight to undo it.

1. Start with the display representation the shop already uses · `IndexedEntity`
2. Add the seasonal terms Inês remembers · `CSSearchableItemAttributeSet`
3. Submit the one seasonal listing with a priority · `indexAppEntities`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
