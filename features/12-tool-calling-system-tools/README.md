# Tool calling and system tools (Vision and Spotlight)

Tool protocol, custom tools, and system Vision / Spotlight tools.

Status: **0 of 13 bottled** (catalog spec only).

Official direction: Apple Intelligence / App Intents / Foundation Models docs for iOS 27 & macOS 27 (Siri AI Developer Preview notes apply to 27.3+ APIs).

## Examples (0 of 13 bottled)

01. **Entitlement lookup tool** — planned · host `Honorarium` · `01-entitlement-lookup-tool`
02. **Product catalog tool** — planned · host `Honorarium` · `02-product-catalog-tool`
03. **Wallet balance tool** — planned · host `Hashpurse` · `03-wallet-balance-tool`
04. **Spotlight bounty search** — planned · host `Hashpurse` · `04-spotlight-bounty-search`
05. **Chit find tool** — planned · host `Chitbook` · `05-chit-find-tool`
06. **Settlement apply tool** — planned · host `Chitbook` · `06-settlement-apply-tool`
07. **Vision evidence tool** — planned · host `Deedmark` · `07-vision-evidence-tool`
08. **Spotlight certificate tool** — planned · host `Deedmark` · `08-spotlight-certificate-tool`
09. **Vision work assay tool** — planned · host `Assay Bench` · `09-vision-work-assay-tool`
10. **Rubric fetch tool** — planned · host `Assay Bench` · `10-rubric-fetch-tool`
11. **Tip jar tool parallel calls** — planned · host `Honorarium` · `11-tip-jar-tool-parallel`
12. **IOU Spotlight hybrid** — planned · host `Chitbook` · `12-iou-spotlight-hybrid`
13. **Escrow status tool** — planned · host `Hashpurse` · `13-escrow-status-tool`

## What each scenario adds

| Slot | Host | Idiom focus |
| --- | --- | --- |
| 01 | Honorarium | struct EntitlementLookup: Tool |
| 02 | Honorarium | Tool arguments @Generable |
| 03 | Hashpurse | Tool.call returning Generable |
| 04 | Hashpurse | system Spotlight tool in tools: array |
| 05 | Chitbook | Tool with string argument |
| 06 | Chitbook | mutating tool with confirmation elsewhere |
| 07 | Deedmark | system Vision tool enabled on session |
| 08 | Deedmark | Spotlight + custom revoke tool together |
| 09 | Assay Bench | Vision tool + custom RubricTool |
| 10 | Assay Bench | Tool name/description tuned for model selection |
| 11 | Honorarium | multiple tools; model may call more than one |
| 12 | Chitbook | system + app tools in one session |
| 13 | Hashpurse | Tool returning enum-like Generable status |

Scenario folders and kit leaves are created when bottling begins. See [ARCHITECTURE.md](../../ARCHITECTURE.md).
