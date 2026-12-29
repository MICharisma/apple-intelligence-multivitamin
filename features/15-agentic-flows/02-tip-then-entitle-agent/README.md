# Tip-then-entitle agent

A customer asks whether a €3 thank-you includes the Christmas pack. Inês checks the local store once, then the writing step loses access to the tool. No tip is charged.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/15-agentic-flows/02-tip-then-entitle-agent) · [Swift](../../../Packages/HonorariumKit/Sources/HonorariumKit/Examples/F15/E02_TipThenEntitleAgent/TipThenEntitleAgent.swift) · [Host](HOST.md)

## F15E02 · Honorarium

Remove a read-only StoreKit tool after its first result

Run the Honorarium scheme with the local StoreKit configuration and the on-device model.

1. Remember whether this turn has already used its one lookup · `@SessionState`
2. Remove the tool once its result enters the history · `onToolOutput`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
