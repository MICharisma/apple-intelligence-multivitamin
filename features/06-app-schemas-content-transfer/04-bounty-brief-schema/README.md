# Multi-chain bounty brief schema

Liis opens a Tallinn patch brief from an attachment. Hashpurse checks the Ethereum hold and every Base leg against the local fixture before showing a review. Importing never releases it.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/06-app-schemas-content-transfer/04-bounty-brief-schema) · [Swift](../../../Packages/HashpurseKit/Sources/HashpurseKit/Examples/F06/E04_BountyBriefSchema/BountyBriefSchema.swift) · [Host](HOST.md)

## F06E04 · Hashpurse

Decode an IntentFile and validate a whole split graph before review

Prepare the JSON, then choose whether to share it. The receiving desk reviews it before use.

1. Accept a JSON attachment from a mail shortcut · `IntentFile`
2. Decode and check the recipient before reading any leg · `JSONDecoder`
3. Keep each destination and amount together under its own key · `Transferable`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
