# Image understanding with the on-device model

Feeding images into on-device sessions for evidence and critique.

Status: **0 of 13 bottled** (catalog spec only).

Official direction: Apple Intelligence / App Intents / Foundation Models docs for iOS 27 & macOS 27 (Siri AI Developer Preview notes apply to 27.3+ APIs).

## Examples (0 of 13 bottled)

01. **Guild shelf photo unlock** — planned · host `Honorarium` · `01-guild-shelf-photo-unlock`
02. **Fiddle atelier receipt scan** — planned · host `Honorarium` · `02-fiddle-atelier-receipt`
03. **Turbine photo → Base bounty** — planned · host `Hashpurse` · `03-turbine-blade-photo-bounty`
04. **Webtoon panel multi-chain purse** — planned · host `Hashpurse` · `04-webtoon-panel-purse`
05. **Fabriano sheet stack** — planned · host `Chitbook` · `05-fabriano-sheet-stack`
06. **Shearing mark card** — planned · host `Chitbook` · `06-shearing-mark-card`
07. **Dawn path photo seal** — planned · host `Deedmark` · `07-dawn-path-photo-seal`
08. **Marionette repair photo** — planned · host `Deedmark` · `08-marionette-repair-photo`
09. **Albertina impression read** — planned · host `Painted Bench` · `09-albertina-impression-read`
10. **Poster series triptych** — planned · host `Painted Bench` · `10-poster-series-triptych`
11. **Listening room setlist photo** — planned · host `Honorarium` · `11-listening-room-setlist`
12. **Still-house chalk tally** — planned · host `Chitbook` · `12-still-house-chalk`
13. **Civic maquette photo** — planned · host `Painted Bench` · `13-civic-maquette-photo`

## What each scenario adds

| Slot | Host | Idiom focus |
| --- | --- | --- |
| 01 | Honorarium | session prompt with image attachment |
| 02 | Honorarium | image + text dual prompt |
| 03 | Hashpurse | image → Generable BountyBrief with ChainID |
| 04 | Hashpurse | image understanding before multi-chain Tool.call |
| 05 | Chitbook | image → numeric Generable |
| 06 | Chitbook | image compared against entity fields |
| 07 | Deedmark | image-centric CertificateDraft generation |
| 08 | Deedmark | multi-image prompt |
| 09 | Painted Bench | image → ScoreCard Generable |
| 10 | Painted Bench | multi-image ComparisonSet |
| 11 | Honorarium | OCR-ish understanding via model, not VisionKit API alone |
| 12 | Chitbook | image → [TallyMarkDraft] |
| 13 | Painted Bench | image + rubric instructions together |

Scenario folders and kit leaves are created when bottling begins. See [ARCHITECTURE.md](../../ARCHITECTURE.md).
