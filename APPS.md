# Mega-apps

Five coherent apps, one compensation theme. Every Multivitamin example lives inside one of these hosts so the catalog feels like product work instead of a drawer of demos.

| ID | Name | Compensation style |
| --- | --- | --- |
| `honorarium` | **Honorarium** | StoreKit / IAP tips, tiers, unlock packs, entitlements |
| `hashpurse` | **Hashpurse** | Simulated multi-chain crypto bounties, splits, wallet-tracked payouts |
| `chitbook` | **Chitbook** | Internal ledger: credits, IOUs, simple settlements |
| `deedmark` | **Deedmark** | Certificates as rewards, backed by evidenced deeds |
| `painted-bench` | **Painted Bench** | Identify and evaluate art, design, and concepts |

The [catalog](CATALOG.md) maps every lesson to one host. Each kit owns a working desk and an ordered list of lessons. The following sketches also describe potential product extensions. Use these paths to try the implemented desks.

| Scheme | Examples | Try this in the desk |
| --- | ---: | --- |
| [Honorarium](Packages/HonorariumKit/Sources/HonorariumKit/Domain/VenueDesk.swift) | 54 | Check local entitlements. Compare a €3 consumable with the Greda molds unlock. Only the latter can supply the reference in F06E01. |
| [Hashpurse](Packages/HashpurseKit/Sources/HashpurseKit/Simulation/Purse.swift) | 48 | Post the blade hold and review as Sigríður. Advance the clock until the inspector and both welders settle. Try Wellington again without revealing the Lightning preimage. |
| [Chitbook](Packages/ChitbookKit/Sources/ChitbookKit/Domain/Ledger.swift) | 53 | Match the Lucanas cards. Issue sheets in Fabriano and reverse a mark. Watch which entries leave the open book. |
| [Deedmark](Packages/DeedmarkKit/Sources/DeedmarkKit/Domain/SealDesk.swift) | 37 | Compare the private Kiyomizu photograph with the Accra report. Review a citation, seal it, then give a reason for revocation. |
| [PaintedBench](Packages/PaintedBenchKit/Sources/PaintedBenchKit/Domain/CritiqueDesk.swift) | 42 | Score the Albertina print and the Mapo panel. Compare the criteria and review the ranking. A mean of 85 permits a nomination. |

The [architecture](ARCHITECTURE.md) explains how these desks share references. A handoff is a reviewable record. Importing a file never grants a right, issues a seal, releases a hold or changes a balance.

---

## 1. Honorarium

**Original product design** · [docs/apps/honorarium-design.md](docs/apps/honorarium-design.md) — product UX, StoreKit 2 domain model, all 54 example blueprints, Skills, on-device vs PCC, evaluations, and bottling order.

**One-liner.** A StoreKit-backed tip and unlock desk for ateliers, schools, workshops, and small venues that compensate people with paid tiers, tip jars, and unlockable packs.

**Real-world concept.** Think of a Portuguese pastelaria that offers tips and sells a separate Christmas-order pack, a Kyoto koto school that sells lesson tiers, or a Cape Town jazz club that entitles members to backstage setlists. Compensation is Apple's commerce stack: products, subscriptions, consumable tips, non-consumable unlocks, and entitlement checks.

**Primary settings (recurring).**
- Pastelaria Belém, Lisbon — seasonal order packs
- Koto Workshop, Kyoto — lesson tiers and tip jars
- District Six Listening Room, Cape Town — member entitlements
- Tallinn Fiddle Atelier — consumable “extra hour” packs
- Oaxaca Clay Guild shopfront — non-consumable mold unlocks
- Lyon Marionette Coop — family shared entitlements
- Bergen Boatwright Shed — mechanical tip-for-favor unlocks
- Accra Highlife Archive — subscription to transfer catalogs

**Core domain models / entities.**
- `TipJar`, `UnlockPack`, `PaidTier`, `EntitlementReceipt`, `PatronMember`, `SeasonalOffering`, `SharedFamilySeat`
- StoreKit product IDs are first-class strings on entities (never `com.example…` placeholders — use vivid IDs like `lisbon.belem.christmas-pack.2026`)

**Compensation mechanics.**
- Tips → consumable IAP
- Unlock packs → non-consumable or non-renewing subscription
- Paid tiers → auto-renewable subscription
- Entitlements gate intents, Spotlight results, and Siri tools (`visibility` + StoreKit checks)

**Apple Intelligence / App Intents fit.**
- Core intents for tip / unlock / restore / check entitlement
- Confirmation dialogs before charges
- App Shortcuts phrases (“Tip the Belém jar €3”)
- App Schemas for transferring an offering between Honorarium and another mega-app
- Tool intents that respect entitlement gates
- Generable receipts and evaluation of tip-copy quality

---

## 2. Hashpurse

The [Hashpurse design](docs/apps/hashpurse-design.md) follows all 48 examples through the simulated desk.

**One-liner.** A **simulated, local-only** multi-chain crypto compensation purse for bounties, multi-party splits, and wallet-tracked payouts — never live RPC, never real keys.

**Real-world concept.** A Reykjavík geothermal co-op escrows a blade-repair bounty on **Base** and pays one signer on **Ethereum** and two on **Solana**; a Seoul webtoon desk splits panel cleanup across **Bitcoin Lightning** invoices and a **Base** purse; a Buenos Aires print collective settles festival tip-outs with per-chain fees and confirmation depths. Everything runs in a local simulator so Multivitamin examples stay safe and deterministic.

**Simulation rules (hard).**
- No live chain RPC, no broadcast, no seed phrases, no hardware wallets, no mainnet/testnet keys
- Chain adapters are protocols with in-memory ledgers, canned fee schedules, and fake confirmation clocks
- Addresses, tx ids, and invoices are vividly named fixtures (`base:0xheli-blade-19`, `lnbc1…reykjavik-crew`, `sol:MapoPanel7…`)

**Supported simulated chains (first-class, not a single-chain app).**
- **Ethereum** (L1) and **Base** (L2) — EVM addresses, gas / L2 fee markets, block confirmations
- **Solana** — base58 addresses, prioritization fees, slot confirmations
- **Bitcoin** and **Lightning** — on-chain UTXO payouts vs LN invoices / hold invoices for tips
- Extensible `ChainID` / `ChainFamily` so later examples can add another L2 without rewriting entities

**Primary settings (recurring).**
- Hellisheiði Turbine Desk, Reykjavík — Base escrow → multi-chain release
- Mapo Webtoon Bench, Seoul — Solana + Lightning panel splits
- Palermo Print Collective, Buenos Aires — Ethereum / Base festival tip-outs
- Wellington Ferry Co-op — Lightning crew tip-outs with BTC settlement fallback
- Chiang Mai Loom Lab — Solana craft bounty escrow
- Tallinn Open Firmware Desk — Ethereum OSS patch bounties
- Lagos Market Radio — Lightning listener tips split to host wallets on Base
- Bergen Dockside Hack Night — cross-chain tool-loan payouts (simulated)

**Core domain models / entities.**
- `Chain` / `ChainID` / `ChainFamily` (evm, solana, bitcoin, lightning)
- `ChainAddress` (chain-scoped; never a bare string assumed universal)
- `Wallet` (holds many `ChainAddress`es), `FeeQuote`, `ConfirmationPolicy`
- `BountyBrief`, `EscrowHold` (pinned to a funding chain), `SplitPlan` / `SplitLeg` (each leg names a destination chain + address)
- `PayoutLedgerEntry`, `SimulatedTx`, `LightningInvoice`, `Signer`, `ChainMemo`
- Amounts use per-chain minor units (wei, lamports, sats) plus a display asset code

**Compensation mechanics.**
- Post bounty on a funding chain → simulated escrow → release legs may pay **different** chains
- Split N-ways with per-leg chain/address/fee/confirmation rules and remainder policy
- Fee quotes and confirmation policies are App Intent parameters / entity properties, not globals
- Cross-app: Deedmark seal can unlock a multi-chain escrow release; Chitbook IOU bridges until a simulated chain pays

**Apple Intelligence / App Intents fit.**
- Entity queries over wallets, chains, open bounties, and pending multi-chain legs
- `@AppIntent(.tool)` for “release escrow leg on chain X to address Y”
- App Skills guiding Siri through chain pick → fee confirm → multi-leg release
- PCC reasoning for contested cross-chain split plans
- Agentic flows that gather evidence then pay across chains in the simulator
- Partner models for specialized risk / fee-copy (optional)

---

## 3. Chitbook

**One-liner.** A deliberately basic internal ledger: credits, IOUs, and simple settlement entries with no bank, no chain, and no StoreKit — just chits people honor.

**Real-world concept.** A Fabriano paper mill keeps favor chits for damp-pack shifts; a Tbilisi print room tracks quince-commission overtime as credits; a Lucanas shearing desk records “second card” IOUs between neighbors. The point is the simplest honest book that still needs App Intents, entities, structured output, and tests.

**Primary settings (recurring).**
- Fabriano Mill Desk, Italy — damp-pack shift chits
- Vera District Print Room, Tbilisi — overtime credits
- Lucanas Shearing Nail, Peru — neighbor IOUs
- Haarlem Bite Bench — acid-bath favor tallies
- Arequipa Scour Shed — kilo-credit swaps
- Qamsar Still House, Iran — copper-still cook chits
- La Paz Shawl Counter — spoken-markup IOUs
- Champagnole Spruce Yard — board-loan settlements

**Core domain models / entities.**
- `Chit`, `CreditBalance`, `IOUNote`, `SettlementEntry`, `Desk`, `Counterparty`, `TallyMark`
- Units are domain-native: sheets, kilos, hours, bolivianos-as-favor, impressions

**Compensation mechanics.**
- Issue credit / record IOU / settle pair / reverse mistaken entry
- No interest, no FX — settlement is matching two marks
- Family or workshop shared desks with soft ownership

**Apple Intelligence / App Intents fit.**
- Dense `AppEntity` + `EntityQuery` / `EntityStringQuery` / `EnumerableEntityQuery` coverage
- `AppIntentsTesting` scaffolding (agents, not product)
- `@Generable` settlement proposals streamed as partials
- On-device sessions that turn spoken tallies into structured chits
- Evaluations comparing ledger-summary phrasing across models

---

## 4. Deedmark

**One-liner.** Grants certificates as rewards for favors or strong performance, evidenced by text messages, photos, public posts, or reports and tasks completed by someone’s agents.

**Real-world concept.** A Kyoto temple volunteer network seals a “dawn-sweep” certificate from a photo of the stone path; a Lyon marionette coop certifies a repair after reading a WhatsApp thread; a municipal Accra drainage crew issues a deedmark when an agent files a completed silt-report. The certificate is the compensation.

**Primary settings (recurring).**
- Kiyomizu Dawn Sweep Network, Kyoto — photo-evidenced seals
- Lyon Marionette Coop — message-thread repairs
- Accra Drainage Desk — agent-filed silt reports
- Oaxaca Clay Guild — post-evidenced kiln favors
- Georgian National Museum Works on Paper, Tbilisi — task-completion seals
- Wellington Ferry Co-op — crew photo attestations
- Bergen Boatwright Shed — mechanical favor certificates
- Mapo Webtoon Bench, Seoul — panel-pass certificates from critique posts

**Core domain models / entities.**
- `Certificate`, `EvidenceBundle`, `Attestation`, `FavorBrief`, `AgentReport`, `SealTemplate`, `RevocationNote`
- Evidence kinds: `messageThread`, `photoAsset`, `publicPost`, `agentTaskReport`

**Compensation mechanics.**
- Assemble evidence → draft certificate → confirm → seal / revoke
- Certificates can unlock Honorarium packs or Hashpurse bounty releases (cross-app schemas)
- Public vs workshop-private seals

**Apple Intelligence / App Intents fit.**
- Spotlight `IndexedEntity` for certificates and evidence
- Onscreen awareness of a photo or message under review
- Image understanding of photographic evidence
- Vision + Spotlight system tools
- App Skills orchestrating evidence → seal → notify
- Siri AI tool intents with `visibility: .internal` for draft-only seals
- `@AppEntity(.generable)` / `TransientAppEntity` for draft certificates

---

## 5. Painted Bench

**One-liner.** Identifies and evaluates remarkable art and concepts from artists and businesses — the critical desk that scores, compares, and explains why something is excellent.

**Real-world concept.** An Albertina bench slip that scores an intaglio impression; a Seoul concept lab that rates a webtoon panel’s composition; a Buenos Aires studio that evaluates a festival poster series; a Cape Town listening room that critiques a highlife arrangement. Compensation here is recognition and ranked critique that other mega-apps may treat as evidence or unlock criteria.

**Primary settings (recurring).**
- Albertina Bench, Vienna — impression score cards
- Mapo Concept Lab, Seoul — panel composition scores
- Palermo Poster Atelier, Buenos Aires — series evaluation
- District Six Listening Room, Cape Town — arrangement critiques
- Georgian National Museum Works on Paper, Tbilisi — commission quality
- Kyoto Koto Workshop — timbre / form critiques
- Lyon Design Coop — product-concept rubrics
- Wellington Civic Gallery — public-art brief scoring

**Core domain models / entities.**
- `WorkOnBench`, `Rubric`, `ScoreCard`, `CritiqueNote`, `ArtistProfile`, `ConceptBrief`, `ComparisonSet`
- Scores are structured (`@Generable`) with guided ranges, not free-float vibes

**Compensation mechanics.**
- A Painted Bench score card can mint a Deedmark certificate, unlock an Honorarium pack, or release a Hashpurse (multi-chain) bounty
- “Amazing” is operationalized by rubrics per medium (print, music, product concept, architecture brief)

**Apple Intelligence / App Intents fit.**
- `SystemLanguageModel` sessions with medium-specific instructions
- `@Generable` / `@Guide` score cards and streaming partials
- Tool calling (Vision for works, Spotlight for prior score cards)
- `PrivateCloudComputeLanguageModel` for deep reasoning critiques (32K context, reasoning levels)
- Agentic flows + `DynamicProfile` switching on-device ↔ PCC
- `LanguageModel` protocol + partner / Core ML / MLX integrations
- Evaluations framework datasets and rubrics (on-device vs PCC vs reasoning)
- Debugging, token/latency profiling, `fm` CLI recipes

---

## Cross-app compensation bridges

These bridges keep the five apps one theme without merging them:

| Bridge | From → To | What moves |
| --- | --- | --- |
| Tip unlocks a seal | Honorarium → Deedmark | Entitlement proves eligibility to mint |
| Certificate releases bounty | Deedmark → Hashpurse | Seal is multi-chain escrow evidence |
| Score becomes certificate | Painted Bench → Deedmark | Score card above threshold |
| IOU bridges a split | Chitbook → Hashpurse | Local chit until a simulated chain pays |
| Offering transfer | Honorarium ↔ Painted Bench | App Schema content transfer of a pack tied to a scored work |

Chapter 06 uses App Schemas, Shortcuts and JSON handoffs. Chapter 05 shows local indexing and removal separately. See [DeskHandoff](Packages/MultivitaminCatalog/Sources/MultivitaminCatalog/DeskHandoff.swift) for the routes and checks.
