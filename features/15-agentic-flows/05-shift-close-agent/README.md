# Shift-close agent

Chiara approves closing the sample rack-a credit of 24 sheets against the rack-b debt of 24. The proposal can settle this pair once in a separate book. All other rows stay open.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/15-agentic-flows/05-shift-close-agent) · [Swift](../../../Packages/ChitbookKit/Sources/ChitbookKit/Examples/F15/E05_ShiftCloseAgent/ShiftCloseAgent.swift) · [Host](HOST.md)

## F15E05 · Chitbook

Use a read tool first, then apply a typed proposal through a narrowly scoped write tool

Review the proposed change. Approval applies to one sample ledger only.

1. Reject a mismatched proposal before reading the approved ledger · `Tool.call`
2. Give the first phase read access only · `LanguageModelSession`
3. Pass only the typed proposal to the write step, leaving the history behind · `Tool.call`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
