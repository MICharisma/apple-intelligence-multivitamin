# Entitlement gate test

The District Six guest list includes Thandiwe’s stage name. That alone should never expose the backstage list to a fresh wallet.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/09-app-intents-testing/11-entitlement-gate-test) · [Swift](../../../Packages/HonorariumKit/Sources/HonorariumKit/Examples/F09/E11_EntitlementGateTest/EntitlementGateTest.swift) · [Host](HOST.md)

## F09E11 · Honorarium

Verify an empty query and the matching access failure across processes

Open the example in the app for test instructions. Run the named test bundle in Xcode. Use the local Honorarium.storekit configuration for any store interactions. Select `HonorariumIntentTests` in the test navigator.

1. Establish that the fresh local wallet has no seat · `EntityQuery`
2. Inspect the real gated action, not a simulated return value · `run()`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
