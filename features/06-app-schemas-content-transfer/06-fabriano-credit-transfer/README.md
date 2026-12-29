# Fabriano credit transfer

Chiara sends a rack from the damp-pack desk to the dry loft. The receiving clerk reviews the number of sheets on the same slip instead of typing it again.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/06-app-schemas-content-transfer/06-fabriano-credit-transfer) · [Swift](../../../Packages/ChitbookKit/Sources/ChitbookKit/Examples/F06/E06_FabrianoCreditTransfer/FabrianoCreditTransfer.swift) · [Host](HOST.md)

## F06E06 · Chitbook

A typed sheet count survives a transfer between two desks in Chitbook

Prepare the JSON, then choose whether to share it. The receiving desk reviews it before use. Try **Sheets to carry** with `24`.

1. Reject a transfer back to its source rack · `Codable`
2. Round-trip the typed quantity before preparing the receiving slip · `JSONDecoder`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
