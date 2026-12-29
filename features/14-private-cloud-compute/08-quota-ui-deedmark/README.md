# Quota UI Deedmark

The Kiyomizu desk checks its daily allowance before a row of presentations. Report what the system knows and leave the number of remaining drafts unspecified.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/14-private-cloud-compute/08-quota-ui-deedmark) · [Swift](../../../Packages/DeedmarkKit/Sources/DeedmarkKit/Examples/F14/E08_QuotaUiDeedmark/QuotaUiDeedmark.swift) · [Host](HOST.md)

## F14E08 · Deedmark

Switch on quotaUsage.status and format an optional resetDate

Inspect the system’s usage status without sending a generation request. Live cloud generation requires a provisioned host with the managed entitlement.

1. Read the current quota without generating text · `quotaUsage`
2. Add a reset time only when the system supplies one · `resetDate`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
