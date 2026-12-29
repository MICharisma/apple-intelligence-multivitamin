# Chit enumerable test

A mill shift is only useful if the picker can find it again. The test credits seventeen sheets and asks the installed copy of Chitbook how many open racks it sees.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/09-app-intents-testing/05-chit-enumerable-test) · [Swift](../../../Packages/ChitbookKit/Sources/ChitbookKit/Examples/F09/E05_ChitEnumerableTest/ChitEnumerableTest.swift) · [Host](HOST.md)

## F09E05 · Chitbook

Drive a named action, enumerate open chits and read a typed property

Open the example in the app for test instructions. Run the named test bundle in Xcode. Select `ChitbookIntentTests` in the test navigator.

1. Address the installed app by its registered action name · `IntentDefinitions`
2. Query the open mill marks from the same process · `allEntities()`
3. Read a typed property from the returned entity · `AnyAppEntity`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
