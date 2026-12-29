# Lisbon Belém tip jar

Inês Carvalho collects her Christmas order in Belém. She wants to leave €3 for the early shift without buying another pack.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/01-app-intent-actions/01-lisbon-belem-tip-jar) · [Swift](../../../Packages/HonorariumKit/Sources/HonorariumKit/Examples/F01/E01_LisbonBelemTipJar/LisbonBelemTipJar.swift) · [Host](HOST.md)

## F01E01 · Honorarium

IntentCurrencyAmount carries a Decimal into a dialog-only AppIntent

Preview the action here. Run it in Shortcuts for the system interaction. Use the local Honorarium.storekit configuration for any store interactions. Try **Tip in euros** with `3`.

1. Keep the decimal amount and its currency together · `@Parameter`
2. Resolve only the three prices offered at the counter · `Decimal`
3. Read the local checkout outcome aloud · `ProvidesDialog`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
