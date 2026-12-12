# Siri AI tool intents and generable / transient entities

@AppIntent(.tool), visibility, @AppEntity(.generable), TransientAppEntity.

Status: **0 of 13 bottled** (catalog spec only).

Official direction: Apple Intelligence / App Intents / Foundation Models docs for iOS 27 & macOS 27 (Siri AI Developer Preview notes apply to 27.3+ APIs).

## Examples (0 of 13 bottled)

01. **Belém tip as tool** — planned · host `Honorarium` · `01-belem-tip-tool`
02. **Kyoto entitlement internal tool** — planned · host `Honorarium` · `02-kyoto-entitlement-internal`
03. **Turbine multi-leg release tool** — planned · host `Hashpurse` · `03-turbine-release-tool`
04. **Cross-chain split preview transient** — planned · host `Hashpurse` · `04-split-preview-transient`
05. **Chit balance tool** — planned · host `Chitbook` · `05-chit-balance-tool`
06. **IOU draft generable entity** — planned · host `Chitbook` · `06-iou-draft-generable-entity`
07. **Dawn seal tool** — planned · host `Deedmark` · `07-dawn-seal-tool`
08. **Draft certificate transient** — planned · host `Deedmark` · `08-draft-certificate-transient`
09. **Start bench critique tool** — planned · host `Painted Bench` · `09-start-bench-critique-tool`
10. **Score partial generable entity** — planned · host `Painted Bench` · `10-score-partial-generable-entity`
11. **Restore purchases internal** — planned · host `Honorarium` · `11-restore-purchases-internal`
12. **Settle pair tool** — planned · host `Chitbook` · `12-settle-pair-tool`
13. **Multi-chain payout memo generable** — planned · host `Hashpurse` · `13-payout-memo-generable`

## What each scenario adds

| Slot | Host | Idiom focus |
| --- | --- | --- |
| 01 | Honorarium | @AppIntent(.tool) with rich IntentDescription |
| 02 | Honorarium | static var visibility: .internal |
| 03 | Hashpurse | @AppIntent(.tool) with ChainAddress entity parameters |
| 04 | Hashpurse | TransientAppEntity draft SplitPlan with [SplitLeg] |
| 05 | Chitbook | tool intent ReturnsValue without OpensIntent |
| 06 | Chitbook | @AppEntity(.generable) on IOUDraftEntity |
| 07 | Deedmark | @AppIntent(.tool) preferring foreground app context |
| 08 | Deedmark | TransientAppEntity + separate commit tool |
| 09 | Painted Bench | @AppIntent(.tool) metadata titles for parameters |
| 10 | Painted Bench | @AppEntity(.generable) nested properties |
| 11 | Honorarium | internal tool omitted from App Shortcuts |
| 12 | Chitbook | two-entity tool parameters |
| 13 | Hashpurse | @AppEntity(.generable) with guided ChainID fields |

Scenario folders and kit leaves are created when bottling begins. See [ARCHITECTURE.md](../../ARCHITECTURE.md).
