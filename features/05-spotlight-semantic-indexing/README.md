# Spotlight semantic indexing and onscreen awareness

IndexedEntity, semantic search, and onscreen content awareness.

Status: **0 of 13 bottled** (catalog spec only).

Official direction: Apple Intelligence / App Intents / Foundation Models docs for iOS 27 & macOS 27 (Siri AI Developer Preview notes apply to 27.3+ APIs).

## Examples (0 of 13 bottled)

01. **Lisbon pack IndexedEntity** — planned · host `Honorarium` · `01-lisbon-pack-indexed-entity`
02. **Cape Town entitlement index** — planned · host `Honorarium` · `02-cape-town-entitlement-index`
03. **Seoul multi-chain bounty index** — planned · host `Hashpurse` · `03-seoul-bounty-semantic`
04. **Wellington chain-address index** — planned · host `Hashpurse` · `04-wellington-wallet-index`
05. **Fabriano chit index** — planned · host `Chitbook` · `05-fabriano-chit-index`
06. **Tbilisi IOU reindex** — planned · host `Chitbook` · `06-tbilisi-iou-reindex`
07. **Kiyomizu certificate index** — planned · host `Deedmark` · `07-kiyomizu-certificate-index`
08. **Kiyomizu onscreen photo awareness** — planned · host `Deedmark` · `08-kiyomizu-onscreen-photo`
09. **Albertina work index** — planned · host `Painted Bench` · `09-albertina-work-index`
10. **Mapo scorecard index** — planned · host `Painted Bench` · `10-mapo-scorecard-index`
11. **Lyon offering onscreen** — planned · host `Honorarium` · `11-lyon-offering-onscreen`
12. **Accra evidence index** — planned · host `Deedmark` · `12-accra-evidence-index`
13. **Palermo poster onscreen** — planned · host `Painted Bench` · `13-palermo-poster-onscreen`

## What each scenario adds

| Slot | Host | Idiom focus |
| --- | --- | --- |
| 01 | Honorarium | IndexedEntity attributeSet customization |
| 02 | Honorarium | index() / deleteFromIndex() lifecycle |
| 03 | Hashpurse | IndexedEntity contentDescription mentioning ChainIDs |
| 04 | Hashpurse | IndexedEntity omits secrets; indexes ChainFamily only |
| 05 | Chitbook | IndexedEntity on ledger rows |
| 06 | Chitbook | bulk CSSearchableIndex bridge via IndexedEntity |
| 07 | Deedmark | IndexedEntity + AppEntity dual conformance |
| 08 | Deedmark | onscreen content / Transferable handoff notes |
| 09 | Painted Bench | semantic keywords for medium |
| 10 | Painted Bench | indexing derived summary strings |
| 11 | Honorarium | assistant schemas / onscreen entity publish |
| 12 | Deedmark | IndexedEntity on EvidenceBundle |
| 13 | Painted Bench | onscreen WorkOnBenchEntity resolution |

Scenario folders and kit leaves are created when bottling begins. See [ARCHITECTURE.md](../../ARCHITECTURE.md).
