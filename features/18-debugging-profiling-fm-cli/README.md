# Debugging, token/latency profiling, and the fm CLI

Instrumentation, token counts, latency, and macOS fm CLI recipes.

Status: **0 of 13 bottled** (catalog spec only).

Official direction: Apple Intelligence / App Intents / Foundation Models docs for iOS 27 & macOS 27 (Siri AI Developer Preview notes apply to 27.3+ APIs).

## Examples (0 of 13 bottled)

01. **Tip token count** — planned · host `Honorarium` · `01-tip-token-count`
02. **Unlock latency span** — planned · host `Honorarium` · `02-unlock-latency-span`
03. **Bounty transcript dump** — planned · host `Hashpurse` · `03-bounty-transcript-dump`
04. **fm CLI split repro** — planned · host `Hashpurse` · `04-fm-cli-split-repro`
05. **Chit token budget log** — planned · host `Chitbook` · `05-chit-token-budget-log`
06. **fm CLI IOU schema** — planned · host `Chitbook` · `06-fm-cli-iou-schema`
07. **Seal latency breakdown** — planned · host `Deedmark` · `07-seal-latency-breakdown`
08. **fm CLI certificate draft** — planned · host `Deedmark` · `08-fm-cli-certificate-draft`
09. **Assay token vs quality** — planned · host `Assay Bench` · `09-assay-token-vs-quality`
10. **fm CLI reasoning trace** — planned · host `Assay Bench` · `10-fm-cli-reasoning-trace`
11. **Honorarium debug menu** — planned · host `Honorarium` · `11-honorarium-debug-menu`
12. **Chitbook transcript diff** — planned · host `Chitbook` · `12-chitbook-transcript-diff`
13. **Assay fm batch** — planned · host `Assay Bench` · `13-assay-fm-batch`

## What each scenario adds

| Slot | Host | Idiom focus |
| --- | --- | --- |
| 01 | Honorarium | token counting API on instructions/prompt |
| 02 | Honorarium | os.signpost / continuous clock latency log |
| 03 | Hashpurse | transcript inspection helpers |
| 04 | Hashpurse | fm prompt/chat recipe in README |
| 05 | Chitbook | structured debug log of token counts |
| 06 | Chitbook | fm CLI --schema / structured output |
| 07 | Deedmark | per-phase latency profiling |
| 08 | Deedmark | fm CLI with saved prompt file |
| 09 | Assay Bench | token count correlated with eval score |
| 10 | Assay Bench | fm + reasoningLevel flags if exposed |
| 11 | Honorarium | #if DEBUG profiling overlay |
| 12 | Chitbook | transcript diff utility |
| 13 | Assay Bench | shell loop calling fm; results ingested by Evaluations |

Scenario folders and kit leaves are created when bottling begins. See [ARCHITECTURE.md](../../ARCHITECTURE.md).
