# Settlement accuracy eval

The Fabriano book has three proposed matches. One reverses the two names, another halves the pack, and only one closes the right pair.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/17-evaluations-framework/05-settlement-accuracy-eval) · [Swift](../../../Packages/ChitbookKit/Sources/ChitbookKit/Examples/F17/E05_SettlementAccuracyEval/SettlementAccuracyEval.swift) · [Host](HOST.md)

## F17E05 · Chitbook

Evaluate a Generable record by structural equality against a gold settlement

Open the example in the app for test instructions. Run the named test bundle in Xcode. Select `ChitbookEvaluations` in the test navigator.

1. Use direction and amount as fields of the same comparable value · `@Generable`
2. Fail a swapped pair even when the quantity is right · `Evaluator`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
