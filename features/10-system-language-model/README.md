# SystemLanguageModel sessions, instructions, and availability

On-device LanguageModelSession, instructions, and availability checks.

Status: **0 of 13 bottled** (catalog spec only).

Official direction: Apple Intelligence / App Intents / Foundation Models docs for iOS 27 & macOS 27 (Siri AI Developer Preview notes apply to 27.3+ APIs).

## Examples (0 of 13 bottled)

01. **Belém tip-copy session** — planned · host `Honorarium` · `01-belem-tip-copy-session`
02. **Kyoto availability guard** — planned · host `Honorarium` · `02-kyoto-availability-guard`
03. **Multi-chain bounty brief instructions** — planned · host `Hashpurse` · `03-bounty-brief-instructions`
04. **Lagos Lightning transcript resume** — planned · host `Hashpurse` · `04-lagos-transcript-resume`
05. **Fabriano spoken tally** — planned · host `Chitbook` · `05-fabriano-spoken-tally`
06. **Tbilisi guardrail note** — planned · host `Chitbook` · `06-tbilisi-guardrail-note`
07. **Dawn seal citation style** — planned · host `Deedmark` · `07-dawn-seal-citation-style`
08. **Accra availability unavailable UI** — planned · host `Deedmark` · `08-accra-availability-unavailable-ui`
09. **Albertina medium instructions** — planned · host `Painted Bench` · `09-albertina-medium-instructions`
10. **Mapo session prewarm** — planned · host `Painted Bench` · `10-mapo-prewarm`
11. **Bergen tip thanks** — planned · host `Honorarium` · `11-bergen-tip-thanks`
12. **La Paz IOU rewrite** — planned · host `Chitbook` · `12-la-paz-iou-rewrite`
13. **Chiang Mai fee-table context budget** — planned · host `Hashpurse` · `13-chiang-mai-context-budget`

## What each scenario adds

| Slot | Host | Idiom focus |
| --- | --- | --- |
| 01 | Honorarium | LanguageModelSession(model: .default) + Instructions |
| 02 | Honorarium | SystemLanguageModel.default.availability switch |
| 03 | Hashpurse | Instructions requiring ChainID fields in prose |
| 04 | Hashpurse | LanguageModelSession(model:transcript:) preserving chain context |
| 05 | Chitbook | session.respond(to:) String |
| 06 | Chitbook | catch LanguageModelSession.GenerationError |
| 07 | Deedmark | long Instructions block, still on-device |
| 08 | Deedmark | availability == .unavailable branching |
| 09 | Painted Bench | factory building Instructions from Rubric |
| 10 | Painted Bench | session.prewarm() / prefetch patterns |
| 11 | Honorarium | single-turn respond with style constraints in prompt |
| 12 | Chitbook | multi-turn session.append + respond |
| 13 | Hashpurse | token/context check before large FeeQuote tables |

Scenario folders and kit leaves are created when bottling begins. See [ARCHITECTURE.md](../../ARCHITECTURE.md).
