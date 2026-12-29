# Wellington Lightning tip-out

Aroha Tamati releases the Wellington crew’s simulated Lightning tip. At tick 39 it is still pending. At 40 the invoice expires and a single Bitcoin fallback takes its place.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/01-app-intent-actions/13-wellington-ferry-payout) · [Swift](../../../Packages/HashpurseKit/Sources/HashpurseKit/Examples/F01/E13_WellingtonFerryPayout/WellingtonFerryPayout.swift) · [Host](HOST.md)

## F01E13 · Hashpurse

An actor-isolated AppIntent updates an observable multi-chain purse

Preview the action here. Run it in Shortcuts for the system interaction. Try **Ticks without a preimage** with `40`.

1. Keep the intent and the observable rail on the same actor · `@MainActor`
2. Include the invoice fee and expiry in the release prompt · `requestConfirmation`
3. Start the invoice and leave the fallback to the clock · `ProvidesDialog`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
