# Per-chain wallet balance tool

Aroha checks the Base pool, the crew’s Lightning allocation and the Bitcoin reserve before the ferry departs. Adding the three figures would produce a meaningless total.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/12-tool-calling-system-tools/03-wallet-balance-tool) · [Swift](../../../Packages/HashpurseKit/Sources/HashpurseKit/Examples/F12/E03_WalletBalanceTool/WalletBalanceTool.swift) · [Host](HOST.md)

## F12E03 · Hashpurse

Build an array of Generable rows from simulated ChainID and Int64 pairs

Use a device with the local Apple Intelligence model ready. Wording may vary.

1. Return typed rows instead of joining amounts into one number · `Tool.call`
2. Keep each number beside its native unit · `Generable`
3. Take every displayed amount from the source, never from generated prose · `Tool.Output`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
