# Agentic flows, DynamicProfile, and context management

Combining on-device and PCC models with DynamicProfile and context budgets.

Status: **0 of 13 bottled** (catalog spec only).

Official direction: Apple Intelligence / App Intents / Foundation Models docs for iOS 27 & macOS 27 (Siri AI Developer Preview notes apply to 27.3+ APIs).

## Examples (0 of 13 bottled)

01. **DynamicProfile unlock agent** — planned · host `Honorarium` · `01-dynamic-profile-unlock`
02. **Tip-then-entitle agent** — planned · host `Honorarium` · `02-tip-then-entitle-agent`
03. **Bounty evidence multi-chain agent** — planned · host `Hashpurse` · `03-bounty-evidence-agent`
04. **Cross-chain split negotiation agent** — planned · host `Hashpurse` · `04-split-negotiation-agent`
05. **Shift-close agent** — planned · host `Chitbook` · `05-shift-close-agent`
06. **Context budget agent** — planned · host `Chitbook` · `06-context-budget-agent`
07. **Seal ceremony agent** — planned · host `Deedmark` · `07-seal-ceremony-agent`
08. **Duplicate seal guard agent** — planned · host `Deedmark` · `08-duplicate-seal-guard-agent`
09. **Bench release agent** — planned · host `Painted Bench` · `09-bench-release-agent`
10. **Comparison agent** — planned · host `Painted Bench` · `10-comparison-agent`
11. **Family seat agent** — planned · host `Honorarium` · `11-family-seat-agent`
12. **IOU bridge agent** — planned · host `Chitbook` · `12-iou-bridge-agent`
13. **Loom Solana escrow agent** — planned · host `Hashpurse` · `13-loom-escrow-agent`

## What each scenario adds

| Slot | Host | Idiom focus |
| --- | --- | --- |
| 01 | Honorarium | DynamicProfile swap mid LanguageModelSession |
| 02 | Honorarium | tool-calling loop with stop condition |
| 03 | Hashpurse | on-device tools → PCC handoff choosing ChainIDs |
| 04 | Hashpurse | profile per phase: route chains vs draft fees |
| 05 | Chitbook | multi-tool agent with context trimming |
| 06 | Chitbook | context size check + summarize-then-continue |
| 07 | Deedmark | human confirmation gate inside agent loop |
| 08 | Deedmark | retrieval before write tools |
| 09 | Painted Bench | confidence-gated DynamicProfile |
| 10 | Painted Bench | transcript compaction strategy |
| 11 | Honorarium | guardrail tool + model instructions |
| 12 | Chitbook | cross-app suggestion without kit import |
| 13 | Hashpurse | state machine keyed by ChainID + DynamicProfile |

Scenario folders and kit leaves are created when bottling begins. See [ARCHITECTURE.md](../../ARCHITECTURE.md).
