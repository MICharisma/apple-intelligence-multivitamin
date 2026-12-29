# Fabriano chit entity

Chiara wants the open mill slips at the top of the list. A saved shortcut for a slip she has already closed should still show where it came from.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/03-app-entities-and-queries/05-fabriano-chit-entity) · [Swift](../../../Packages/ChitbookKit/Sources/ChitbookKit/Examples/F03/E05_FabrianoChitEntity/FabrianoChitEntity.swift) · [Host](HOST.md)

## F03E05 · Chitbook

Compute an entity’s title, subtitle and symbol from the current ledger row

Run the built-in sample in the host app.

1. Reflect the current status in the system image · `DisplayRepresentation`
2. Re-read the book so a closed mark is still resolvable · `EntityQuery`
3. Suggest only open sheets to Chiara · `suggestedEntities()`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
