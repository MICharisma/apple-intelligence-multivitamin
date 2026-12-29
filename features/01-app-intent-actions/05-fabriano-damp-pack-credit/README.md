# Fabriano damp-pack credit

Chiara Fioravanti hangs the last damp pack and adds its sheets to the mill book. The next shortcut step needs her running balance to decide whether to start another rack.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/01-app-intent-actions/05-fabriano-damp-pack-credit) · [Swift](../../../Packages/ChitbookKit/Sources/ChitbookKit/Examples/F01/E05_FabrianoDampPackCredit/FabrianoDampPackCredit.swift) · [Host](HOST.md)

## F01E05 · Chitbook

Return the updated credit as ReturnsValue<Int>

Run the built-in sample in the host app. Try **Sheets this shift** with `24`.

1. Count sheets in the mill’s own units · `@Parameter`
2. Offer the new balance to the next shortcut action · `ReturnsValue`
3. Return the running balance instead of the last shift · `.result(value:)`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
