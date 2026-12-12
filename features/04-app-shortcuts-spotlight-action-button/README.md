# AppShortcutsProvider, phrases, Spotlight, and Action Button

App Shortcuts phrases, Spotlight invocation, Action Button intents.

Status: **0 of 13 bottled** (catalog spec only).

Official direction: Apple Intelligence / App Intents / Foundation Models docs for iOS 27 & macOS 27 (Siri AI Developer Preview notes apply to 27.3+ APIs).

## Examples (0 of 13 bottled)

01. **Lisbon tip phrases** — planned · host `Honorarium` · `01-lisbon-tip-phrases`
02. **Kyoto unlock Spotlight** — planned · host `Honorarium` · `02-kyoto-unlock-spotlight`
03. **Reykjavík Action Button Base bounty** — planned · host `Hashpurse` · `03-reykjavik-action-button-bounty`
04. **Lagos multi-chain split phrases** — planned · host `Hashpurse` · `04-lagos-split-phrases`
05. **Fabriano credit shortcut** — planned · host `Chitbook` · `05-fabriano-credit-shortcut`
06. **Lucanas settle Spotlight** — planned · host `Chitbook` · `06-lucanas-settle-spotlight`
07. **Kiyomizu seal phrases** — planned · host `Deedmark` · `07-kiyomizu-seal-phrases`
08. **Accra agent-report Action Button** — planned · host `Deedmark` · `08-accra-agent-report-button`
09. **Albertina bench phrases** — planned · host `Painted Bench` · `09-albertina-bench-phrases`
10. **Cape Town listening Spotlight** — planned · host `Painted Bench` · `10-cape-town-listening-spotlight`
11. **Oaxaca tip Action Button** — planned · host `Honorarium` · `11-oaxaca-tip-action-button`
12. **Haarlem tally phrases** — planned · host `Chitbook` · `12-haarlem-tally-phrases`
13. **Chiang Mai Solana escrow Spotlight** — planned · host `Hashpurse` · `13-chiang-mai-escrow-spotlight`

## What each scenario adds

| Slot | Host | Idiom focus |
| --- | --- | --- |
| 01 | Honorarium | AppShortcut phrases: "Tip \(.applicationName) Belém jar" |
| 02 | Honorarium | shortTitle + systemImageName on AppShortcut |
| 03 | Hashpurse | Action Button intent with default ChainID parameter value |
| 04 | Hashpurse | phrases with \($host) and \($chain) tokens |
| 05 | Chitbook | AppShortcut with fixed parameter values via init |
| 06 | Chitbook | multiple phrase localizations |
| 07 | Deedmark | \(.applicationName) required phrase pattern |
| 08 | Deedmark | Action Button + suggestedEntities prefill |
| 09 | Painted Bench | typed entity in phrase |
| 10 | Painted Bench | keywords on AppShortcut |
| 11 | Honorarium | parameterSummary + Action Button fixed tip |
| 12 | Chitbook | AppShortcutsProvider in a framework target |
| 13 | Hashpurse | human title including chain noun vs internal type name |

Scenario folders and kit leaves are created when bottling begins. See [ARCHITECTURE.md](../../ARCHITECTURE.md).
