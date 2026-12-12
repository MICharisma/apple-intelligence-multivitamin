# Evaluations framework

Datasets, rubrics, and comparing on-device vs PCC and reasoning levels.

Status: **0 of 13 bottled** (catalog spec only).

Official direction: Apple Intelligence / App Intents / Foundation Models docs for iOS 27 & macOS 27 (Siri AI Developer Preview notes apply to 27.3+ APIs).

## Examples (0 of 13 bottled)

01. **Tip-copy dataset** — planned · host `Honorarium` · `01-tip-copy-dataset`
02. **Unlock blurb metric** — planned · host `Honorarium` · `02-unlock-blurb-metric`
03. **Cross-chain split fairness eval** — planned · host `Hashpurse` · `03-split-fairness-eval`
04. **Multi-chain bounty scope rubric** — planned · host `Hashpurse` · `04-bounty-scope-rubric`
05. **Settlement accuracy eval** — planned · host `Chitbook` · `05-settlement-accuracy-eval`
06. **IOU rewrite judge** — planned · host `Chitbook` · `06-iou-rewrite-judge`
07. **Seal prose eval** — planned · host `Deedmark` · `07-seal-prose-eval`
08. **Duplicate seal rate** — planned · host `Deedmark` · `08-duplicate-seal-rate`
09. **ScoreCard calibration** — planned · host `Painted Bench` · `09-scorecard-calibration`
10. **Critique safety eval** — planned · host `Painted Bench` · `10-critique-safety-eval`
11. **Entitlement copy regression** — planned · host `Honorarium` · `11-entitlement-copy-regression`
12. **Chit summary variance** — planned · host `Chitbook` · `12-chit-summary-variance`
13. **Bench on-device vs PCC** — planned · host `Painted Bench` · `13-bench-onddevice-vs-pcc`

## What each scenario adds

| Slot | Host | Idiom focus |
| --- | --- | --- |
| 01 | Honorarium | Evaluation dataset + samples |
| 02 | Honorarium | custom evaluator / rubric |
| 03 | Hashpurse | Evaluations dataset with multi-chain gold legs |
| 04 | Hashpurse | Swift Testing + Evaluations requiring ChainID presence |
| 05 | Chitbook | exact-match evaluator on Generable |
| 06 | Chitbook | model-backed evaluator |
| 07 | Deedmark | structural rubric on Generable CertificateDraft |
| 08 | Deedmark | agent-path evaluation metric |
| 09 | Painted Bench | reasoningLevel sweep in Evaluations |
| 10 | Painted Bench | safety evaluator suite |
| 11 | Honorarium | CI-friendly evaluation target |
| 12 | Chitbook | repeat-N evaluation reporting |
| 13 | Painted Bench | paired model comparison report |

Scenario folders and kit leaves are created when bottling begins. See [ARCHITECTURE.md](../../ARCHITECTURE.md).
