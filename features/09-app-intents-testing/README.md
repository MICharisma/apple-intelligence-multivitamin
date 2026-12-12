# AppIntentsTesting for intents and queries

Out-of-process AppIntentsTesting scaffolding for agents (not product UI).

Status: **0 of 13 bottled** (catalog spec only).

Official direction: Apple Intelligence / App Intents / Foundation Models docs for iOS 27 & macOS 27 (Siri AI Developer Preview notes apply to 27.3+ APIs).

## Examples (0 of 13 bottled)

01. **Tip intent by name** — planned · host `Honorarium` · `01-tip-intent-by-name`
02. **Unlock parameter injection** — planned · host `Honorarium` · `02-unlock-parameter-injection`
03. **Bounty query by chain test** — planned · host `Hashpurse` · `03-bounty-query-test`
04. **Cross-chain split confirmation path** — planned · host `Hashpurse` · `04-split-confirmation-path`
05. **Chit enumerable test** — planned · host `Chitbook` · `05-chit-enumerable-test`
06. **IOU return value test** — planned · host `Chitbook` · `06-iou-return-value-test`
07. **Certificate intent test** — planned · host `Deedmark` · `07-certificate-intent-test`
08. **Revoke dialog test** — planned · host `Deedmark` · `08-revoke-dialog-test`
09. **Bench critique intent smoke** — planned · host `Painted Bench` · `09-bench-critique-intent-smoke`
10. **Rubric query miss** — planned · host `Painted Bench` · `10-rubric-query-miss`
11. **Entitlement gate test** — planned · host `Honorarium` · `11-entitlement-gate-test`
12. **Settlement pair test** — planned · host `Chitbook` · `12-settlement-pair-test`
13. **Multi-chain wallet stable ids** — planned · host `Hashpurse` · `13-wallet-enumerable-stable-ids`

## What each scenario adds

| Slot | Host | Idiom focus |
| --- | --- | --- |
| 01 | Honorarium | intent(named:in:) style out-of-process perform |
| 02 | Honorarium | setParameter type-erased entity id |
| 03 | Hashpurse | harness query with chain-scoped matching string |
| 04 | Hashpurse | confirmation injection for multi-leg ParameterSummary |
| 05 | Chitbook | enumerable query assertion |
| 06 | Chitbook | result value decoding in test |
| 07 | Deedmark | fixture entity identifiers in test plist |
| 08 | Deedmark | dialog snapshot assertion |
| 09 | Painted Bench | smoke perform expect success |
| 10 | Painted Bench | negative query test |
| 11 | Honorarium | expect throw / failure result |
| 12 | Chitbook | multi-parameter set before perform |
| 13 | Hashpurse | id stability for WalletEntity + ChainAddressEntity |

Scenario folders and kit leaves are created when bottling begins. See [ARCHITECTURE.md](../../ARCHITECTURE.md).
