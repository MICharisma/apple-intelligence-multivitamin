# AppEntity modeling and EntityQuery variants

AppEntity, EntityQuery, EntityStringQuery, EnumerableEntityQuery.

Status: **0 of 13 bottled** (catalog spec only).

Official direction: Apple Intelligence / App Intents / Foundation Models docs for iOS 27 & macOS 27 (Siri AI Developer Preview notes apply to 27.3+ APIs).

## Examples (0 of 13 bottled)

01. **Lisbon offering entity** — planned · host `Honorarium` · `01-lisbon-offering-entity`
02. **Cape Town patron string query** — planned · host `Honorarium` · `02-cape-town-patron-string-query`
03. **Reykjavík multi-chain wallet enumerable** — planned · host `Hashpurse` · `03-reykjavik-wallet-enumerable`
04. **Seoul bounty-by-chain property query** — planned · host `Hashpurse` · `04-seoul-bounty-property-query`
05. **Fabriano chit entity** — planned · host `Chitbook` · `05-fabriano-chit-entity`
06. **Tbilisi counterparty string query** — planned · host `Chitbook` · `06-tbilisi-counterparty-string`
07. **Kiyomizu certificate query** — planned · host `Deedmark` · `07-kiyomizu-certificate-query`
08. **Wellington evidence enumerable** — planned · host `Deedmark` · `08-wellington-evidence-enumerable`
09. **Albertina work entity** — planned · host `Painted Bench` · `09-albertina-work-entity`
10. **Buenos Aires rubric query** — planned · host `Painted Bench` · `10-buenos-aires-rubric-query`
11. **Bergen entitlement property query** — planned · host `Honorarium` · `11-bergen-entitlement-property`
12. **La Paz tally enumerable** — planned · host `Chitbook` · `12-la-paz-tally-enumerable`
13. **Tallinn signer + chain string query** — planned · host `Hashpurse` · `13-tallinn-signer-string`

## What each scenario adds

| Slot | Host | Idiom focus |
| --- | --- | --- |
| 01 | Honorarium | AppEntity + EntityQuery defaultQuery results |
| 02 | Honorarium | EntityStringQuery entities(matching:) |
| 03 | Hashpurse | EnumerableEntityQuery over WalletEntity with nested ChainAddress |
| 04 | Hashpurse | EntityPropertyQuery comparing chainID + minorUnitAmount |
| 05 | Chitbook | displayRepresentation computed from domain state |
| 06 | Chitbook | EntityStringQuery with normalized folding |
| 07 | Deedmark | suggestedEntities() for recents |
| 08 | Deedmark | AppEnum + EnumerableEntityQuery together |
| 09 | Painted Bench | defaultQuery entities(for: [ID]) |
| 10 | Painted Bench | EntityStringQuery returning ranked matches |
| 11 | Honorarium | EntityPropertyQuery equality on productID |
| 12 | Chitbook | small-N EnumerableEntityQuery |
| 13 | Hashpurse | EntityStringQuery matching signer name or ChainAddress display |

Scenario folders and kit leaves are created when bottling begins. See [ARCHITECTURE.md](../../ARCHITECTURE.md).
