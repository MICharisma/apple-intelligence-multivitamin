# Mega-apps

Five coherent apps, one compensation theme. Every Multivitamin example lives inside one of these hosts so the catalog feels like product work instead of a drawer of demos.

| ID | Name | Compensation style |
| --- | --- | --- |
| `honorarium` | **Honorarium** | StoreKit / IAP tips, tiers, unlock packs, entitlements |
| `hashpurse` | **Hashpurse** | Crypto bounties, splits, wallet-tracked payouts |
| `chitbook` | **Chitbook** | Internal ledger: credits, IOUs, simple settlements |
| `deedmark` | **Deedmark** | Certificates as rewards, backed by evidenced deeds |
| `assay-bench` | **Assay Bench** | Identify and evaluate art, design, and concepts |

Shared package: `MultivitaminCatalog` indexes every example → host app → feature slot. See [ARCHITECTURE.md](ARCHITECTURE.md).

---

## 1. Honorarium

**One-liner.** A StoreKit-backed tip and unlock desk for ateliers, schools, workshops, and small venues that compensate people with paid tiers, tip jars, and unlockable packs.

**Real-world concept.** Think of a Portuguese pastelaria that unlocks a Christmas-order pack after a tip, a Kyoto shamisen school that sells lesson tiers, or a Cape Town jazz club that entitles members to backstage setlists. Compensation is Apple's commerce stack: products, subscriptions, consumable tips, non-consumable unlocks, and entitlement checks.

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

**One-liner.** A crypto compensation purse for bounties, multi-party splits, and wallet-tracked payouts across co-ops, festivals, and open-source desks.

**Real-world concept.** A Reykjavík geothermal co-op splits a repair bounty three ways; a Seoul webtoon studio pays panel cleanup in a tracked purse; a Buenos Aires print collective settles festival tip-outs on-chain-style (simulated locally — no live chain required for Multivitamin examples).

**Primary settings (recurring).**
- Hellisheiði Turbine Desk, Reykjavík — repair bounties
- Mapo Webtoon Bench, Seoul — panel cleanup purses
- Palermo Print Collective, Buenos Aires — festival splits
- Wellington Ferry Co-op — crew tip-outs
- Chiang Mai Loom Lab — craft bounty escrow
- Tallinn Open Firmware Desk — OSS patch bounties
- Lagos Market Radio — listener tip splits to hosts
- Bergen Dockside Hack Night — wallet-tracked tool loans

**Core domain models / entities.**
- `Wallet`, `BountyBrief`, `SplitPlan`, `PayoutLedgerEntry`, `EscrowHold`, `Signer`, `ChainMemo` (local simulation)
- Amounts carry currency codes and optional satoshi/wei-style minor units for idiom variety

**Compensation mechanics.**
- Post bounty → hold escrow → release on evidence
- Split N-ways with remainder rules
- Wallet-tracked payouts with confirmation prompts
- Cross-app transfer of a bounty brief into Deedmark (certificate) or Chitbook (IOU bridge)

**Apple Intelligence / App Intents fit.**
- Entity queries over wallets and open bounties
- `@AppIntent(.tool)` for “release escrow to signer”
- App Skills for multi-step bounty fulfillment
- PCC reasoning for contested split plans
- Agentic flows that gather evidence then pay
- Partner models for specialized risk copy (optional)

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

## 5. Assay Bench

**One-liner.** Identifies and evaluates remarkable art and concepts from artists and businesses — the critical desk that scores, compares, and explains why something is excellent.

**Real-world concept.** An Albertina bench slip that assays an intaglio impression; a Seoul concept lab that scores a webtoon panel’s composition; a Buenos Aires studio that evaluates a festival poster series; a Cape Town listening room that assays a highlife arrangement. Compensation here is recognition and ranked critique that other mega-apps may treat as evidence or unlock criteria.

**Primary settings (recurring).**
- Albertina Bench, Vienna — impression assays
- Mapo Concept Lab, Seoul — panel composition scores
- Palermo Poster Atelier, Buenos Aires — series evaluation
- District Six Listening Room, Cape Town — arrangement assays
- Georgian National Museum Works on Paper, Tbilisi — commission quality
- Kyoto Koto Workshop — timbre / form critiques
- Lyon Design Coop — product-concept rubrics
- Wellington Civic Gallery — public-art brief scoring

**Core domain models / entities.**
- `WorkUnderAssay`, `Rubric`, `ScoreCard`, `CritiqueNote`, `ArtistProfile`, `ConceptBrief`, `ComparisonSet`
- Scores are structured (`@Generable`) with guided ranges, not free-float vibes

**Compensation mechanics.**
- Assay produces a score card that can mint a Deedmark certificate, unlock an Honorarium pack, or release a Hashpurse bounty
- “Amazing” is operationalized by rubrics per medium (print, music, product concept, architecture brief)

**Apple Intelligence / App Intents fit.**
- `SystemLanguageModel` sessions with medium-specific instructions
- `@Generable` / `@Guide` score cards and streaming partials
- Tool calling (Vision for works, Spotlight for prior assays)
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
| Certificate releases bounty | Deedmark → Hashpurse | Seal is escrow evidence |
| Assay becomes certificate | Assay Bench → Deedmark | Score card above threshold |
| IOU bridges a split | Chitbook → Hashpurse | Local chit until wallet pays |
| Offering transfer | Honorarium ↔ Assay Bench | App Schema content transfer of a pack tied to a scored work |

App Schemas and Spotlight indexing are the primary transfer surfaces; examples that use a bridge still name a **single host** mega-app (the one that owns the primary type) and mention the peer in the scenario text.
