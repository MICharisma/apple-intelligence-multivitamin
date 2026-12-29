# Catalog

Planned roster for Apple Intelligence Multivitamin: **18 features × 13 examples = 234**. All slots are `planned` in PR #1 — no implementation code yet.

Hosts: **Honorarium** · **Hashpurse** · **Chitbook** · **Deedmark** · **Painted Bench**. See [APPS.md](APPS.md).

Machine-readable twin: [`multivitamin.json`](multivitamin.json).

## 01. App Intent actions, parameters, and return values

Core AppIntent perform(), @Parameter, and IntentResult shapes.

Covers: `AppIntent`, `@Parameter`, `IntentResult`, `OpensIntent`, `ReturnsValue`, `ProvidesDialog`

| Slot | Example | Host | Setting | Swift / API idiom |
| --- | --- | --- | --- | --- |
| 01 | **Lisbon Belém tip jar** (`01-lisbon-belem-tip-jar`) | Honorarium | Pastelaria Belém, Lisbon | struct TipBelémJar: AppIntent with Decimal @Parameter and .result(dialog:) |
| 02 | **Kyoto koto unlock pack** (`02-kyoto-koto-unlock-pack`) | Honorarium | Koto Workshop, Kyoto | async throws perform() mapping Product.PurchaseError into IntentError.message |
| 03 | **Reykjavík Base bounty post** (`03-reykjavik-turbine-bounty-post`) | Hashpurse | Hellisheiði Turbine Desk, Reykjavík | AppIntent with ChainID AppEnum @Parameter + OpensIntent |
| 04 | **Seoul cross-chain split plan** (`04-seoul-webtoon-split-plan`) | Hashpurse | Mapo Webtoon Bench, Seoul | @Parameter var legs: [SplitLegEntity] each carrying ChainAddress |
| 05 | **Fabriano damp-pack credit** (`05-fabriano-damp-pack-credit`) | Chitbook | Fabriano Mill Desk, Italy | IntentResult & ReturnsValue<Int> |
| 06 | **Tbilisi quince IOU** (`06-tbilisi-quince-iou`) | Chitbook | Vera District Print Room, Tbilisi | @Parameter(default:) optional String plus Entity parameter |
| 07 | **Kiyomizu dawn seal** (`07-kiyomizu-dawn-seal`) | Deedmark | Kiyomizu Dawn Sweep Network, Kyoto | combined ProvidesDialog & ReturnsValue<CertificateEntity> |
| 08 | **Accra silt-report certificate** (`08-accra-silt-report-cert`) | Deedmark | Accra Drainage Desk | AppEnum-backed @Parameter for SealGrade |
| 09 | **Albertina impression assay** (`09-albertina-impression-assay`) | Painted Bench | Albertina Bench, Vienna | perform() returning .result(value:) of a draft ScoreCard id |
| 10 | **Cape Town arrangement score** (`10-cape-town-arrangement-score`) | Painted Bench | District Six Listening Room, Cape Town | heavy parameter metadata titles/descriptions without tool trait yet |
| 11 | **Bergen boatwright tip-hour** (`11-bergen-boatwright-tip-hour`) | Honorarium | Bergen Boatwright Shed | custom @Parameter constrained(to: .greaterThan(0)) |
| 12 | **Lucanas second-card settle** (`12-lucanas-second-card-settle`) | Chitbook | Lucanas Shearing Nail, Peru | nested entity parameter representing a pair of chit ids |
| 13 | **Wellington Lightning tip-out** (`13-wellington-ferry-payout`) | Hashpurse | Wellington Ferry Co-op | @MainActor AppIntent mutating @Observable MultiChainWalletStore |

<details>
<summary>Scenario blurbs (01-app-intent-actions)</summary>

- **01. Lisbon Belém tip jar** — Inês Carvalho tips the Christmas counter €3 via a TipBelémJar intent that takes a Decimal @Parameter and returns ProvidesDialog.
- **02. Kyoto koto unlock pack** — Haruto Mori unlocks the advanced fingering pack; perform() throws a typed StoreKit error mapped to IntentError.
- **03. Reykjavík Base bounty post** — Sigríður Jónsdóttir posts a blade-repair bounty funded on simulated Base; @Parameter includes ChainID and returns OpensIntent to the bounty detail.
- **04. Seoul cross-chain split plan** — Ji-woo Park creates a three-way panel-cleanup split with SplitLeg entities paying Solana, Lightning, and Base addresses.
- **05. Fabriano damp-pack credit** — Chiara Fioravanti issues a shift credit in sheets; returns ReturnsValue<Int> for the new balance.
- **06. Tbilisi quince IOU** — Nino Beridze records an IOU to Oliwia Wróbel with an optional note parameter defaulting to empty.
- **07. Kiyomizu dawn seal** — Aiko Tanaka mints a dawn-sweep certificate from an EvidenceBundle entity and returns a dialog + value.
- **08. Accra silt-report certificate** — Kwame Mensah certifies an agent-filed silt report using an enum @Parameter for seal grade.
- **09. Albertina impression assay** — Elif Berger starts an assay on impression ALB-441 with a perform that returns a ContinuableIntent-style follow-up stub description.
- **10. Cape Town arrangement score** — Thandiwe Nkosi scores a highlife arrangement; uses @Parameter(title:description:) richly for Siri.
- **11. Bergen boatwright tip-hour** — Lars Haugen tips for an extra lofting hour using a Measurement-backed parameter wrapper encoded as Double minutes.
- **12. Lucanas second-card settle** — Marisol Quispe settles two IOUs in one intent via a PairSettlement parameter struct that is Codable/Transferable-flavored as AppEntity.
- **13. Wellington Lightning tip-out** — Aroha Tamati releases a crew tip-out as simulated Lightning invoices with BTC on-chain fallback; @MainActor updates an observable multi-chain purse.

</details>

## 02. Dialogs, confirmations, and SwiftUI result snippets

RequestConfirmation, dialog strings, and SnippetIntent / SwiftUI results.

Covers: `requestConfirmation`, `IntentDialog`, `ShowsSnippetIntent`, `SnippetIntent`, `SwiftUI result views`

| Slot | Example | Host | Setting | Swift / API idiom |
| --- | --- | --- | --- | --- |
| 01 | **Oaxaca mold unlock confirm** (`01-oaxaca-mold-unlock-confirm`) | Honorarium | Oaxaca Clay Guild shopfront | perform() calls requestConfirmation(resultActionName:dialog:) |
| 02 | **Lyon family seat dialog** (`02-lyon-family-seat-dialog`) | Honorarium | Lyon Marionette Coop | IntentDialog(stringLiteral:) with \(member.name) interpolation |
| 03 | **Buenos Aires Ethereum/Base split confirm** (`03-buenos-aires-festival-split-confirm`) | Hashpurse | Palermo Print Collective, Buenos Aires | NeedsConfirmation summarizing per-leg chain + fee |
| 04 | **Lagos Lightning tip snippet** (`04-lagos-radio-tip-snippet`) | Hashpurse | Lagos Market Radio | SnippetIntent showing LightningInvoice + Base ChainAddress legs |
| 05 | **Haarlem bite tally dialog** (`05-haarlem-bite-tally-dialog`) | Chitbook | Haarlem Bite Bench | ProvidesDialog only, no UI snippet |
| 06 | **Arequipa kilo-credit snippet** (`06-arequipa-kilo-credit-snippet`) | Chitbook | Arequipa Scour Shed | result(value:snippetIntent:) |
| 07 | **Lyon repair-thread confirm** (`07-lyon-repair-thread-confirm`) | Deedmark | Lyon Marionette Coop | confirmation dialog listing entity display representations |
| 08 | **Accra revoke-seal dialog** (`08-accra-revoke-seal-dialog`) | Deedmark | Accra Drainage Desk | static let isDiscoverable + confirmation for destructive intent |
| 09 | **Mapo panel score snippet** (`09-mapo-panel-score-snippet`) | Painted Bench | Mapo Concept Lab, Seoul | SwiftUI Chart-free meter strip inside SnippetIntent view |
| 10 | **Vienna impression dialog** (`10-vienna-impression-dialog`) | Painted Bench | Albertina Bench, Vienna | dialog then OpensIntent to StartBenchCritiqueIntent |
| 11 | **Tallinn fiddle tip confirm** (`11-tallinn-fiddle-tip-confirm`) | Honorarium | Tallinn Fiddle Atelier | LocalizedStringResource confirmation action name |
| 12 | **Qamsar still settle snippet** (`12-qamsar-still-settle-snippet`) | Chitbook | Qamsar Still House, Iran | SnippetIntent with side-by-side Text rows |
| 13 | **Chiang Mai Solana escrow confirm** (`13-chiang-mai-escrow-confirm`) | Hashpurse | Chiang Mai Loom Lab | dialog ParameterSummary including FeeQuote + ConfirmationPolicy |

<details>
<summary>Scenario blurbs (02-dialogs-confirmations-snippets)</summary>

- **01. Oaxaca mold unlock confirm** — Yaretzi Morales confirms a non-consumable mold unlock with requestConfirmation before StoreKit purchase.
- **02. Lyon family seat dialog** — Camille Dupont restores a shared family entitlement and shows a localized IntentDialog with interpolations.
- **03. Buenos Aires Ethereum/Base split confirm** — Lucía Fernández confirms a five-way festival tip-out that escrows on Ethereum and pays legs on Base before simulated release.
- **04. Lagos Lightning tip snippet** — Adaeze Okonkwo tips via a simulated Lightning invoice and shows a SwiftUI snippet of host splits settling to Base wallets.
- **05. Haarlem bite tally dialog** — Bram Visser hears a spoken dialog summarizing acid-bath favor tallies for the morning.
- **06. Arequipa kilo-credit snippet** — Sofía Huamán displays a SwiftUI kilo balance chip as the intent result.
- **07. Lyon repair-thread confirm** — Émile Renaud confirms sealing a certificate from a message thread after previewing attendees.
- **08. Accra revoke-seal dialog** — Ama Boateng revokes a silt certificate with a stern dialog and RequiresConfirmation habit.
- **09. Mapo panel score snippet** — Min-jun Lee returns a ScoreCard snippet with rubric meters after assay.
- **10. Vienna impression dialog** — Greta Lang dialog-only announces plate wear before offering a follow-up assay.
- **11. Tallinn fiddle tip confirm** — Liis Kask confirms a consumable extra-hour tip with a custom confirm label in Estonian/English.
- **12. Qamsar still settle snippet** — Parisa Karimi settles cook chits and shows a two-column before/after snippet.
- **13. Chiang Mai Solana escrow confirm** — Siriwan Chaiyasit confirms releasing loom-bounty escrow on simulated Solana with prioritization-fee quote in the dialog.

</details>

## 03. AppEntity modeling and EntityQuery variants

AppEntity, EntityQuery, EntityStringQuery, EnumerableEntityQuery.

Covers: `AppEntity`, `EntityQuery`, `EntityStringQuery`, `EnumerableEntityQuery`, `EntityProperty`

| Slot | Example | Host | Setting | Swift / API idiom |
| --- | --- | --- | --- | --- |
| 01 | **Lisbon offering entity** (`01-lisbon-offering-entity`) | Honorarium | Pastelaria Belém, Lisbon | AppEntity + EntityQuery defaultQuery results |
| 02 | **Cape Town patron string query** (`02-cape-town-patron-string-query`) | Honorarium | District Six Listening Room, Cape Town | EntityStringQuery entities(matching:) |
| 03 | **Reykjavík multi-chain wallet enumerable** (`03-reykjavik-wallet-enumerable`) | Hashpurse | Hellisheiði Turbine Desk, Reykjavík | EnumerableEntityQuery over WalletEntity with nested ChainAddress |
| 04 | **Seoul bounty-by-chain property query** (`04-seoul-bounty-property-query`) | Hashpurse | Mapo Webtoon Bench, Seoul | EntityPropertyQuery comparing chainID + minorUnitAmount |
| 05 | **Fabriano chit entity** (`05-fabriano-chit-entity`) | Chitbook | Fabriano Mill Desk, Italy | displayRepresentation computed from domain state |
| 06 | **Tbilisi counterparty string query** (`06-tbilisi-counterparty-string`) | Chitbook | Vera District Print Room, Tbilisi | EntityStringQuery with normalized folding |
| 07 | **Kiyomizu certificate query** (`07-kiyomizu-certificate-query`) | Deedmark | Kiyomizu Dawn Sweep Network, Kyoto | suggestedEntities() for recents |
| 08 | **Wellington evidence enumerable** (`08-wellington-evidence-enumerable`) | Deedmark | Wellington Ferry Co-op | AppEnum + EnumerableEntityQuery together |
| 09 | **Albertina work entity** (`09-albertina-work-entity`) | Painted Bench | Albertina Bench, Vienna | defaultQuery entities(for: [ID]) |
| 10 | **Buenos Aires rubric query** (`10-buenos-aires-rubric-query`) | Painted Bench | Palermo Poster Atelier, Buenos Aires | EntityStringQuery returning ranked matches |
| 11 | **Bergen entitlement property query** (`11-bergen-entitlement-property`) | Honorarium | Bergen Boatwright Shed | EntityPropertyQuery equality on productID |
| 12 | **La Paz tally enumerable** (`12-la-paz-tally-enumerable`) | Chitbook | La Paz Shawl Counter | small-N EnumerableEntityQuery |
| 13 | **Tallinn signer + chain string query** (`13-tallinn-signer-string`) | Hashpurse | Tallinn Open Firmware Desk | EntityStringQuery matching signer name or ChainAddress display |

<details>
<summary>Scenario blurbs (03-app-entities-and-queries)</summary>

- **01. Lisbon offering entity** — SeasonalOfferingEntity with @Property display and a default Query finding Christmas packs.
- **02. Cape Town patron string query** — PatronMemberEntity resolved by fuzzy stage-name via EntityStringQuery.
- **03. Reykjavík multi-chain wallet enumerable** — WalletEntity enumerable lists Hellisheiði purses; each wallet exposes ChainAddress children for Base and Ethereum.
- **04. Seoul bounty-by-chain property query** — BountyBriefEntity filtered with EntityPropertyQuery on status, funding ChainID, and lamports/wei minor units.
- **05. Fabriano chit entity** — ChitEntity with TypeDisplayRepresentation and custom DisplayRepresentation images.
- **06. Tbilisi counterparty string query** — CounterpartyEntity matched by Georgian transliteration strings.
- **07. Kiyomizu certificate query** — CertificateEntity query by seal date range using suggestedEntities.
- **08. Wellington evidence enumerable** — EvidenceKind as AppEnum plus EvidenceBundleEntity enumerable for the day’s attestations.
- **09. Albertina work entity** — WorkOnBenchEntity with IdentifierMode and stable IDs across launches.
- **10. Buenos Aires rubric query** — RubricEntity string query across Spanish titles for poster series.
- **11. Bergen entitlement property query** — EntitlementReceiptEntity filtered by product id property.
- **12. La Paz tally enumerable** — TallyMarkEntity enumerable for the handful of open spoken-markup IOUs.
- **13. Tallinn signer + chain string query** — SignerEntity resolved from git-author strings; query also accepts chain-scoped address fragments (0x… / sol:…).

</details>

## 04. AppShortcutsProvider, phrases, Spotlight, and Action Button

App Shortcuts phrases, Spotlight invocation, Action Button intents.

Covers: `AppShortcutsProvider`, `AppShortcut`, `phrases`, `Spotlight`, `Action Button`

| Slot | Example | Host | Setting | Swift / API idiom |
| --- | --- | --- | --- | --- |
| 01 | **Lisbon tip phrases** (`01-lisbon-tip-phrases`) | Honorarium | Pastelaria Belém, Lisbon | AppShortcut phrases: "Tip \(.applicationName) Belém jar" |
| 02 | **Kyoto unlock Spotlight** (`02-kyoto-unlock-spotlight`) | Honorarium | Koto Workshop, Kyoto | shortTitle + systemImageName on AppShortcut |
| 03 | **Reykjavík Action Button Base bounty** (`03-reykjavik-action-button-bounty`) | Hashpurse | Hellisheiði Turbine Desk, Reykjavík | Action Button intent with default ChainID parameter value |
| 04 | **Lagos multi-chain split phrases** (`04-lagos-split-phrases`) | Hashpurse | Lagos Market Radio | phrases with \($host) and \($chain) tokens |
| 05 | **Fabriano credit shortcut** (`05-fabriano-credit-shortcut`) | Chitbook | Fabriano Mill Desk, Italy | AppShortcut with fixed parameter values via init |
| 06 | **Lucanas settle Spotlight** (`06-lucanas-settle-spotlight`) | Chitbook | Lucanas Shearing Nail, Peru | multiple phrase localizations |
| 07 | **Kiyomizu seal phrases** (`07-kiyomizu-seal-phrases`) | Deedmark | Kiyomizu Dawn Sweep Network, Kyoto | \(.applicationName) required phrase pattern |
| 08 | **Accra agent-report Action Button** (`08-accra-agent-report-button`) | Deedmark | Accra Drainage Desk | Action Button + suggestedEntities prefill |
| 09 | **Albertina bench phrases** (`09-albertina-bench-phrases`) | Painted Bench | Albertina Bench, Vienna | typed entity in phrase |
| 10 | **Cape Town listening Spotlight** (`10-cape-town-listening-spotlight`) | Painted Bench | District Six Listening Room, Cape Town | keywords on AppShortcut |
| 11 | **Oaxaca tip Action Button** (`11-oaxaca-tip-action-button`) | Honorarium | Oaxaca Clay Guild shopfront | parameterSummary + Action Button fixed tip |
| 12 | **Haarlem tally phrases** (`12-haarlem-tally-phrases`) | Chitbook | Haarlem Bite Bench | AppShortcutsProvider in a framework target |
| 13 | **Chiang Mai Solana escrow Spotlight** (`13-chiang-mai-escrow-spotlight`) | Hashpurse | Chiang Mai Loom Lab | human title including chain noun vs internal type name |

<details>
<summary>Scenario blurbs (04-app-shortcuts-spotlight-action-button)</summary>

- **01. Lisbon tip phrases** — AppShortcutsProvider phrases for tipping Belém in Portuguese and English.
- **02. Kyoto unlock Spotlight** — Unlock pack intent indexed for Spotlight with shortTitle.
- **03. Reykjavík Action Button Base bounty** — Action Button runs PostTurbineBounty with a default simulated Base ChainID and no interactive prompts.
- **04. Lagos multi-chain split phrases** — App Shortcut phrases embed host entities and optional chain (tip \($host) on Lightning).
- **05. Fabriano credit shortcut** — One-tap shortcut to issue a standard damp-pack credit.
- **06. Lucanas settle Spotlight** — Settle intent discoverable in Spotlight with Spanish synonyms in phrases.
- **07. Kiyomizu seal phrases** — Seal-dawn-sweep phrases including applicationName token.
- **08. Accra agent-report Action Button** — Action Button files “certify latest agent report” with suggested entities.
- **09. Albertina bench phrases** — Start-critique phrases parameterized by WorkOnBenchEntity.
- **10. Cape Town listening Spotlight** — Arrangement assay appears under Spotlight with custom keywords.
- **11. Oaxaca tip Action Button** — Hardware Action Button tips the guild jar a fixed amount.
- **12. Haarlem tally phrases** — Dutch/English phrases to read the morning tally aloud.
- **13. Chiang Mai Solana escrow Spotlight** — Release-escrow intent titled for Spotlight clarity, naming Solana fee and confirmation depth in the shortTitle.

</details>

## 05. Spotlight semantic indexing and onscreen awareness

IndexedEntity, semantic search, and onscreen content awareness.

Covers: `IndexedEntity`, `CSSearchableItem`, `onscreen awareness`, `AssistantSchemas`

| Slot | Example | Host | Setting | Swift / API idiom |
| --- | --- | --- | --- | --- |
| 01 | **Lisbon pack IndexedEntity** (`01-lisbon-pack-indexed-entity`) | Honorarium | Pastelaria Belém, Lisbon | IndexedEntity attributeSet customization |
| 02 | **Cape Town entitlement index** (`02-cape-town-entitlement-index`) | Honorarium | District Six Listening Room, Cape Town | index() / deleteFromIndex() lifecycle |
| 03 | **Seoul multi-chain bounty index** (`03-seoul-bounty-semantic`) | Hashpurse | Mapo Webtoon Bench, Seoul | IndexedEntity contentDescription mentioning ChainIDs |
| 04 | **Wellington chain-address index** (`04-wellington-wallet-index`) | Hashpurse | Wellington Ferry Co-op | IndexedEntity omits secrets; indexes ChainFamily only |
| 05 | **Fabriano chit index** (`05-fabriano-chit-index`) | Chitbook | Fabriano Mill Desk, Italy | IndexedEntity on ledger rows |
| 06 | **Tbilisi IOU reindex** (`06-tbilisi-iou-reindex`) | Chitbook | Vera District Print Room, Tbilisi | bulk CSSearchableIndex bridge via IndexedEntity |
| 07 | **Kiyomizu certificate index** (`07-kiyomizu-certificate-index`) | Deedmark | Kiyomizu Dawn Sweep Network, Kyoto | IndexedEntity + AppEntity dual conformance |
| 08 | **Kiyomizu onscreen photo awareness** (`08-kiyomizu-onscreen-photo`) | Deedmark | Kiyomizu Dawn Sweep Network, Kyoto | onscreen content / Transferable handoff notes |
| 09 | **Albertina work index** (`09-albertina-work-index`) | Painted Bench | Albertina Bench, Vienna | semantic keywords for medium |
| 10 | **Mapo scorecard index** (`10-mapo-scorecard-index`) | Painted Bench | Mapo Concept Lab, Seoul | indexing derived summary strings |
| 11 | **Lyon offering onscreen** (`11-lyon-offering-onscreen`) | Honorarium | Lyon Marionette Coop | assistant schemas / onscreen entity publish |
| 12 | **Accra evidence index** (`12-accra-evidence-index`) | Deedmark | Accra Drainage Desk | IndexedEntity on EvidenceBundle |
| 13 | **Palermo poster onscreen** (`13-palermo-poster-onscreen`) | Painted Bench | Palermo Poster Atelier, Buenos Aires | onscreen WorkOnBenchEntity resolution |

<details>
<summary>Scenario blurbs (05-spotlight-semantic-indexing)</summary>

- **01. Lisbon pack IndexedEntity** — UnlockPackEntity conforms to IndexedEntity with attribute sets for seasonal packs.
- **02. Cape Town entitlement index** — Entitlements reindexed after purchase so Spotlight finds member seats.
- **03. Seoul multi-chain bounty index** — Bounty briefs indexed with semantic content that includes funding chain and destination-leg chains.
- **04. Wellington chain-address index** — Wallet entities indexed sparingly — public nicknames plus chain family labels, never full seed material.
- **05. Fabriano chit index** — Open chits indexed for on-device Spotlight with desk names.
- **06. Tbilisi IOU reindex** — Batch reindex after settling quince IOUs overnight.
- **07. Kiyomizu certificate index** — Certificates as IndexedEntity so Siri finds dawn seals by path name.
- **08. Kiyomizu onscreen photo awareness** — Onscreen awareness of a Photos sweep image while drafting a seal.
- **09. Albertina work index** — Works under assay indexed with plate numbers and medium tags.
- **10. Mapo scorecard index** — Score cards indexed so prior critiques surface in Spotlight.
- **11. Lyon offering onscreen** — Onscreen awareness of an unlock pack detail screen for Siri tip follow-ups.
- **12. Accra evidence index** — Agent reports indexed with street segment names for semantic recall.
- **13. Palermo poster onscreen** — Onscreen poster PDF informs StartBenchCritique without re-picking the work.

</details>

## 06. App Schemas and cross-app content transfer

Typed App Schemas and transferring content between mega-apps.

Covers: `AppEnum schemas`, `AssistantSchema`, `content transfer`, `OpenURLIntent bridges`

| Slot | Example | Host | Setting | Swift / API idiom |
| --- | --- | --- | --- | --- |
| 01 | **Honorarium→Deedmark entitlement proof** (`01-honorarium-to-deedmark-entitlement`) | Honorarium | Oaxaca Clay Guild shopfront | App Schema export of EntitlementReceipt |
| 02 | **Belém pack schema** (`02-belem-pack-schema`) | Honorarium | Pastelaria Belém, Lisbon | typed schema payload for UnlockPack |
| 03 | **Hashpurse→Chitbook cross-chain remainder** (`03-hashpurse-to-chitbook-bridge`) | Hashpurse | Palermo Print Collective, Buenos Aires | Transferable DTO carrying ChainID + minor units |
| 04 | **Multi-chain bounty brief schema** (`04-bounty-brief-schema`) | Hashpurse | Tallinn Open Firmware Desk | App Schema import including Chain + SplitLeg graph |
| 05 | **Chitbook settlement schema** (`05-chitbook-settlement-schema`) | Chitbook | Champagnole Spruce Yard | exportable SettlementEntry schema |
| 06 | **Fabriano credit transfer** (`06-fabriano-credit-transfer`) | Chitbook | Fabriano Mill Desk, Italy | intra-app schema transfer between desks |
| 07 | **Deedmark→Hashpurse multi-chain seal** (`07-deedmark-to-hashpurse-seal`) | Deedmark | Accra Drainage Desk | certificate → multi-chain bounty evidence schema |
| 08 | **Evidence bundle schema** (`08-evidence-bundle-schema`) | Deedmark | Lyon Marionette Coop | EvidenceBundle Assistive schema |
| 09 | **Painted Bench→Deedmark score card** (`09-painted-bench-to-deedmark-score`) | Painted Bench | Albertina Bench, Vienna | ScoreCard schema import on Deedmark |
| 10 | **Rubric pack transfer** (`10-rubric-pack-transfer`) | Painted Bench | Lyon Design Coop | Painted Bench → Honorarium schema bridge |
| 11 | **Patron member schema** (`11-patron-member-schema`) | Honorarium | District Six Listening Room, Cape Town | QR/URL payload → entity creation |
| 12 | **IOU note schema** (`12-iou-note-schema`) | Chitbook | La Paz Shawl Counter | text drop → IOUNote schema |
| 13 | **Comparison set schema** (`13-comparison-set-schema`) | Painted Bench | Wellington Civic Gallery | multi-entity schema graph |

<details>
<summary>Scenario blurbs (06-app-schemas-content-transfer)</summary>

- **01. Honorarium→Deedmark entitlement proof** — Transfer an entitlement receipt schema so Deedmark can gate a kiln-favor seal.
- **02. Belém pack schema** — Seasonal offering described with AssistantSchema-style typed content for Shortcuts.
- **03. Hashpurse→Chitbook cross-chain remainder** — Export a pending Base↔Lightning split remainder as a chit schema until the simulated chains settle.
- **04. Multi-chain bounty brief schema** — OSS bounty brief schema opened from mail into Hashpurse with funding chain Ethereum and payout legs on Base.
- **05. Chitbook settlement schema** — Settlement entry schema shared to a Mac Numbers-style handoff (typed pasteboard).
- **06. Fabriano credit transfer** — Move a credit between two Chitbook desks via schema without retyping amounts.
- **07. Deedmark→Hashpurse multi-chain seal** — Certificate schema becomes multi-chain escrow-release evidence in Hashpurse (funding chain + payout legs).
- **08. Evidence bundle schema** — Message-thread evidence packaged as a schema for another volunteer’s phone.
- **09. Painted Bench→Deedmark score card** — Score card above threshold transfers into Deedmark as seal grounds.
- **10. Rubric pack transfer** — Rubric transferred into Honorarium to gate a concept-unlock pack.
- **11. Patron member schema** — PatronMember schema opened from a QR at the door into Honorarium.
- **12. IOU note schema** — Spoken-markup IOU captured as schema from Dictation result.
- **13. Comparison set schema** — ComparisonSet of three public-art briefs transferred between curators.

</details>

## 07. Siri AI tool intents and generable / transient entities

@AppIntent(.tool), visibility, @AppEntity(.generable), TransientAppEntity.

Covers: `@AppIntent(.tool)`, `visibility: .internal`, `@AppEntity(.generable)`, `TransientAppEntity`, `ToolIntent metadata`

| Slot | Example | Host | Setting | Swift / API idiom |
| --- | --- | --- | --- | --- |
| 01 | **Belém tip as tool** (`01-belem-tip-tool`) | Honorarium | Pastelaria Belém, Lisbon | @AppIntent(.tool) with rich IntentDescription |
| 02 | **Kyoto entitlement internal tool** (`02-kyoto-entitlement-internal`) | Honorarium | Koto Workshop, Kyoto | static var visibility: .internal |
| 03 | **Turbine multi-leg release tool** (`03-turbine-release-tool`) | Hashpurse | Hellisheiði Turbine Desk, Reykjavík | @AppIntent(.tool) with ChainAddress entity parameters |
| 04 | **Cross-chain split preview transient** (`04-split-preview-transient`) | Hashpurse | Mapo Webtoon Bench, Seoul | TransientAppEntity draft SplitPlan with [SplitLeg] |
| 05 | **Chit balance tool** (`05-chit-balance-tool`) | Chitbook | Fabriano Mill Desk, Italy | tool intent ReturnsValue without OpensIntent |
| 06 | **IOU draft generable entity** (`06-iou-draft-generable-entity`) | Chitbook | Vera District Print Room, Tbilisi | @AppEntity(.generable) on IOUDraftEntity |
| 07 | **Dawn seal tool** (`07-dawn-seal-tool`) | Deedmark | Kiyomizu Dawn Sweep Network, Kyoto | @AppIntent(.tool) preferring foreground app context |
| 08 | **Draft certificate transient** (`08-draft-certificate-transient`) | Deedmark | Georgian National Museum Works on Paper, Tbilisi | TransientAppEntity + separate commit tool |
| 09 | **Start bench critique tool** (`09-start-bench-critique-tool`) | Painted Bench | Albertina Bench, Vienna | @AppIntent(.tool) metadata titles for parameters |
| 10 | **Score partial generable entity** (`10-score-partial-generable-entity`) | Painted Bench | Mapo Concept Lab, Seoul | @AppEntity(.generable) nested properties |
| 11 | **Restore purchases internal** (`11-restore-purchases-internal`) | Honorarium | Tallinn Fiddle Atelier | internal tool omitted from App Shortcuts |
| 12 | **Settle pair tool** (`12-settle-pair-tool`) | Chitbook | Lucanas Shearing Nail, Peru | two-entity tool parameters |
| 13 | **Multi-chain payout memo generable** (`13-payout-memo-generable`) | Hashpurse | Bergen Dockside Hack Night | @AppEntity(.generable) with guided ChainID fields |

<details>
<summary>Scenario blurbs (07-siri-ai-tool-intents)</summary>

- **01. Belém tip as tool** — @AppIntent(.tool) tips the jar when Siri hears a pastry-desk request.
- **02. Kyoto entitlement internal tool** — Internal-only entitlement probe with visibility: .internal for Siri drafting.
- **03. Turbine multi-leg release tool** — Sigríður resolves ChainAddress records for one Ethereum and two Solana payees before releasing the simulated Base escrow.
- **04. Cross-chain split preview transient** — TransientAppEntity preview of a SplitPlan with per-leg chains/fees before committing the simulated wallets.
- **05. Chit balance tool** — Tool returns balance without UI; Siri narrates sheets owed.
- **06. IOU draft generable entity** — @AppEntity(.generable) drafts an IOU shape Siri can refine.
- **07. Dawn seal tool** — Tool mints a seal when evidence entities are already in context.
- **08. Draft certificate transient** — TransientAppEntity certificate draft never persisted until confirm tool.
- **09. Start bench critique tool** — Siri tool starts a Painted Bench critique with WorkOnBenchEntity from search.
- **10. Score partial generable entity** — @AppEntity(.generable) ScoreSketch entity for mid-conversation scoring.
- **11. Restore purchases internal** — visibility: .internal restore tool used by Skills, not offered as a verb to users.
- **12. Settle pair tool** — Tool settles a pair when Siri already holds two ChitEntities.
- **13. Multi-chain payout memo generable** — Generable ChainMemo drafts payout prose that names each leg’s chain, fee, and confirmation policy for a tool to attach.

</details>

## 08. App Skills for multi-step Siri orchestration

Skills.skillsbundle with SKILL.md guiding multi-tool workflows.

Covers: `Skills.skillsbundle`, `SKILL.md`, `frontmatter name/description`, `multi-step orchestration guidance`

| Slot | Example | Host | Setting | Swift / API idiom |
| --- | --- | --- | --- | --- |
| 01 | **Belém Christmas fulfillment skill** (`01-belem-christmas-fulfillment`) | Honorarium | Pastelaria Belém, Lisbon | Skills/belem-christmas-fulfillment/SKILL.md frontmatter |
| 02 | **Kyoto lesson-tier skill** (`02-kyoto-lesson-tier-skill`) | Honorarium | Koto Workshop, Kyoto | skill guidance on tool preference |
| 03 | **Turbine multi-chain bounty skill** (`03-turbine-bounty-lifecycle`) | Hashpurse | Hellisheiði Turbine Desk, Reykjavík | SKILL.md guidance for chain pick + fee confirm tools |
| 04 | **Festival cross-chain tip-out skill** (`04-festival-tip-out-skill`) | Hashpurse | Palermo Print Collective, Buenos Aires | avoidance guidance for partial multi-chain release |
| 05 | **Fabriano shift-close skill** (`05-fabriano-shift-close`) | Chitbook | Fabriano Mill Desk, Italy | domain knowledge paragraphs in Markdown |
| 06 | **Quince overtime skill** (`06-quince-overtime-skill`) | Chitbook | Vera District Print Room, Tbilisi | clarification prompts guidance |
| 07 | **Dawn-sweep certification skill** (`07-dawn-sweep-certification`) | Deedmark | Kiyomizu Dawn Sweep Network, Kyoto | conversation-flow guidance for parameters |
| 08 | **Accra agent-report skill** (`08-accra-agent-report-skill`) | Deedmark | Accra Drainage Desk | domain vocabulary in SKILL.md |
| 09 | **Albertina bench-to-seal skill** (`09-albertina-bench-to-seal`) | Painted Bench | Albertina Bench, Vienna | cross-app mention inside skill prose |
| 10 | **Poster series critique skill** (`10-poster-series-critique-skill`) | Painted Bench | Palermo Poster Atelier, Buenos Aires | tool preference ordering |
| 11 | **Family seat onboarding skill** (`11-family-seat-onboarding`) | Honorarium | Lyon Marionette Coop | guardrail prose against duplicate purchases |
| 12 | **Neighbor IOU skill** (`12-neighbor-iou-skill`) | Chitbook | Lucanas Shearing Nail, Peru | avoidance + preferred tool |
| 13 | **Loom Solana bounty skill** (`13-loom-bounty-skill`) | Hashpurse | Chiang Mai Loom Lab | dialog tone + chain vocabulary in SKILL.md |

<details>
<summary>Scenario blurbs (08-app-skills)</summary>

- **01. Belém Christmas fulfillment skill** — SKILL.md guides tip → unlock Christmas pack → confirm entitlement.
- **02. Kyoto lesson-tier skill** — Skill prefers upgrade-tier tool over tip tool when user asks for advanced pieces.
- **03. Turbine multi-chain bounty skill** — Skill orchestrates post on Base → escrow → evidence → multi-leg release without claiming deterministic order.
- **04. Festival cross-chain tip-out skill** — Skill warns Siri not to release Ethereum escrow before every Base/Solana leg is confirmed in the simulator.
- **05. Fabriano shift-close skill** — Skill walks issue credits → read tallies → settle pairs at shift end.
- **06. Quince overtime skill** — Skill clarifies when to create IOU vs credit for overtime impressions.
- **07. Dawn-sweep certification skill** — Skill sequences photo evidence → draft → confirm → seal.
- **08. Accra agent-report skill** — Skill tells Siri how agent reports relate to certificate grades.
- **09. Albertina bench-to-seal skill** — Skill bridges Painted Bench critique tools toward Deedmark transfer when score clears threshold.
- **10. Poster series critique skill** — Skill prefers comparison-set tools before single-work scores.
- **11. Family seat onboarding skill** — Skill onboards shared entitlements without charging twice.
- **12. Neighbor IOU skill** — Skill keeps settlements pairwise and refuses silent third-party transfers.
- **13. Loom Solana bounty skill** — Skill explains Solana escrow holds and prioritization fees in weaver-friendly language for Siri dialogs.

</details>

## 09. AppIntentsTesting for intents and queries

Out-of-process AppIntentsTesting scaffolding for agents (not product UI).

Covers: `AppIntentsTesting`, `XCUITest bundle`, `intent-by-name APIs`, `entity query tests`

| Slot | Example | Host | Setting | Swift / API idiom |
| --- | --- | --- | --- | --- |
| 01 | **Tip intent by name** (`01-tip-intent-by-name`) | Honorarium | Pastelaria Belém, Lisbon | intent(named:in:) style out-of-process perform |
| 02 | **Unlock parameter injection** (`02-unlock-parameter-injection`) | Honorarium | Koto Workshop, Kyoto | setParameter type-erased entity id |
| 03 | **Bounty query by chain test** (`03-bounty-query-test`) | Hashpurse | Hellisheiði Turbine Desk, Reykjavík | harness query with chain-scoped matching string |
| 04 | **Cross-chain split confirmation path** (`04-split-confirmation-path`) | Hashpurse | Lagos Market Radio | confirmation injection for multi-leg ParameterSummary |
| 05 | **Chit enumerable test** (`05-chit-enumerable-test`) | Chitbook | Fabriano Mill Desk, Italy | enumerable query assertion |
| 06 | **IOU return value test** (`06-iou-return-value-test`) | Chitbook | Vera District Print Room, Tbilisi | result value decoding in test |
| 07 | **Certificate intent test** (`07-certificate-intent-test`) | Deedmark | Kiyomizu Dawn Sweep Network, Kyoto | fixture entity identifiers in test plist |
| 08 | **Revoke dialog test** (`08-revoke-dialog-test`) | Deedmark | Accra Drainage Desk | dialog snapshot assertion |
| 09 | **Bench critique intent smoke** (`09-bench-critique-intent-smoke`) | Painted Bench | Albertina Bench, Vienna | smoke perform expect success |
| 10 | **Rubric query miss** (`10-rubric-query-miss`) | Painted Bench | Lyon Design Coop | negative query test |
| 11 | **Entitlement gate test** (`11-entitlement-gate-test`) | Honorarium | District Six Listening Room, Cape Town | expect throw / failure result |
| 12 | **Settlement pair test** (`12-settlement-pair-test`) | Chitbook | Champagnole Spruce Yard | multi-parameter set before perform |
| 13 | **Multi-chain wallet stable ids** (`13-wallet-enumerable-stable-ids`) | Hashpurse | Wellington Ferry Co-op | id stability for WalletEntity + ChainAddressEntity |

<details>
<summary>Scenario blurbs (09-app-intents-testing)</summary>

- **01. Tip intent by name** — XCUITest uses AppIntentsTesting to run TipBelémJar by type name with bundle id.
- **02. Unlock parameter injection** — Test sets pack entity parameter via type-erased APIs without importing HonorariumKit.
- **03. Bounty query by chain test** — AppIntentsTesting runs EntityStringQuery for turbine bounties filtered to simulated Base.
- **04. Cross-chain split confirmation path** — Test drives confirmation accept/reject for a Lightning→Base tip-out intent.
- **05. Chit enumerable test** — Asserts EnumerableEntityQuery allEntities count for open damp-pack chits.
- **06. IOU return value test** — Reads ReturnsValue payload from RecordQuinceIOU without app UI.
- **07. Certificate intent test** — Performs seal intent with fixture evidence ids.
- **08. Revoke dialog test** — Captures dialog string from revoke intent for localization snapshots.
- **09. Bench critique intent smoke** — Smoke-runs StartBenchCritique through AppIntentsTesting in CI Mac agents.
- **10. Rubric query miss** — Asserts empty string-query misses return [] not errors.
- **11. Entitlement gate test** — Ensures gated tool fails closed without entitlement — scaffolding for agents.
- **12. Settlement pair test** — Two-parameter settle intent verified out-of-process.
- **13. Multi-chain wallet stable ids** — Enumerable wallets and their ChainAddress children keep stable IDs across launches in testing.

</details>

## 10. SystemLanguageModel sessions, instructions, and availability

On-device LanguageModelSession, instructions, and availability checks.

Covers: `SystemLanguageModel`, `LanguageModelSession`, `Instructions`, `availability`, `transcript`

| Slot | Example | Host | Setting | Swift / API idiom |
| --- | --- | --- | --- | --- |
| 01 | **Belém tip-copy session** (`01-belem-tip-copy-session`) | Honorarium | Pastelaria Belém, Lisbon | LanguageModelSession(model: .default) + Instructions |
| 02 | **Kyoto availability guard** (`02-kyoto-availability-guard`) | Honorarium | Koto Workshop, Kyoto | SystemLanguageModel.default.availability switch |
| 03 | **Multi-chain bounty brief instructions** (`03-bounty-brief-instructions`) | Hashpurse | Hellisheiði Turbine Desk, Reykjavík | Instructions requiring ChainID fields in prose |
| 04 | **Lagos Lightning transcript resume** (`04-lagos-transcript-resume`) | Hashpurse | Lagos Market Radio | LanguageModelSession(model:transcript:) preserving chain context |
| 05 | **Fabriano spoken tally** (`05-fabriano-spoken-tally`) | Chitbook | Fabriano Mill Desk, Italy | session.respond(to:) String |
| 06 | **Tbilisi guardrail note** (`06-tbilisi-guardrail-note`) | Chitbook | Vera District Print Room, Tbilisi | catch LanguageModelSession.GenerationError |
| 07 | **Dawn seal citation style** (`07-dawn-seal-citation-style`) | Deedmark | Kiyomizu Dawn Sweep Network, Kyoto | long Instructions block, still on-device |
| 08 | **Accra availability unavailable UI** (`08-accra-availability-unavailable-ui`) | Deedmark | Accra Drainage Desk | availability == .unavailable branching |
| 09 | **Albertina medium instructions** (`09-albertina-medium-instructions`) | Painted Bench | Albertina Bench, Vienna | factory building Instructions from Rubric |
| 10 | **Mapo session prewarm** (`10-mapo-prewarm`) | Painted Bench | Mapo Concept Lab, Seoul | session.prewarm() / prefetch patterns |
| 11 | **Bergen tip thanks** (`11-bergen-tip-thanks`) | Honorarium | Bergen Boatwright Shed | single-turn respond with style constraints in prompt |
| 12 | **La Paz IOU rewrite** (`12-la-paz-iou-rewrite`) | Chitbook | La Paz Shawl Counter | multi-turn session.append + respond |
| 13 | **Chiang Mai fee-table context budget** (`13-chiang-mai-context-budget`) | Hashpurse | Chiang Mai Loom Lab | token/context check before large FeeQuote tables |

<details>
<summary>Scenario blurbs (10-system-language-model)</summary>

- **01. Belém tip-copy session** — SystemLanguageModel session drafts tip-jar microcopy with pastry-desk instructions.
- **02. Kyoto availability guard** — Checks SystemLanguageModel availability before offering AI unlock blurbs.
- **03. Multi-chain bounty brief instructions** — Session instructions constrain bounty briefs to name funding chain, destination chains, and safety scope.
- **04. Lagos Lightning transcript resume** — Resumes a Lightning tip-split drafting session from a stored transcript that already pinned ChainIDs.
- **05. Fabriano spoken tally** — On-device model turns spoken tally prose into a plain-text chit summary.
- **06. Tbilisi guardrail note** — Handles guardrail errors when overtime notes get too personal.
- **07. Dawn seal citation style** — Instructions force certificate prose into a temple-volunteer citation style.
- **08. Accra availability unavailable UI** — Graceful UI when Apple Intelligence unavailable on a loaner phone.
- **09. Albertina medium instructions** — Per-medium instruction packs for intaglio vs watercolor assays.
- **10. Mapo session prewarm** — Prewarms the on-device session while a panel loads.
- **11. Bergen tip thanks** — Generates thank-you lines for mechanical tips with temperature-ish creativity via prompt design only.
- **12. La Paz IOU rewrite** — Rewrites spoken-markup IOUs into clear ledger sentences.
- **13. Chiang Mai fee-table context budget** — Uses context-size APIs before stuffing Solana fee tables and loom notes into instructions.

</details>

## 11. @Generable and @Guide structured output and streaming partials

Structured generation with guides and streaming partially generated values.

Covers: `@Generable`, `@Guide`, `respond(to:generating:)`, `streamResponse`, `PartiallyGenerated`

| Slot | Example | Host | Setting | Swift / API idiom |
| --- | --- | --- | --- | --- |
| 01 | **Tip receipt @Generable** (`01-receipt-generable`) | Honorarium | Pastelaria Belém, Lisbon | @Generable struct + @Guide(Regex/description) |
| 02 | **Unlock blurb stream** (`02-unlock-blurb-stream`) | Honorarium | Koto Workshop, Kyoto | streamResponse(generating:) for await partials |
| 03 | **Cross-chain SplitPlan @Generable** (`03-split-plan-generable`) | Hashpurse | Mapo Webtoon Bench, Seoul | @Guide on legs array + nested ChainID enum |
| 04 | **Cross-chain bounty risk partial** (`04-bounty-risk-partial`) | Hashpurse | Tallinn Open Firmware Desk | PartiallyGenerated optional ChainID fields |
| 05 | **Settlement proposal** (`05-settlement-proposal`) | Chitbook | Fabriano Mill Desk, Italy | @Guide(.range) on numeric fields |
| 06 | **IOU enum guide** (`06-iou-enum-guide`) | Chitbook | Lucanas Shearing Nail, Peru | @Guide on enum cases with descriptions |
| 07 | **Certificate draft @Generable** (`07-certificate-draft-generable`) | Deedmark | Kiyomizu Dawn Sweep Network, Kyoto | @Generable with nested EvidenceRef |
| 08 | **Seal grade stream** (`08-seal-grade-stream`) | Deedmark | Accra Drainage Desk | UI binding to partial.grade? |
| 09 | **ScoreCard @Generable** (`09-scorecard-generable`) | Painted Bench | Albertina Bench, Vienna | multiple @Guide numeric fields |
| 10 | **Critique paragraph stream** (`10-critique-paragraph-stream`) | Painted Bench | District Six Listening Room, Cape Town | generating: String.self stream (or generable wrapper) |
| 11 | **Patron tier suggest** (`11-patron-tier-suggest`) | Honorarium | Lyon Marionette Coop | @Guide description disambiguating cases |
| 12 | **Tally rewrite @Generable** (`12-tally-rewrite-generable`) | Chitbook | Haarlem Bite Bench | @Guide instructing id passthrough |
| 13 | **Comparison set @Generable** (`13-comparison-set-generable`) | Painted Bench | Wellington Civic Gallery | nested @Generable arrays |

<details>
<summary>Scenario blurbs (11-generable-and-guide)</summary>

- **01. Tip receipt @Generable** — @Generable TipReceipt with @Guide on amount ranges in euros.
- **02. Unlock blurb stream** — Streams PartiallyGenerated unlock marketing blurbs into SwiftUI.
- **03. Cross-chain SplitPlan @Generable** — Generable SplitPlan with guided signer count 2…6 and each leg’s ChainID + address format.
- **04. Cross-chain bounty risk partial** — Streams risk notes while generating a bounty brief that may fund on Ethereum and pay on Base.
- **05. Settlement proposal** — @Generable SettlementProposal pairing chits with guided non-negative sheets.
- **06. IOU enum guide** — Generable IOU with AppEnum-like guided reason cases.
- **07. Certificate draft @Generable** — Generable CertificateDraft from evidence summaries.
- **08. Seal grade stream** — Streams seal grade recommendation partials before commit.
- **09. ScoreCard @Generable** — ScoreCard with @Guide ranges 0…10 per rubric axis.
- **10. Critique paragraph stream** — Streams critique paragraphs as PartiallyGenerated strings.
- **11. Patron tier suggest** — Generable TierSuggestion guiding family vs individual seats.
- **12. Tally rewrite @Generable** — Generable TallyRewrite keeping original mark ids untouched.
- **13. Comparison set @Generable** — Generable ComparisonSet ranking three briefs with guided unique ranks.

</details>

## 12. Tool calling and system tools (Vision and Spotlight)

Tool protocol, custom tools, and system Vision / Spotlight tools.

Covers: `Tool`, `LanguageModelSession tools:`, `Vision system tool`, `Spotlight system tool`

| Slot | Example | Host | Setting | Swift / API idiom |
| --- | --- | --- | --- | --- |
| 01 | **Entitlement lookup tool** (`01-entitlement-lookup-tool`) | Honorarium | District Six Listening Room, Cape Town | struct EntitlementLookup: Tool |
| 02 | **Product catalog tool** (`02-product-catalog-tool`) | Honorarium | Oaxaca Clay Guild shopfront | Tool arguments @Generable |
| 03 | **Per-chain wallet balance tool** (`03-wallet-balance-tool`) | Hashpurse | Wellington Ferry Co-op | Tool.call returning Generable [ChainBalance] |
| 04 | **Spotlight bounty-by-chain search** (`04-spotlight-bounty-search`) | Hashpurse | Tallinn Open Firmware Desk | Spotlight tool query including chain noun |
| 05 | **Chit find tool** (`05-chit-find-tool`) | Chitbook | Fabriano Mill Desk, Italy | Tool with string argument |
| 06 | **Settlement apply tool** (`06-settlement-apply-tool`) | Chitbook | Champagnole Spruce Yard | mutating tool with confirmation elsewhere |
| 07 | **Vision evidence tool** (`07-vision-evidence-tool`) | Deedmark | Kiyomizu Dawn Sweep Network, Kyoto | system Vision tool enabled on session |
| 08 | **Spotlight certificate tool** (`08-spotlight-certificate-tool`) | Deedmark | Georgian National Museum Works on Paper, Tbilisi | Spotlight + custom revoke tool together |
| 09 | **Vision work bench tool** (`09-vision-work-bench-tool`) | Painted Bench | Albertina Bench, Vienna | Vision tool + custom RubricTool |
| 10 | **Rubric fetch tool** (`10-rubric-fetch-tool`) | Painted Bench | Lyon Design Coop | Tool name/description tuned for model selection |
| 11 | **Tip jar tool parallel calls** (`11-tip-jar-tool-parallel`) | Honorarium | Bergen Boatwright Shed | multiple tools; model may call more than one |
| 12 | **IOU Spotlight hybrid** (`12-iou-spotlight-hybrid`) | Chitbook | La Paz Shawl Counter | system + app tools in one session |
| 13 | **Per-chain escrow status tool** (`13-escrow-status-tool`) | Hashpurse | Chiang Mai Loom Lab | Tool returning Generable status + ChainID |

<details>
<summary>Scenario blurbs (12-tool-calling-system-tools)</summary>

- **01. Entitlement lookup tool** — Custom Tool looks up StoreKit entitlements mid-session.
- **02. Product catalog tool** — Tool lists unlock packs the model may recommend.
- **03. Per-chain wallet balance tool** — Tool returns simulated balances keyed by ChainID for split reasoning.
- **04. Spotlight bounty-by-chain search** — System Spotlight tool finds indexed bounty briefs filtered by chain keywords in the session.
- **05. Chit find tool** — Custom tool finds open chits by counterparty name.
- **06. Settlement apply tool** — Tool applies a Generable settlement proposal to the ledger.
- **07. Vision evidence tool** — System Vision tool describes a sweep photo for sealing.
- **08. Spotlight certificate tool** — Spotlight system tool retrieves prior seals for duplicate checks.
- **09. Vision work bench tool** — Vision system tool feeds plate imagery into Painted Bench critique tools.
- **10. Rubric fetch tool** — Custom tool fetches rubric axes for a concept brief.
- **11. Tip jar tool parallel calls** — Session allows parallel tool calls to tip jar and entitlement lookup.
- **12. IOU Spotlight hybrid** — Spotlight finds tallies; custom tool rewrites them.
- **13. Per-chain escrow status tool** — Tool reports escrow state machine per funding chain for loom bounties (simulated Solana).

</details>

## 13. Image understanding with the on-device model

Feeding images into on-device sessions for evidence and critique.

Covers: `image prompts`, `Vision framework handoff`, `multimodal session inputs`

| Slot | Example | Host | Setting | Swift / API idiom |
| --- | --- | --- | --- | --- |
| 01 | **Guild shelf photo unlock** (`01-guild-shelf-photo-unlock`) | Honorarium | Oaxaca Clay Guild shopfront | session prompt with image attachment |
| 02 | **Fiddle atelier receipt scan** (`02-fiddle-atelier-receipt`) | Honorarium | Tallinn Fiddle Atelier | image + text dual prompt |
| 03 | **Turbine photo → Base bounty** (`03-turbine-blade-photo-bounty`) | Hashpurse | Hellisheiði Turbine Desk, Reykjavík | image → Generable BountyBrief with ChainID |
| 04 | **Webtoon panel multi-chain purse** (`04-webtoon-panel-purse`) | Hashpurse | Mapo Webtoon Bench, Seoul | image understanding before multi-chain Tool.call |
| 05 | **Fabriano sheet stack** (`05-fabriano-sheet-stack`) | Chitbook | Fabriano Mill Desk, Italy | image → numeric Generable |
| 06 | **Shearing mark card** (`06-shearing-mark-card`) | Chitbook | Lucanas Shearing Nail, Peru | image compared against entity fields |
| 07 | **Dawn path photo seal** (`07-dawn-path-photo-seal`) | Deedmark | Kiyomizu Dawn Sweep Network, Kyoto | image-centric CertificateDraft generation |
| 08 | **Marionette repair photo** (`08-marionette-repair-photo`) | Deedmark | Lyon Marionette Coop | multi-image prompt |
| 09 | **Albertina impression read** (`09-albertina-impression-read`) | Painted Bench | Albertina Bench, Vienna | image → ScoreCard Generable |
| 10 | **Poster series triptych** (`10-poster-series-triptych`) | Painted Bench | Palermo Poster Atelier, Buenos Aires | multi-image ComparisonSet |
| 11 | **Listening room setlist photo** (`11-listening-room-setlist`) | Honorarium | District Six Listening Room, Cape Town | OCR-ish understanding via model, not VisionKit API alone |
| 12 | **Still-house chalk tally** (`12-still-house-chalk`) | Chitbook | Qamsar Still House, Iran | image → [TallyMarkDraft] |
| 13 | **Civic maquette photo** (`13-civic-maquette-photo`) | Painted Bench | Wellington Civic Gallery | image + rubric instructions together |

<details>
<summary>Scenario blurbs (13-image-understanding)</summary>

- **01. Guild shelf photo unlock** — On-device model reads a shelf photo to recommend which mold pack to unlock.
- **02. Fiddle atelier receipt scan** — Understands a handwritten tip ledger photo to suggest StoreKit tip amounts.
- **03. Turbine photo → Base bounty** — Image understanding drafts a bounty brief from a blade crack photo and proposes simulated Base as funding chain.
- **04. Webtoon panel multi-chain purse** — Reads a panel screenshot to estimate cleanup bounty sizing across Solana lamports vs Lightning sats.
- **05. Fabriano sheet stack** — Counts damp-pack stacks from a photo into credit suggestions.
- **06. Shearing mark card** — Reads a second-card photo to reconcile IOU marks.
- **07. Dawn path photo seal** — Understands stone-path sweep photo as primary seal evidence.
- **08. Marionette repair photo** — Photo of repaired joint paired with message-thread evidence.
- **09. Albertina impression read** — On-device image understanding of an intaglio impression for assay axes.
- **10. Poster series triptych** — Three poster images ranked in one ComparisonSet.
- **11. Listening room setlist photo** — Reads a photographed setlist to pitch a member unlock.
- **12. Still-house chalk tally** — Chalk wall photo becomes TallyRewrite candidates.
- **13. Civic maquette photo** — Maquette photo assayed against a public-art rubric.

</details>

## 14. PrivateCloudComputeLanguageModel

32K context, reasoning levels, quotas, and on-device fallbacks.

Covers: `PrivateCloudComputeLanguageModel`, `contextOptions.reasoningLevel`, `32K context`, `daily quotas`, `on-device fallback`

| Slot | Example | Host | Setting | Swift / API idiom |
| --- | --- | --- | --- | --- |
| 01 | **Deep unlock copy on PCC** (`01-deep-unlock-copy`) | Honorarium | Koto Workshop, Kyoto | PrivateCloudComputeLanguageModel() + reasoningLevel: .deep |
| 02 | **Quota fallback tip copy** (`02-quota-fallback-tip`) | Honorarium | Pastelaria Belém, Lisbon | catch quota → on-device session |
| 03 | **Contested cross-chain split reasoning** (`03-contested-split-moderate`) | Hashpurse | Palermo Print Collective, Buenos Aires | reasoningLevel .moderate over multi-chain SplitPlan |
| 04 | **32K multi-chain bounty dossier** (`04-32k-bounty-dossier`) | Hashpurse | Hellisheiði Turbine Desk, Reykjavík | 32K context with multi-chain FeeQuote appendix |
| 05 | **Light settle prose** (`05-light-settle-prose`) | Chitbook | Fabriano Mill Desk, Italy | reasoningLevel: .light |
| 06 | **Offline fallback chit** (`06-offline-fallback-chit`) | Chitbook | Vera District Print Room, Tbilisi | availability + connectivity gated model pick |
| 07 | **Certificate legalish PCC** (`07-certificate-legalish-pcc`) | Deedmark | Accra Drainage Desk | PCC session + Generable CertificateDraft |
| 08 | **Quota UI Deedmark** (`08-quota-ui-deedmark`) | Deedmark | Kiyomizu Dawn Sweep Network, Kyoto | quota introspection API usage (as available) |
| 09 | **Deep critique on PCC** (`09-deep-critique-pcc`) | Painted Bench | Albertina Bench, Vienna | .deep reasoning + 32K rubric pack |
| 10 | **Compare reasoning levels** (`10-compare-reasoning-levels`) | Painted Bench | Mapo Concept Lab, Seoul | three PCC sessions, identical prompt |
| 11 | **iCloud+ quota note** (`11-icloud-plus-note`) | Honorarium | Lyon Marionette Coop | user-facing quota messaging |
| 12 | **Chitbook batch PCC** (`12-chitbook-batch-pcc`) | Chitbook | Haarlem Bite Bench | single respond with large input list |
| 13 | **Hashpurse watchOS multi-chain note** (`13-hashpurse-watch-note`) | Hashpurse | Bergen Dockside Hack Night | cross-platform availability + ChainID summary code |

<details>
<summary>Scenario blurbs (14-private-cloud-compute)</summary>

- **01. Deep unlock copy on PCC** — PrivateCloudComputeLanguageModel drafts long-form unlock essays with deep reasoning.
- **02. Quota fallback tip copy** — Falls back to SystemLanguageModel when PCC daily quota exhausted.
- **03. Contested cross-chain split reasoning** — Moderate PCC reasoning reconciles a contested five-way tip-out with Ethereum escrow and Base/Solana legs.
- **04. 32K multi-chain bounty dossier** — Feeds a long repair dossier plus fee tables for Base and Ethereum into 32K PCC context for bounty scoping.
- **05. Light settle prose** — Light reasoning polishes settlement prose without deep spend.
- **06. Offline fallback chit** — No network → skip PCC, use on-device for IOU rewrites.
- **07. Certificate legalish PCC** — PCC drafts careful certificate language for municipal seals.
- **08. Quota UI Deedmark** — Surfaces remaining PCC budget before sealing ceremonies.
- **09. Deep critique on PCC** — Deep reasoning critique of an impression with long rubric context.
- **10. Compare reasoning levels** — Same panel scored at light vs moderate vs deep for later evals.
- **11. iCloud+ quota note** — Documents higher PCC limits for iCloud+ patrons in UI copy (no private API).
- **12. Chitbook batch PCC** — Batch-summarizes a week of tallies in one PCC call.
- **13. Hashpurse watchOS multi-chain note** — Notes PCC-on-watchOS 27 path for multi-chain bounty status summaries (catalog scenario on iOS/macOS host).

</details>

## 15. Agentic flows, DynamicProfile, and context management

Combining on-device and PCC models with DynamicProfile and context budgets.

Covers: `DynamicProfile`, `multi-model sessions`, `context size APIs`, `agent loops`

| Slot | Example | Host | Setting | Swift / API idiom |
| --- | --- | --- | --- | --- |
| 01 | **DynamicProfile unlock agent** (`01-dynamic-profile-unlock`) | Honorarium | Koto Workshop, Kyoto | DynamicProfile swap mid LanguageModelSession |
| 02 | **Tip-then-entitle agent** (`02-tip-then-entitle-agent`) | Honorarium | Pastelaria Belém, Lisbon | tool-calling loop with stop condition |
| 03 | **Bounty evidence multi-chain agent** (`03-bounty-evidence-agent`) | Hashpurse | Hellisheiði Turbine Desk, Reykjavík | on-device tools → PCC handoff choosing ChainIDs |
| 04 | **Cross-chain split negotiation agent** (`04-split-negotiation-agent`) | Hashpurse | Lagos Market Radio | profile per phase: route chains vs draft fees |
| 05 | **Shift-close agent** (`05-shift-close-agent`) | Chitbook | Fabriano Mill Desk, Italy | multi-tool agent with context trimming |
| 06 | **Context budget agent** (`06-context-budget-agent`) | Chitbook | Vera District Print Room, Tbilisi | context size check + summarize-then-continue |
| 07 | **Seal ceremony agent** (`07-seal-ceremony-agent`) | Deedmark | Kiyomizu Dawn Sweep Network, Kyoto | human confirmation gate inside agent loop |
| 08 | **Duplicate seal guard agent** (`08-duplicate-seal-guard-agent`) | Deedmark | Accra Drainage Desk | retrieval before write tools |
| 09 | **Bench release agent** (`09-bench-release-agent`) | Painted Bench | Albertina Bench, Vienna | confidence-gated DynamicProfile |
| 10 | **Comparison agent** (`10-comparison-agent`) | Painted Bench | Wellington Civic Gallery | transcript compaction strategy |
| 11 | **Family seat agent** (`11-family-seat-agent`) | Honorarium | Lyon Marionette Coop | guardrail tool + model instructions |
| 12 | **IOU bridge agent** (`12-iou-bridge-agent`) | Chitbook | La Paz Shawl Counter | cross-app suggestion without kit import |
| 13 | **Loom Solana escrow agent** (`13-loom-escrow-agent`) | Hashpurse | Chiang Mai Loom Lab | state machine keyed by ChainID + DynamicProfile |

<details>
<summary>Scenario blurbs (15-agentic-flows)</summary>

- **01. DynamicProfile unlock agent** — Agent starts on-device for routing, switches DynamicProfile to PCC for long unlock essays.
- **02. Tip-then-entitle agent** — Agent loop: draft tip copy → tool tip → verify entitlement.
- **03. Bounty evidence multi-chain agent** — Agent gathers Vision evidence, then PCC reasons which simulated chains should receive release legs.
- **04. Cross-chain split negotiation agent** — DynamicProfile toggles models while negotiating host splits across Lightning invoices and Base wallets.
- **05. Shift-close agent** — Agent closes a shift: find chits → propose settlements → apply tool.
- **06. Context budget agent** — Agent monitors context size APIs and summarizes tallies before continuing.
- **07. Seal ceremony agent** — Agent orchestrates photo understand → draft → confirm tool → seal tool.
- **08. Duplicate seal guard agent** — Agent uses Spotlight tool to avoid duplicate municipal seals.
- **09. Bench release agent** — Agent critiques on-device, escalates to PCC if score confidence low, then schema-transfers to Deedmark.
- **10. Comparison agent** — Agent compares three briefs with shared context management across turns.
- **11. Family seat agent** — Agent prevents double charges while onboarding family seats.
- **12. IOU bridge agent** — Agent drafts IOU then offers Hashpurse bridge when amount exceeds chit norms.
- **13. Loom Solana escrow agent** — Agent manages Solana escrow lifecycle with DynamicProfile for dispute reasoning about fees and slots.

</details>

## 16. Model abstraction layer and partner model integrations

LanguageModel protocol, partner models, Core ML / MLX-style backends.

Covers: `LanguageModel protocol`, `partner model adapters`, `CoreAILanguageModel`, `MLXLanguageModel`

| Slot | Example | Host | Setting | Swift / API idiom |
| --- | --- | --- | --- | --- |
| 01 | **LanguageModel protocol tip desk** (`01-language-model-protocol-tip`) | Honorarium | Pastelaria Belém, Lisbon | generic SessionFactory<M: LanguageModel> |
| 02 | **StoreKit partner reroute** (`02-storekit-partner-reroute`) | Honorarium | Tallinn Fiddle Atelier | adapter boundary documentation + code |
| 03 | **MLX multi-chain bounty memo** (`03-mlx-bounty-local`) | Hashpurse | Bergen Dockside Hack Night | MLXLanguageModel generating multi-chain ChainMemo |
| 04 | **CoreAI cross-chain split helper** (`04-coreai-split-helper`) | Hashpurse | Mapo Webtoon Bench, Seoul | CoreAILanguageModel → Generable SplitPlan |
| 05 | **Chit protocol swap** (`05-chit-protocol-swap`) | Chitbook | Fabriano Mill Desk, Italy | dependency-injected LanguageModel |
| 06 | **Partner off by default** (`06-partner-off-default`) | Chitbook | Haarlem Bite Bench | flag-gated model registry |
| 07 | **Deedmark protocol draft** (`07-deedmark-protocol-draft`) | Deedmark | Lyon Marionette Coop | any LanguageModel vs generic |
| 08 | **Partner evidence summarizer** (`08-partner-evidence-summarizer`) | Deedmark | Georgian National Museum Works on Paper, Tbilisi | two-model pipeline with trust boundary |
| 09 | **Bench backend matrix** (`09-bench-backend-matrix`) | Painted Bench | Albertina Bench, Vienna | ModelBackend enum → LanguageModel |
| 10 | **Partner rubric fine-tune note** (`10-partner-rubric-finetune-note`) | Painted Bench | Lyon Design Coop | adapter returning same @Generable types |
| 11 | **Honorarium model registry** (`11-honorarium-registry`) | Honorarium | District Six Listening Room, Cape Town | actor ModelRegistry: Sendable |
| 12 | **Chitbook mock model** (`12-chitbook-mock-model`) | Chitbook | Champagnole Spruce Yard | fake LanguageModel for previews/tests |
| 13 | **Hashpurse partner fee-tone adapter** (`13-hashpurse-remote-partner`) | Hashpurse | Tallinn Open Firmware Desk | URLSession LanguageModel conformer, simulated chains only |

<details>
<summary>Scenario blurbs (16-model-abstraction-partners)</summary>

- **01. LanguageModel protocol tip desk** — Tip-copy pipeline coded against LanguageModel protocol, not a concrete type.
- **02. StoreKit partner reroute** — Partner model adapter used only for non-purchase creative copy; purchases stay Apple.
- **03. MLX multi-chain bounty memo** — MLXLanguageModel-style local backend drafts bounty memos that list chain legs offline on Mac.
- **04. CoreAI cross-chain split helper** — CoreAILanguageModel helper suggests split ratios and destination chains on the Neural Engine.
- **05. Chit protocol swap** — Same settlement UI swaps SystemLanguageModel vs PCC via protocol.
- **06. Partner off by default** — Partner adapters disabled unless a FeatureFlag entity enables them.
- **07. Deedmark protocol draft** — Certificate drafting uses LanguageModel existential/any patterns carefully under Swift 6.
- **08. Partner evidence summarizer** — Optional partner model summarizes long agent reports; seals still on-device/PCC.
- **09. Bench backend matrix** — Matrix runs ScoreCard generation across System, PCC, CoreAI, MLX adapters.
- **10. Partner rubric fine-tune note** — Documents how a partner fine-tuned critic could conform without breaking Generable.
- **11. Honorarium model registry** — Central ModelRegistry actor picks backends per feature flag and availability.
- **12. Chitbook mock model** — Deterministic mock LanguageModel for agent tests (scaffolding).
- **13. Hashpurse partner fee-tone adapter** — Remote partner adapter for specialized vulnerability-bounty tone that still emits ChainID-aware Generable types (no live chain I/O).

</details>

## 17. Evaluations framework

Datasets, rubrics, and comparing on-device vs PCC and reasoning levels.

Covers: `Evaluations`, `datasets`, `rubrics / evaluators`, `Swift Testing integration`, `on-device vs PCC comparison`

| Slot | Example | Host | Setting | Swift / API idiom |
| --- | --- | --- | --- | --- |
| 01 | **Tip-copy dataset** (`01-tip-copy-dataset`) | Honorarium | Pastelaria Belém, Lisbon | Evaluation dataset + samples |
| 02 | **Unlock blurb metric** (`02-unlock-blurb-metric`) | Honorarium | Koto Workshop, Kyoto | custom evaluator / rubric |
| 03 | **Cross-chain split fairness eval** (`03-split-fairness-eval`) | Hashpurse | Palermo Print Collective, Buenos Aires | Evaluations dataset with multi-chain gold legs |
| 04 | **Multi-chain bounty scope rubric** (`04-bounty-scope-rubric`) | Hashpurse | Hellisheiði Turbine Desk, Reykjavík | Swift Testing + Evaluations requiring ChainID presence |
| 05 | **Settlement accuracy eval** (`05-settlement-accuracy-eval`) | Chitbook | Fabriano Mill Desk, Italy | exact-match evaluator on Generable |
| 06 | **IOU rewrite judge** (`06-iou-rewrite-judge`) | Chitbook | La Paz Shawl Counter | model-backed evaluator |
| 07 | **Seal prose eval** (`07-seal-prose-eval`) | Deedmark | Kiyomizu Dawn Sweep Network, Kyoto | structural rubric on Generable CertificateDraft |
| 08 | **Duplicate seal rate** (`08-duplicate-seal-rate`) | Deedmark | Accra Drainage Desk | agent-path evaluation metric |
| 09 | **ScoreCard calibration** (`09-scorecard-calibration`) | Painted Bench | Albertina Bench, Vienna | reasoningLevel sweep in Evaluations |
| 10 | **Critique safety eval** (`10-critique-safety-eval`) | Painted Bench | Mapo Concept Lab, Seoul | safety evaluator suite |
| 11 | **Entitlement copy regression** (`11-entitlement-copy-regression`) | Honorarium | Lyon Marionette Coop | CI-friendly evaluation target |
| 12 | **Chit summary variance** (`12-chit-summary-variance`) | Chitbook | Haarlem Bite Bench | repeat-N evaluation reporting |
| 13 | **Bench on-device vs PCC** (`13-bench-onddevice-vs-pcc`) | Painted Bench | Wellington Civic Gallery | paired model comparison report |

<details>
<summary>Scenario blurbs (17-evaluations-framework)</summary>

- **01. Tip-copy dataset** — Evaluations dataset of tip microcopy prompts with rubric for warmth vs clarity.
- **02. Unlock blurb metric** — Metric scores unlock blurbs for forbidden price hallucinations.
- **03. Cross-chain split fairness eval** — Eval compares split plans for remainder handling when legs span Base and Lightning across models.
- **04. Multi-chain bounty scope rubric** — Rubric grades bounty briefs for safety scope creep and missing destination-chain fields.
- **05. Settlement accuracy eval** — Dataset where expected settlement pairs are known; measure exact match rate.
- **06. IOU rewrite judge** — LLM-as-judge style evaluator (framework-supported) for rewrite fidelity.
- **07. Seal prose eval** — Eval certificate prose for required fields present.
- **08. Duplicate seal rate** — Measures how often agents propose duplicate seals on fixture corpora.
- **09. ScoreCard calibration** — Compares ScoreCards across reasoning levels against curator gold labels.
- **10. Critique safety eval** — Safety eval for critiques that must not invent biographical claims.
- **11. Entitlement copy regression** — Regression eval set run in Mac CI for tip/entitlement copy.
- **12. Chit summary variance** — Tracks variance of summaries across repeated runs (nondeterminism).
- **13. Bench on-device vs PCC** — Head-to-head dataset comparing on-device vs PCC score agreement.

</details>

## 18. Debugging, token/latency profiling, and the fm CLI

Instrumentation, token counts, latency, and macOS fm CLI recipes.

Covers: `token counting APIs`, `latency profiling`, `transcript inspection`, `fm CLI`

| Slot | Example | Host | Setting | Swift / API idiom |
| --- | --- | --- | --- | --- |
| 01 | **Tip token count** (`01-tip-token-count`) | Honorarium | Pastelaria Belém, Lisbon | token counting API on instructions/prompt |
| 02 | **Unlock latency span** (`02-unlock-latency-span`) | Honorarium | Koto Workshop, Kyoto | os.signpost / continuous clock latency log |
| 03 | **Multi-chain bounty transcript dump** (`03-bounty-transcript-dump`) | Hashpurse | Hellisheiði Turbine Desk, Reykjavík | transcript inspection highlighting ChainID tool calls |
| 04 | **fm CLI cross-chain split repro** (`04-fm-cli-split-repro`) | Hashpurse | Lagos Market Radio | fm recipe with multi-chain schema/prompt file |
| 05 | **Chit token budget log** (`05-chit-token-budget-log`) | Chitbook | Fabriano Mill Desk, Italy | structured debug log of token counts |
| 06 | **fm CLI IOU schema** (`06-fm-cli-iou-schema`) | Chitbook | Vera District Print Room, Tbilisi | fm CLI --schema / structured output |
| 07 | **Seal latency breakdown** (`07-seal-latency-breakdown`) | Deedmark | Kiyomizu Dawn Sweep Network, Kyoto | per-phase latency profiling |
| 08 | **fm CLI certificate draft** (`08-fm-cli-certificate-draft`) | Deedmark | Accra Drainage Desk | fm CLI with saved prompt file |
| 09 | **Bench token vs quality** (`09-bench-token-vs-quality`) | Painted Bench | Albertina Bench, Vienna | token count correlated with eval score |
| 10 | **fm CLI reasoning trace** (`10-fm-cli-reasoning-trace`) | Painted Bench | Mapo Concept Lab, Seoul | fm + reasoningLevel flags if exposed |
| 11 | **Honorarium debug menu** (`11-honorarium-debug-menu`) | Honorarium | Bergen Boatwright Shed | #if DEBUG profiling overlay |
| 12 | **Chitbook transcript diff** (`12-chitbook-transcript-diff`) | Chitbook | Champagnole Spruce Yard | transcript diff utility |
| 13 | **Bench fm batch** (`13-bench-fm-batch`) | Painted Bench | Palermo Poster Atelier, Buenos Aires | shell loop calling fm; results ingested by Evaluations |

<details>
<summary>Scenario blurbs (18-debugging-profiling-fm-cli)</summary>

- **01. Tip token count** — Counts tokens in tip-copy instructions vs prompt before calling the model.
- **02. Unlock latency span** — Instruments TimeProfiler-style spans around unlock-blurb generation.
- **03. Multi-chain bounty transcript dump** — Debug dump of transcript entries after a failed cross-chain escrow reasoning turn (Base→Ethereum leg).
- **04. fm CLI cross-chain split repro** — Repro a Lightning→Base split-plan prompt in macOS `fm` CLI matching the in-app session.
- **05. Chit token budget log** — Logs token budgets when summarizing a week of tallies.
- **06. fm CLI IOU schema** — Uses `fm` structured/schema mode to generate IOU JSON for parity checks.
- **07. Seal latency breakdown** — Breaks out Vision tool time vs generation time for seal drafts.
- **08. fm CLI certificate draft** — fm CLI recipe drafts CertificateDraft for offline curator review.
- **09. Bench token vs quality** — Profiles whether longer rubric instructions improve ScoreCard stability.
- **10. fm CLI reasoning trace** — Uses fm against PCC reasoning levels and captures traces for DISCOVERIES.
- **11. Honorarium debug menu** — Hidden debug menu shows last session token/latency for tip flows (DEBUG only).
- **12. Chitbook transcript diff** — Diffs two transcripts when settlement proposals diverge.
- **13. Bench fm batch** — Batch `fm` invocations over poster prompts for eval dataset seeding.

</details>

## Host distribution

| Mega-app | Planned examples |
| --- | ---: |
| Honorarium (`honorarium`) | 54 |
| Hashpurse (`hashpurse`) | 48 |
| Chitbook (`chitbook`) | 53 |
| Deedmark (`deedmark`) | 37 |
| Painted Bench (`painted-bench`) | 42 |
| **Total** | **234** |
