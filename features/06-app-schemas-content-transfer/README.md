# App Schemas and cross-app content transfer

Typed App Schemas and transferring content between mega-apps.

Status: **0 of 13 bottled** (catalog spec only).

Official direction: Apple Intelligence / App Intents / Foundation Models docs for iOS 27 & macOS 27 (Siri AI Developer Preview notes apply to 27.3+ APIs).

## Examples (0 of 13 bottled)

01. **Honorarium→Deedmark entitlement proof** — planned · host `Honorarium` · `01-honorarium-to-deedmark-entitlement`
02. **Belém pack schema** — planned · host `Honorarium` · `02-belem-pack-schema`
03. **Hashpurse→Chitbook cross-chain remainder** — planned · host `Hashpurse` · `03-hashpurse-to-chitbook-bridge`
04. **Multi-chain bounty brief schema** — planned · host `Hashpurse` · `04-bounty-brief-schema`
05. **Chitbook settlement schema** — planned · host `Chitbook` · `05-chitbook-settlement-schema`
06. **Fabriano credit transfer** — planned · host `Chitbook` · `06-fabriano-credit-transfer`
07. **Deedmark→Hashpurse multi-chain seal** — planned · host `Deedmark` · `07-deedmark-to-hashpurse-seal`
08. **Evidence bundle schema** — planned · host `Deedmark` · `08-evidence-bundle-schema`
09. **Painted Bench→Deedmark score card** — planned · host `Painted Bench` · `09-painted-bench-to-deedmark-score`
10. **Rubric pack transfer** — planned · host `Painted Bench` · `10-rubric-pack-transfer`
11. **Patron member schema** — planned · host `Honorarium` · `11-patron-member-schema`
12. **IOU note schema** — planned · host `Chitbook` · `12-iou-note-schema`
13. **Comparison set schema** — planned · host `Painted Bench` · `13-comparison-set-schema`

## What each scenario adds

| Slot | Host | Idiom focus |
| --- | --- | --- |
| 01 | Honorarium | App Schema export of EntitlementReceipt |
| 02 | Honorarium | typed schema payload for UnlockPack |
| 03 | Hashpurse | Transferable DTO carrying ChainID + minor units |
| 04 | Hashpurse | App Schema import including Chain + SplitLeg graph |
| 05 | Chitbook | exportable SettlementEntry schema |
| 06 | Chitbook | intra-app schema transfer between desks |
| 07 | Deedmark | certificate → multi-chain bounty evidence schema |
| 08 | Deedmark | EvidenceBundle Assistive schema |
| 09 | Painted Bench | ScoreCard schema import on Deedmark |
| 10 | Painted Bench | Painted Bench → Honorarium schema bridge |
| 11 | Honorarium | QR/URL payload → entity creation |
| 12 | Chitbook | text drop → IOUNote schema |
| 13 | Painted Bench | multi-entity schema graph |

Scenario folders and kit leaves are created when bottling begins. See [ARCHITECTURE.md](../../ARCHITECTURE.md).
