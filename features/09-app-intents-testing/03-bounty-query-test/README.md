# Bounty query by chain test

The turbine welders receive Solana, but the repair is funded on Base. A search for a Solana-funded blade should miss even though two destinations use it.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/09-app-intents-testing/03-bounty-query-test) · [Swift](../../../Packages/HashpurseKit/Sources/HashpurseKit/Examples/F09/E03_BountyQueryTest/BountyQueryTest.swift) · [Host](HOST.md)

## F09E03 · Hashpurse

An out-of-process string query distinguishes funding from destination

Open the example in the app for test instructions. Run the named test bundle in Xcode. Select `HashpurseIntentTests` in the test navigator.

1. Search by the source rail and a word from the repair · `EntityStringQuery`
2. Assert the actual bounty identifier, not a localized title · `AnyAppEntity`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
