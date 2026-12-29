# IOU rewrite judge

Elena asks whether the rewritten IOU preserves the direction and size of the favor. Compare a faithful draft with a deliberately reversed one, then inspect the local judge’s score.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/17-evaluations-framework/06-iou-rewrite-judge) · [Swift](../../../Packages/ChitbookKit/Sources/ChitbookKit/Examples/F17/E06_IouRewriteJudge/IouRewriteJudge.swift) · [Host](HOST.md)

## F17E06 · Chitbook

Define a pass/fail scale for ModelJudgeEvaluator and run only when the system model is ready

Open the example in the app for test instructions. Run the named test bundle in Xcode. Select `ChitbookEvaluations` in the test navigator.

1. State the two facts that the judge must preserve · `ScoringScale`
2. Keep the optional judgment on the device · `ModelJudgeEvaluator`
3. Check the known debt independently so the model cannot authorize a reversal · `Evaluator`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
