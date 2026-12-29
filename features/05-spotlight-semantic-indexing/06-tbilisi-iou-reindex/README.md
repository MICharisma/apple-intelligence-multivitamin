# Tbilisi IOU reindex

Nino settled two late shifts overnight. She wants the Vera print room’s open hours refreshed together, without disturbing Chiara’s sheets in the same index.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/05-spotlight-semantic-indexing/06-tbilisi-iou-reindex) · [Swift](../../../Packages/ChitbookKit/Sources/ChitbookKit/Examples/F05/E06_TbilisiIouReindex/TbilisiIouReindex.swift) · [Host](HOST.md)

## F05E06 · Chitbook

Partition one workshop’s records into batch deletes and upserts

Add the sample to this device’s Spotlight index. Use Remove from Spotlight to undo it.

1. Divide withdrawn slips from open IOUs in a single pass · `CSSearchableIndex`
2. Drop the matching Tbilisi IDs without touching mill entries · `deleteAppEntities`
3. Refresh the remaining print-room slips in one batch · `indexAppEntities`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
