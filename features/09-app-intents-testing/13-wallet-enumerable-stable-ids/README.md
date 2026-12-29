# Multi-chain wallet stable ids

Aroha restarts her phone at the ferry terminal. A saved wallet reference and its fallback destination must still resolve after the purse rebuilds its fixtures.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/09-app-intents-testing/13-wallet-enumerable-stable-ids) · [Swift](../../../Packages/HashpurseKit/Sources/HashpurseKit/Examples/F09/E13_WalletEnumerableStableIds/WalletEnumerableStableIds.swift) · [Host](HOST.md)

## F09E13 · Hashpurse

Compare wallet and child identifiers across two actual app launches

Open the example in the app for test instructions. Run the named test bundle in Xcode. Select `HashpurseIntentTests` in the test navigator.

1. Save the two wallet IDs and the IDs of their four destinations · `allEntities()`
2. Relaunch to catch transient UUIDs masquerading as stable IDs · `XCUIApplication`
3. Resolve every child in the new process · `entities(identifiers:)`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
