# Chitbook settlement schema

Parisa needs one row for the still house spreadsheet and a copy for the next shift’s Mac. She can drag the sample row into a sheet or share the matched slips as JSON.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/06-app-schemas-content-transfer/05-chitbook-settlement-schema) · [Swift](../../../Packages/ChitbookKit/Sources/ChitbookKit/Examples/F06/E05_ChitbookSettlementSchema/ChitbookSettlementSchema.swift) · [Host](HOST.md)

## F06E05 · Chitbook

A Transferable proxy flattens a sample settlement into tab-separated cells

Prepare the JSON, then choose whether to share it. The receiving desk reviews it before use.

1. Offer a tab-separated row to a spreadsheet paste target · `ProxyRepresentation`
2. Drag three columns directly from the desk · `draggable`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
