# Settlement pair test

Marisol has two known slip IDs. The test supplies each in a separate role, checks the returned match and makes sure neither can appear in another open pair.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/09-app-intents-testing/12-settlement-pair-test) · [Swift](../../../Packages/ChitbookKit/Sources/ChitbookKit/Examples/F09/E12_SettlementPairTest/SettlementPairTest.swift) · [Host](HOST.md)

## F09E12 · Chitbook

Run a settlement with two type-erased entity parameters and verify the picker state

Open the example in the app for test instructions. Run the named test bundle in Xcode. Select `ChitbookIntentTests` in the test navigator.

1. Bind two independent entity references without relying on query order · `makeReference`
2. Match both roles before invoking the installed intent · `makeIntent`
3. Verify the pair disappears from the open-pair picker · `allEntities()`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
