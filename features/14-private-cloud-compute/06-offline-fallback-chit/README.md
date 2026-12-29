# Offline fallback chit

The print room loses its connection halfway through closing. Oliwia can still rewrite the overtime slip, and the heading tells her which model did the work.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/14-private-cloud-compute/06-offline-fallback-chit) · [Swift](../../../Packages/ChitbookKit/Sources/ChitbookKit/Examples/F14/E06_OfflineFallbackChit/OfflineFallbackChit.swift) · [Host](HOST.md)

## F14E06 · Chitbook

Check availability first and catch a network failure between the check and the reply

The cloud action may send the sample text to Private Cloud Compute. Use fictional details only. Live cloud generation requires a provisioned host with the managed entitlement. Try **Sample slip** with `Oliwia covered two hours at the press. I owe her two hours.`.

1. Avoid a cloud request when the system already knows it is unavailable · `isAvailable`
2. Recover if the connection goes away after the availability check · `networkFailure`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
