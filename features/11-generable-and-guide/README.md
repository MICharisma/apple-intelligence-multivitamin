# @Generable and @Guide structured output and streaming partials

Structured generation with guides and streaming partially generated values.

Status: **0 of 13 bottled** (catalog spec only).

Official direction: Apple Intelligence / App Intents / Foundation Models docs for iOS 27 & macOS 27 (Siri AI Developer Preview notes apply to 27.3+ APIs).

## Examples (0 of 13 bottled)

01. **Tip receipt @Generable** — planned · host `Honorarium` · `01-receipt-generable`
02. **Unlock blurb stream** — planned · host `Honorarium` · `02-unlock-blurb-stream`
03. **Cross-chain SplitPlan @Generable** — planned · host `Hashpurse` · `03-split-plan-generable`
04. **Cross-chain bounty risk partial** — planned · host `Hashpurse` · `04-bounty-risk-partial`
05. **Settlement proposal** — planned · host `Chitbook` · `05-settlement-proposal`
06. **IOU enum guide** — planned · host `Chitbook` · `06-iou-enum-guide`
07. **Certificate draft @Generable** — planned · host `Deedmark` · `07-certificate-draft-generable`
08. **Seal grade stream** — planned · host `Deedmark` · `08-seal-grade-stream`
09. **ScoreCard @Generable** — planned · host `Painted Bench` · `09-scorecard-generable`
10. **Critique paragraph stream** — planned · host `Painted Bench` · `10-critique-paragraph-stream`
11. **Patron tier suggest** — planned · host `Honorarium` · `11-patron-tier-suggest`
12. **Tally rewrite @Generable** — planned · host `Chitbook` · `12-tally-rewrite-generable`
13. **Comparison set @Generable** — planned · host `Painted Bench` · `13-comparison-set-generable`

## What each scenario adds

| Slot | Host | Idiom focus |
| --- | --- | --- |
| 01 | Honorarium | @Generable struct + @Guide(Regex/description) |
| 02 | Honorarium | streamResponse(generating:) for await partials |
| 03 | Hashpurse | @Guide on legs array + nested ChainID enum |
| 04 | Hashpurse | PartiallyGenerated optional ChainID fields |
| 05 | Chitbook | @Guide(.range) on numeric fields |
| 06 | Chitbook | @Guide on enum cases with descriptions |
| 07 | Deedmark | @Generable with nested EvidenceRef |
| 08 | Deedmark | UI binding to partial.grade? |
| 09 | Painted Bench | multiple @Guide numeric fields |
| 10 | Painted Bench | generating: String.self stream (or generable wrapper) |
| 11 | Honorarium | @Guide description disambiguating cases |
| 12 | Chitbook | @Guide instructing id passthrough |
| 13 | Painted Bench | nested @Generable arrays |

Scenario folders and kit leaves are created when bottling begins. See [ARCHITECTURE.md](../../ARCHITECTURE.md).
