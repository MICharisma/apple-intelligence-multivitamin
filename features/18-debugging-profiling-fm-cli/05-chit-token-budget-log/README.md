# Chit token budget log

Chiara wonders why the weekly note costs more tokens than the seven rows alone. Compare the raw text with the full request and inspect the aggregate debug log.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/18-debugging-profiling-fm-cli/05-chit-token-budget-log) · [Swift](../../../Packages/ChitbookKit/Sources/ChitbookKit/Examples/F18/E05_ChitTokenBudgetLog/ChitTokenBudgetLog.swift) · [Host](HOST.md)

## F18E05 · Chitbook

Log public counts and compare a preflight estimate with measured input usage

Use a device with the local Apple Intelligence model ready. Wording may vary.

1. Count only the seven signed tally lines · `tokenCount(for:)`
2. Log aggregate counts without recording neighbors or notes · `Logger`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
