# Tool calling and system tools (Vision and Spotlight)

Tool protocol, custom tools, and system Vision / Spotlight tools.

Status: **0 of 13 bottled** (catalog spec only).

Official direction: Apple Intelligence / App Intents / Foundation Models docs for iOS 27 & macOS 27 (Siri AI Developer Preview notes apply to 27.3+ APIs).

## Examples (0 of 13 bottled)

01. **Entitlement lookup tool** — planned · host `Honorarium` · `01-entitlement-lookup-tool`
02. **Product catalog tool** — planned · host `Honorarium` · `02-product-catalog-tool`
03. **Per-chain wallet balance tool** — planned · host `Hashpurse` · `03-wallet-balance-tool`
04. **Spotlight bounty-by-chain search** — planned · host `Hashpurse` · `04-spotlight-bounty-search`
05. **Chit find tool** — planned · host `Chitbook` · `05-chit-find-tool`
06. **Settlement apply tool** — planned · host `Chitbook` · `06-settlement-apply-tool`
07. **Vision evidence tool** — planned · host `Deedmark` · `07-vision-evidence-tool`
08. **Spotlight certificate tool** — planned · host `Deedmark` · `08-spotlight-certificate-tool`
09. **Vision work bench tool** — planned · host `Painted Bench` · `09-vision-work-bench-tool`
10. **Rubric fetch tool** — planned · host `Painted Bench` · `10-rubric-fetch-tool`
11. **Tip jar tool parallel calls** — planned · host `Honorarium` · `11-tip-jar-tool-parallel`
12. **IOU Spotlight hybrid** — planned · host `Chitbook` · `12-iou-spotlight-hybrid`
13. **Per-chain escrow status tool** — planned · host `Hashpurse` · `13-escrow-status-tool`

## What each scenario adds

| Slot | Host | Idiom focus |
| --- | --- | --- |
| 01 | Honorarium | struct EntitlementLookup: Tool |
| 02 | Honorarium | Tool arguments @Generable |
| 03 | Hashpurse | Tool.call returning Generable [ChainBalance] |
| 04 | Hashpurse | Spotlight tool query including chain noun |
| 05 | Chitbook | Tool with string argument |
| 06 | Chitbook | mutating tool with confirmation elsewhere |
| 07 | Deedmark | system Vision tool enabled on session |
| 08 | Deedmark | Spotlight + custom revoke tool together |
| 09 | Painted Bench | Vision tool + custom RubricTool |
| 10 | Painted Bench | Tool name/description tuned for model selection |
| 11 | Honorarium | multiple tools; model may call more than one |
| 12 | Chitbook | system + app tools in one session |
| 13 | Hashpurse | Tool returning Generable status + ChainID |

Scenario folders and kit leaves are created when bottling begins. See [ARCHITECTURE.md](../../ARCHITECTURE.md).
