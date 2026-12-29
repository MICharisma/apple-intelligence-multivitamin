# Cross-chain split confirmation path

Adaeze cancels the review once before accepting the Lagos split. The harness reads the rail after each decision, so a stray simulated payout cannot hide behind a dismissed sheet.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/09-app-intents-testing/04-split-confirmation-path) · [Swift](../../../Packages/HashpurseKit/Sources/HashpurseKit/Examples/F09/E04_SplitConfirmationPath/SplitConfirmationPath.swift) · [Host](HOST.md)

## F09E04 · Hashpurse

Use XCUITest for the system sheet and AppIntentsTesting for the rail state

Open the example in the app for test instructions. Run the named test bundle in Xcode. Select `HashpurseIntentTests` in the test navigator.

1. Select the simulated invoice in the running purse · `AppIntentsTesting`
2. Decline once and read the purse across the process boundary · `XCUIApplication`
3. Approve and count one funding invoice and two legs · `ResolvedIntentResult`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
