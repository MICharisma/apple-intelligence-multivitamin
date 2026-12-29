# Hashpurse→Chitbook cross-chain remainder

Aroha holds back three wei in the Base purse while the crew waits for its Lightning invoice. Chitbook receives a pending reminder with both chains named and no currency conversion.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/06-app-schemas-content-transfer/03-hashpurse-to-chitbook-bridge) · [Swift](../../../Packages/HashpurseKit/Sources/HashpurseKit/Examples/F06/E03_HashpurseToChitbookBridge/HashpurseToChitbookBridge.swift) · [Host](HOST.md)

## F06E03 · Hashpurse

A Codable bridge keeps Int64 units and the waiting chain distinct

Prepare the JSON, then choose whether to share it. The receiving desk reviews it before use.

1. Keep a chain’s smallest unit attached to its amount · `Codable`
2. Record which simulated invoice still needs to clear · `Transferable`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
