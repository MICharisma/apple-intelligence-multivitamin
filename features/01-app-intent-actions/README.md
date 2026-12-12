# App Intent actions, parameters, and return values

Core AppIntent perform(), @Parameter, and IntentResult shapes.

Status: **0 of 13 bottled** (catalog spec only).

Official direction: Apple Intelligence / App Intents / Foundation Models docs for iOS 27 & macOS 27 (Siri AI Developer Preview notes apply to 27.3+ APIs).

## Examples (0 of 13 bottled)

01. **Lisbon Belém tip jar** — planned · host `Honorarium` · `01-lisbon-belem-tip-jar`
02. **Kyoto koto unlock pack** — planned · host `Honorarium` · `02-kyoto-koto-unlock-pack`
03. **Reykjavík Base bounty post** — planned · host `Hashpurse` · `03-reykjavik-turbine-bounty-post`
04. **Seoul cross-chain split plan** — planned · host `Hashpurse` · `04-seoul-webtoon-split-plan`
05. **Fabriano damp-pack credit** — planned · host `Chitbook` · `05-fabriano-damp-pack-credit`
06. **Tbilisi quince IOU** — planned · host `Chitbook` · `06-tbilisi-quince-iou`
07. **Kiyomizu dawn seal** — planned · host `Deedmark` · `07-kiyomizu-dawn-seal`
08. **Accra silt-report certificate** — planned · host `Deedmark` · `08-accra-silt-report-cert`
09. **Albertina impression assay** — planned · host `Painted Bench` · `09-albertina-impression-assay`
10. **Cape Town arrangement score** — planned · host `Painted Bench` · `10-cape-town-arrangement-score`
11. **Bergen boatwright tip-hour** — planned · host `Honorarium` · `11-bergen-boatwright-tip-hour`
12. **Lucanas second-card settle** — planned · host `Chitbook` · `12-lucanas-second-card-settle`
13. **Wellington Lightning tip-out** — planned · host `Hashpurse` · `13-wellington-ferry-payout`

## What each scenario adds

| Slot | Host | Idiom focus |
| --- | --- | --- |
| 01 | Honorarium | struct TipBelémJar: AppIntent with Decimal @Parameter and .result(dialog:) |
| 02 | Honorarium | async throws perform() mapping Product.PurchaseError into IntentError.message |
| 03 | Hashpurse | AppIntent with ChainID AppEnum @Parameter + OpensIntent |
| 04 | Hashpurse | @Parameter var legs: [SplitLegEntity] each carrying ChainAddress |
| 05 | Chitbook | IntentResult & ReturnsValue<Int> |
| 06 | Chitbook | @Parameter(default:) optional String plus Entity parameter |
| 07 | Deedmark | combined ProvidesDialog & ReturnsValue<CertificateEntity> |
| 08 | Deedmark | AppEnum-backed @Parameter for SealGrade |
| 09 | Painted Bench | perform() returning .result(value:) of a draft ScoreCard id |
| 10 | Painted Bench | heavy parameter metadata titles/descriptions without tool trait yet |
| 11 | Honorarium | custom @Parameter constrained(to: .greaterThan(0)) |
| 12 | Chitbook | nested entity parameter representing a pair of chit ids |
| 13 | Hashpurse | @MainActor AppIntent mutating @Observable MultiChainWalletStore |

Scenario folders and kit leaves are created when bottling begins. See [ARCHITECTURE.md](../../ARCHITECTURE.md).
