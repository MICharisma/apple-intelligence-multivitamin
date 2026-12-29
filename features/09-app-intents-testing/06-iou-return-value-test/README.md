# IOU return value test

Nino has two late proofs. The test reads the balance after each IOU to catch a shortcut that returns the last hour instead of the new debt.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/09-app-intents-testing/06-iou-return-value-test) · [Swift](../../../Packages/ChitbookKit/Sources/ChitbookKit/Examples/F09/E06_IouReturnValueTest/IouReturnValueTest.swift) · [Host](HOST.md)

## F09E06 · Chitbook

Decode two typed ReturnsValue payloads in an out-of-process test

Open the example in the app for test instructions. Run the named test bundle in Xcode. Select `ChitbookIntentTests` in the test navigator.

1. Reference the printer without importing the app’s kit · `makeReference`
2. Bind the neighbor and the note in one call · `makeIntent`
3. Require an integer returned across the process boundary · `ResolvedIntentResult`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
