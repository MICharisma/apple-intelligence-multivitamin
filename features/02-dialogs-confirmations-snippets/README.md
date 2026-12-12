# Dialogs, confirmations, and SwiftUI result snippets

RequestConfirmation, dialog strings, and SnippetIntent / SwiftUI results.

Status: **0 of 13 bottled** (catalog spec only).

Official direction: Apple Intelligence / App Intents / Foundation Models docs for iOS 27 & macOS 27 (Siri AI Developer Preview notes apply to 27.3+ APIs).

## Examples (0 of 13 bottled)

01. **Oaxaca mold unlock confirm** — planned · host `Honorarium` · `01-oaxaca-mold-unlock-confirm`
02. **Lyon family seat dialog** — planned · host `Honorarium` · `02-lyon-family-seat-dialog`
03. **Buenos Aires Ethereum/Base split confirm** — planned · host `Hashpurse` · `03-buenos-aires-festival-split-confirm`
04. **Lagos Lightning tip snippet** — planned · host `Hashpurse` · `04-lagos-radio-tip-snippet`
05. **Haarlem bite tally dialog** — planned · host `Chitbook` · `05-haarlem-bite-tally-dialog`
06. **Arequipa kilo-credit snippet** — planned · host `Chitbook` · `06-arequipa-kilo-credit-snippet`
07. **Lyon repair-thread confirm** — planned · host `Deedmark` · `07-lyon-repair-thread-confirm`
08. **Accra revoke-seal dialog** — planned · host `Deedmark` · `08-accra-revoke-seal-dialog`
09. **Mapo panel score snippet** — planned · host `Painted Bench` · `09-mapo-panel-score-snippet`
10. **Vienna impression dialog** — planned · host `Painted Bench` · `10-vienna-impression-dialog`
11. **Tallinn fiddle tip confirm** — planned · host `Honorarium` · `11-tallinn-fiddle-tip-confirm`
12. **Qamsar still settle snippet** — planned · host `Chitbook` · `12-qamsar-still-settle-snippet`
13. **Chiang Mai Solana escrow confirm** — planned · host `Hashpurse` · `13-chiang-mai-escrow-confirm`

## What each scenario adds

| Slot | Host | Idiom focus |
| --- | --- | --- |
| 01 | Honorarium | perform() calls requestConfirmation(resultActionName:dialog:) |
| 02 | Honorarium | IntentDialog(stringLiteral:) with \(member.name) interpolation |
| 03 | Hashpurse | NeedsConfirmation summarizing per-leg chain + fee |
| 04 | Hashpurse | SnippetIntent showing LightningInvoice + Base ChainAddress legs |
| 05 | Chitbook | ProvidesDialog only, no UI snippet |
| 06 | Chitbook | result(value:snippetIntent:) |
| 07 | Deedmark | confirmation dialog listing entity display representations |
| 08 | Deedmark | static let isDiscoverable + confirmation for destructive intent |
| 09 | Painted Bench | SwiftUI Chart-free meter strip inside SnippetIntent view |
| 10 | Painted Bench | dialog then OpensIntent to StartBenchCritiqueIntent |
| 11 | Honorarium | LocalizedStringResource confirmation action name |
| 12 | Chitbook | SnippetIntent with side-by-side Text rows |
| 13 | Hashpurse | dialog ParameterSummary including FeeQuote + ConfirmationPolicy |

Scenario folders and kit leaves are created when bottling begins. See [ARCHITECTURE.md](../../ARCHITECTURE.md).
