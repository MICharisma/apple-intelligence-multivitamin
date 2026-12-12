# Hashpurse design

Design for the **Hashpurse** mega-app (`hashpurse`): a simulated, local-only multi-chain payout desk. This document plans the product, the `HashpurseKit` domain spine, and how all **48** catalog examples sit on that spine. It does not bottle feature code. The workspace scaffold (ARCHITECTURE PR #2) and Mike’s answers to the [open calls](#open-design-calls-for-mike) come first.

Sources of truth for IDs, settings, and idioms: [APPS.md](../../APPS.md#2-hashpurse), [ARCHITECTURE.md](../../ARCHITECTURE.md#hashpurse-multi-chain-simulated), [CATALOG.md](../../CATALOG.md), `multivitamin.json`. Host distribution in the catalog is 48 Hashpurse examples across features 01–18. Peer bridges that Hashpurse consumes but does not host (`07-deedmark-to-hashpurse-seal` in Deedmark, `12-iou-bridge-agent` in Chitbook) stay in those kits.

SDK assumptions match the repo: Swift 6.2, strict concurrency, iOS 27 / macOS 27, Siri AI Preview APIs on 27.3+.

---

## 1. Product and UX spine

Hashpurse is one desk that posts a bounty on a funding chain, escrows it in the simulator, quotes a fee per payout leg, and releases those legs onto **whatever chain each payee actually uses**. A leg’s chain is data on the leg, not a mode switch for the whole app.

The worked desk story, the one the screens are built around:

1. **Sigríður Jónsdóttir** at Hellisheiði Turbine Desk posts a blade-repair bounty funded on **Base**.
2. **Ji-woo Park** at Mapo Webtoon Bench splits panel cleanup across **Solana**, **Lightning**, and **Base**.
3. **Lucía Fernández** at Palermo Print Collective escrows a five-way festival tip-out on **Ethereum** and pays legs on **Base** (and, when the skill requires it, waits on **Solana** too).
4. **Adaeze Okonkwo** at Lagos Market Radio takes a listener tip as a **Lightning** invoice and settles the hosts onto **Base**.
5. **Aroha Tamati** at Wellington Ferry Co-op tips the crew on **Lightning**, with a **Bitcoin** on-chain fallback in the same purse.
6. **Siriwan Chaiyasit** at Chiang Mai Loom Lab holds a craft bounty in **Solana** escrow and confirms a prioritization-fee quote before release.
7. Tallinn Open Firmware Desk imports an OSS brief funded on **Ethereum** whose legs pay on **Base**.
8. Bergen Dockside Hack Night drafts the payout memo that names every leg’s chain, fee, and confirmation policy.

Same five chains everywhere: Ethereum, Base, Solana, Bitcoin, Lightning. Amounts are per-chain minor units (wei, lamports, sats). The desk shows asset codes beside them. It does not net legs into a fiat total.

### Navigation

iOS uses four tabs. macOS uses the same four destinations in a sidebar. Composer, fee quote, and confirmation dialogs are sheets, so a Siri result and a tap land on the same types.

| Destination | Job |
| --- | --- |
| **Desk** | Open bounties grouped by funding chain. Status chips: drafting, escrowed, releasing, settled, bridged. |
| **Splits** | `SplitPlan` rows. Each row expands to its `SplitLeg`s: payee, destination chain, minor units, fee, confirmation policy, leg status. |
| **Rail** | In-simulator confirmation tracking. One section per chain mempool, plus Lightning invoices (open, held, settled, expired). |
| **Purse** | Wallets. A wallet holds many `ChainAddress`es. Balances are keyed by `ChainID`. |

The composer is a sheet on Desk: title, safety scope, funding `ChainID`, escrow amount, releasers. The fee sheet is presented from a leg, from the split board, or from Siri before confirmation. It quotes one `FeeQuote` per leg in that leg’s asset.

### Primary path

**Post.** Composer writes a `Bounty` pinned to one funding chain and a matching `EscrowHold`. Reykjavík’s Action Button skips the sheet and posts the turbine bounty with default `ChainID.base` (`03-reykjavik-action-button-bounty`).

**Split.** The split board adds legs. Each leg carries its own `ChainAddress`. Seoul’s three-leg plan (Solana, Lightning, Base) is the reference shape (`04-seoul-webtoon-split-plan`). A transient preview exists before the purse commits (`04-split-preview-transient`).

**Quote.** The fee sheet asks the chain’s in-memory adapter for a `FeeQuote` and shows it next to the leg’s `ConfirmationPolicy`. Chiang Mai’s dialog is the reference copy: prioritization fee plus slot depth (`13-chiang-mai-escrow-confirm`). Comparing fees is a side-by-side of those quotes, each in its own minor unit. The sheet refuses to add wei to sats.

**Confirm.** Release always goes through a confirmation summary that lists chain, amount, fee, and depth per leg (`03-buenos-aires-festival-split-confirm`). Lagos renders the same facts as a SwiftUI snippet after a Lightning tip (`04-lagos-radio-tip-snippet`).

**Track.** On confirm, the funding-chain adapter moves the escrow spend into that chain’s mempool, and each destination adapter tracks its own spend or invoice. The Rail advances only when the operator steps the canned clock (or a test ticks it). Lightning settles when the simulator reveals a preimage; it has no block mempool. Bitcoin fallback for Wellington is a separate on-chain spend that appears only if the invoice expires.

**Bridge.** A remainder that is still pending after the policy timeout can be exported as a Chitbook chit schema (`03-hashpurse-to-chitbook-bridge`). Export is an explicit Desk action. Settled legs stay in the Hashpurse ledger.

### Siri and Shortcuts on the same spine

Shortcuts and Siri call the same intents the buttons call.

| Surface | What the operator says or presses | Intent |
| --- | --- | --- |
| Action Button | Hardware press at Hellisheiði | `PostTurbineBounty`, `ChainID.base` already filled, no follow-up prompts |
| App Shortcut | “Tip \($host) on \($chain)” at Lagos Market Radio | Phrase tokens bind a host entity and a `ChainID` (`04-lagos-split-phrases`) |
| Spotlight | “Solana escrow” at Chiang Mai | Human title carries the chain noun, the fee, and the depth (`13-chiang-mai-escrow-spotlight`) |
| Siri tool | “Release the turbine legs” | Tool takes `ChainAddress` entities resolved by query (`03-turbine-release-tool`) |
| Skill | Multi-step post, quote, confirm, release | Section 4 |

Spotlight’s searchable text for a bounty names funding and destination chains (`03-seoul-bounty-semantic`). Wallet index entries carry the nickname and `ChainFamily` only (`04-wellington-wallet-index`).

---

## 2. Simulated multi-chain domain model (`HashpurseKit`)

Package layout, once the scaffold exists:

```
Packages/HashpurseKit/Sources/HashpurseKit/
  Domain/        # Sendable value types below
  Simulation/    # per-chain ledger, mempool, canned clock, fixtures
  Entities/      # AppEntity projections — later waves
  Intents/
  Skills/
  FoundationModels/
  Examples/FNN/  # bottled examples, not part of this design PR
```

Kits do not import each other. Cross-app DTOs live in `MultivitaminCatalog`.

### Simulation boundary

Adapters read and write **in-memory ledgers, canned fee schedules, and a fake confirmation clock**. Addresses, transaction ids, and invoices are vivid fixtures (`base:0xheli-blade-19`, `lnbc1…reykjavik-crew`, `sol:MapoPanel7…`). The simulator has no RPC client, no broadcast path, no seed phrase, and no hardware-wallet type. A later HP0 test should reject fixture strings that look like a 20-byte hex address or a mainnet bech32 payload, so a bottling agent cannot “helpfully” make them real.

`13-hashpurse-remote-partner` may still conform `LanguageModel` over `URLSession` for **prose tone**. That call is not a chain adapter. See open call 5.

### Chains

`ChainID` is the `AppEnum` intents take as `@Parameter`. `Chain` is the static descriptor. `ChainFamily` is the coarse label Spotlight is allowed to index.

| `ChainID` | `ChainFamily` | Asset | Minor unit | Fee market (canned) | Confirmation |
| --- | --- | --- | --- | --- | --- |
| `ethereum` | `evm` | ETH | wei | gas | block depth |
| `base` | `evm` | ETH | wei | L2 execution fee | L2 block depth |
| `solana` | `solana` | SOL | lamports | prioritization fee | slots |
| `bitcoin` | `bitcoin` | BTC | sats | sat per vbyte | block depth |
| `lightning` | `lightning` | BTC | sats | routing fee, stored in millisatoshis on the quote | preimage, or hold expiry |

Base and Ethereum share an address *shape* and an asset code. They do not share a ledger, a mempool, or a fee schedule. A Base address is not spendable on the Ethereum adapter.

Proposed canned defaults (open call 3): Ethereum depth 12, Base depth 10, Solana 32 slots, Bitcoin depth 2, Lightning settles on preimage within 40 clock ticks or the hold expires. Depth counts simulator ticks, not wall-clock time.

### Value types

Planned Swift 6 spine. These are the types bottling should grow into `Domain/`. They are not compiled in this PR.

```swift
enum ChainFamily: String, Sendable, Codable, AppEnum {
    case evm, solana, bitcoin, lightning
}

enum ChainID: String, Sendable, Codable, AppEnum {
    case ethereum, base, solana, bitcoin, lightning
}

struct Chain: Sendable, Codable, Identifiable {
    var id: ChainID
    var family: ChainFamily
    var assetCode: String          // "ETH", "SOL", "BTC"
    var minorUnitName: String      // "wei", "lamports", "sats"
    var confirmationKind: ConfirmationKind
}

enum ConfirmationKind: String, Sendable, Codable {
    case blocks, slots, preimage
}

/// Chain-scoped. A display string is meaningless without `chain`.
struct ChainAddress: Hashable, Sendable, Codable, Identifiable {
    var id: String                 // stable, e.g. "addr.hellisheidi.base.blade-19"
    var chain: ChainID
    var nickname: String           // "Hellisheiði blade purse"
    var display: String            // fixture, e.g. "base:0xheli-blade-19"
}

struct Wallet: Identifiable, Sendable, Codable {
    var id: String                 // "wallet.wellington.ferry-coop"
    var nickname: String
    var addresses: [ChainAddress]
}

struct Signer: Identifiable, Sendable, Codable {
    var id: String
    var displayName: String        // "Sigríður Jónsdóttir"
    var gitAuthor: String?         // Tallinn string-query only
    var addresses: [ChainAddress]
    /// Desk-local capability token. Never a seed, never indexed.
    var capabilityHandle: String
}

/// Int64 is the EntityPropertyQuery sort key (Seoul). Fixtures stay under
/// 2 ETH of wei, 50 SOL of lamports, and 0.05 BTC of sats.
struct MinorUnits: Hashable, Sendable, Codable {
    var chain: ChainID
    var amount: Int64
}

struct FeeQuote: Sendable, Codable, Identifiable {
    var id: String
    var chain: ChainID
    var minorUnits: MinorUnits
    var routingMillisatoshis: Int64?   // Lightning only; UI still speaks sats
    var marketLabel: String            // "Base L2 execution", "Solana prioritization"
    var quotedAtTick: UInt64
}

struct ConfirmationPolicy: Sendable, Codable {
    var chain: ChainID
    var requiredDepth: Int             // blocks, slots, or 0 once a preimage is required
    var timeoutTicks: Int
}

struct SplitLeg: Identifiable, Sendable, Codable {
    var id: String
    var payee: Signer.ID
    var destination: ChainAddress
    var minorUnits: MinorUnits         // destination.chain == minorUnits.chain
    var feeQuote: FeeQuote
    var confirmation: ConfirmationPolicy
    var status: LegStatus
}

enum LegStatus: String, Sendable, Codable {
    case draft, quoted, inMempool, confirmed, expired, bridged
}

struct SplitPlan: Identifiable, Sendable, Codable {
    var id: String
    var legs: [SplitLeg]               // product rule: 2...6, matching @Guide
    var remainder: RemainderPolicy
}

enum RemainderPolicy: String, Sendable, Codable {
    case retainOnFundingChain
    case bridgeToChitbook             // explicit export, schema in MultivitaminCatalog
}

struct BountyBrief: Sendable, Codable {
    var title: String
    var safetyScope: String            // "blade repair", "panel cleanup", …
    var fundingChain: ChainID
    var destinationChains: [ChainID]
}

struct EscrowHold: Identifiable, Sendable, Codable {
    var id: String
    var bountyID: Bounty.ID
    var fundingChain: ChainID
    var minorUnits: MinorUnits
    var releaserIDs: [Signer.ID]       // desk-scoped; payees are not releasers
    var status: EscrowStatus
}

enum EscrowStatus: String, Sendable, Codable {
    case open, funded, releasing, settled, cancelled
}

struct Bounty: Identifiable, Sendable, Codable {
    var id: String                     // "bounty.hellisheidi.blade-19"
    var brief: BountyBrief
    var escrow: EscrowHold
    var plan: SplitPlan?
    var settingID: String              // "hellisheidi-turbine-desk"
}

enum Payout: Sendable, Codable, Identifiable {
    case evm(SimulatedTx)
    case solana(SimulatedTx)
    case bitcoin(SimulatedTx)
    case lightning(LightningInvoice)

    var id: String { /* tx or invoice id */ "" }
}

struct SimulatedTx: Identifiable, Sendable, Codable {
    var id: String                     // "tx.base.heli-blade-19.release"
    var chain: ChainID
    var from: ChainAddress
    var to: ChainAddress
    var minorUnits: MinorUnits
    var fee: FeeQuote
    var status: TxStatus
    var confirmations: Int
}

enum TxStatus: String, Sendable, Codable {
    case queued, included, confirmed, dropped
}

struct LightningInvoice: Identifiable, Sendable, Codable {
    var id: String
    var payee: ChainAddress            // chain == .lightning
    var bolt11Fixture: String          // "lnbc1…reykjavik-crew"
    var sats: Int64
    var kind: InvoiceKind
    var status: InvoiceStatus
}

enum InvoiceKind: String, Sendable, Codable {
    case tip                           // Lagos, Wellington crew tips
    case hold                          // escrow release that waits on evidence
}

enum InvoiceStatus: String, Sendable, Codable {
    case open, held, settled, expired
}

struct ChainMemo: Sendable, Codable {
    var bountyID: Bounty.ID
    var prose: String                  // names chain, fee, and policy per leg
}

struct PayoutLedgerEntry: Identifiable, Sendable, Codable {
    var id: String
    var bountyID: Bounty.ID
    var payout: Payout
    var tick: UInt64
}
```

`SplitLeg.destination.chain`, `minorUnits.chain`, and `feeQuote.chain` are the same value. The type system documents that; the simulator asserts it on submit so a Base amount cannot land on a Solana account.

### Ledger and mempool

Each `ChainID` owns one adapter. Ethereum and Base are separate EVM adapters with separate state. Bitcoin is a UTXO set of vivid outpoints (`btc:ferry-aroha-vout0`). Lightning keeps invoices and preimages, not a mempool.

```swift
protocol ChainAdapter: Sendable {
    var chain: ChainID { get }
    func quoteFee(for draft: SpendDraft) async -> FeeQuote
    func submit(_ draft: SpendDraft) async throws -> Payout
    func balance(_ address: ChainAddress) async -> MinorUnits
    func tick() async
}

actor ChainLedger {
    // balances and, on Bitcoin, UTXOs — memory only
}

actor ChainMempool {
    // EVM and Solana: queued SimulatedTx, inclusion delay, then depth
    // Bitcoin: same shape over UTXOs
    // Lightning: unused; invoices settle in LightningBook
}

actor SimulationClock {
    private(set) var tick: UInt64
    func step() async  // advances every mempool one tick
}
```

`MultiChainWalletStore` is the `@MainActor` `@Observable` the Wellington intent mutates (`13-wellington-ferry-payout`). The store holds projections for SwiftUI. Commits hop to the adapters. The intent never touches a URL.

Canonical fixtures the screens and the 48 examples share:

| Fixture id | Chain | Display |
| --- | --- | --- |
| `addr.hellisheidi.base.blade-19` | Base | `base:0xheli-blade-19` |
| `addr.hellisheidi.ethereum.machinist` | Ethereum | `eth:0xheli-machinist-3` |
| `addr.mapo.solana.panel-7` | Solana | `sol:MapoPanel7…` |
| `addr.mapo.lightning.inker` | Lightning | `lnbc1…mapo-inker` |
| `addr.mapo.base.colorist` | Base | `base:0xmapo-color-7` |
| `addr.palermo.ethereum.press` | Ethereum | `eth:0xpalermo-press-4` |
| `addr.lagos.lightning.adaeze` | Lightning | `lnbc1…lagos-okonkwo` |
| `addr.lagos.base.host` | Base | `base:0xlagos-host-2` |
| `addr.wellington.lightning.crew` | Lightning | `lnbc1…reykjavik-crew` is Reykjavík’s; Wellington uses `lnbc1…ferry-crew` |
| `addr.wellington.bitcoin.fallback` | Bitcoin | `btc:ferry-aroha-vout0` |
| `addr.chiangmai.solana.loom` | Solana | `sol:loom-chaiyasit-2` |
| `addr.tallinn.ethereum.firmware` | Ethereum | `eth:0xtallinn-firmware-8` |
| `addr.tallinn.base.patch` | Base | `base:0xtallinn-patch-1` |

Wellington’s crew invoice is `lnbc1…ferry-crew`. `lnbc1…reykjavik-crew` stays the Hellisheiði Lightning fixture from APPS.md, available when a turbine leg needs it.

### How the Apple Intelligence surface projects over the spine

Domain types stay free of App Intents so the simulator can be reasoned about, and tested later, without a query. Projections are thin and stable.

**`AppEntity`.** `WalletEntity`, `ChainAddressEntity`, `BountyBriefEntity`, `SignerEntity`, and `SplitLegEntity` wrap the domain ids. `ChainID` itself is the `AppEnum` parameter (`03-reykjavik-turbine-bounty-post`), not an entity. Queries:

- `EnumerableEntityQuery` lists Hellisheiði wallets and their Base and Ethereum addresses (`03-reykjavik-wallet-enumerable`).
- `EntityPropertyQuery` filters Seoul bounties on status, funding `ChainID`, and `minorUnitAmount` (`04-seoul-bounty-property-query`).
- `EntityStringQuery` matches a Tallinn signer’s name, git-author string, or address display fragment (`13-tallinn-signer-string`).

Ids are the domain ids (`wallet.wellington.ferry-coop`, `addr.wellington.lightning.crew`). Feature 09’s stability test relaunches and expects those strings unchanged (`13-wallet-enumerable-stable-ids`).

**`IndexedEntity`.** `BountyBriefEntity`’s `contentDescription` includes the funding chain and each destination chain (`03-seoul-bounty-semantic`). `WalletEntity` indexes nickname plus `ChainFamily` labels and leaves out `display`, `capabilityHandle`, preimages, and mempool nonces (`04-wellington-wallet-index`).

**`@AppEntity(.generable)` and `TransientAppEntity`.** Preview-availability (27.3+) types, recorded in the example README when bottled:

- `ChainMemoEntity` is `@AppEntity(.generable)` with `@Guide` on each `ChainID` field so the Bergen memo cannot omit a leg’s chain (`13-payout-memo-generable`).
- `SplitPlanDraftEntity` is a `TransientAppEntity` holding `[SplitLeg]` and fees. A separate commit tool writes the purse (`04-split-preview-transient`). The draft is not indexed.

**`@Generable` (Foundation Models, not App Intents).** `SplitPlan` generation uses `@Guide` for a 2…6 leg count and a nested `ChainID` (`03-split-plan-generable`). Risk notes stream as `PartiallyGenerated` with optional chain fields until the model fills them (`04-bounty-risk-partial`). These generable structs are the model’s output shape; the commit path copies them into domain values only after confirmation.

**App Schemas.** Declared in `MultivitaminCatalog`, transferred as `Transferable` payloads:

| Schema | Direction | Payload |
| --- | --- | --- |
| `hashpurse.split-remainder` | Hashpurse → Chitbook | `ChainID`, minor units, bounty id, leg ids still unconfirmed (`03-hashpurse-to-chitbook-bridge`) |
| `hashpurse.bounty-brief` | Mail / file → Hashpurse | Funding `Chain`, destination `SplitLeg` graph. Tallinn’s brief is Ethereum in, Base legs out (`04-bounty-brief-schema`) |
| `deedmark.certificate` | Deedmark → Hashpurse | Peer example `07-deedmark-to-hashpurse-seal` (Deedmark-hosted). Hashpurse treats the seal as escrow-release evidence: funding chain plus legs. |

No schema carries a capability handle, a preimage, or a full wallet.

---

## 3. Catalog mapping (48 examples)

Every Hashpurse row in `multivitamin.json`. The idiom column is the catalog string, unchanged. “Desk role” says which part of the spine the example flexes, so the 48 slots stay one product.

Features 05, 06, 11, 13, 17, and 18 have two Hashpurse slots (03 and 04). The other twelve features also have slot 13. Nothing here renumbers a slot.

### 01 — App Intent actions

| ID | Setting | Desk role | Idiom |
| --- | --- | --- | --- |
| `03-reykjavik-turbine-bounty-post` | Hellisheiði Turbine Desk, Reykjavík | Composer: Sigríður posts the blade bounty funded on Base; result opens the bounty | `AppIntent` with `ChainID` `AppEnum` `@Parameter` + `OpensIntent` |
| `04-seoul-webtoon-split-plan` | Mapo Webtoon Bench, Seoul | Split board: Ji-woo’s three legs pay Solana, Lightning, and Base | `@Parameter var legs: [SplitLegEntity]` each carrying `ChainAddress` |
| `13-wellington-ferry-payout` | Wellington Ferry Co-op | Purse: Aroha releases Lightning invoices and a Bitcoin fallback into the observable store | `@MainActor` `AppIntent` mutating `@Observable` `MultiChainWalletStore` |

### 02 — Dialogs, confirmations, snippets

| ID | Setting | Desk role | Idiom |
| --- | --- | --- | --- |
| `03-buenos-aires-festival-split-confirm` | Palermo Print Collective, Buenos Aires | Confirm sheet: Lucía’s five-way tip-out, Ethereum escrow, Base legs | `NeedsConfirmation` summarizing per-leg chain + fee |
| `04-lagos-radio-tip-snippet` | Lagos Market Radio | Snippet: Adaeze’s Lightning invoice plus the Base host legs | `SnippetIntent` showing `LightningInvoice` + Base `ChainAddress` legs |
| `13-chiang-mai-escrow-confirm` | Chiang Mai Loom Lab | Dialog: Siriwan’s Solana release shows `FeeQuote` and `ConfirmationPolicy` | dialog `ParameterSummary` including `FeeQuote` + `ConfirmationPolicy` |

### 03 — App entities and queries

| ID | Setting | Desk role | Idiom |
| --- | --- | --- | --- |
| `03-reykjavik-wallet-enumerable` | Hellisheiði Turbine Desk, Reykjavík | Purse picker: wallets with nested Base and Ethereum addresses | `EnumerableEntityQuery` over `WalletEntity` with nested `ChainAddress` |
| `04-seoul-bounty-property-query` | Mapo Webtoon Bench, Seoul | Desk filter on status, funding `ChainID`, and minor units | `EntityPropertyQuery` comparing `chainID` + `minorUnitAmount` |
| `13-tallinn-signer-string` | Tallinn Open Firmware Desk | Payee field: git-author string or `0x…` / `sol:` fragment | `EntityStringQuery` matching signer name or `ChainAddress` display |

### 04 — Shortcuts, Spotlight, Action Button

| ID | Setting | Desk role | Idiom |
| --- | --- | --- | --- |
| `03-reykjavik-action-button-bounty` | Hellisheiði Turbine Desk, Reykjavík | Action Button posts Base with no prompts | Action Button intent with default `ChainID` parameter value |
| `04-lagos-split-phrases` | Lagos Market Radio | Shortcut phrase binds host and chain | phrases with `\($host)` and `\($chain)` tokens |
| `13-chiang-mai-escrow-spotlight` | Chiang Mai Loom Lab | Spotlight title says Solana fee and depth | human title including chain noun vs internal type name |

### 05 — Spotlight semantic indexing

| ID | Setting | Desk role | Idiom |
| --- | --- | --- | --- |
| `03-seoul-bounty-semantic` | Mapo Webtoon Bench, Seoul | Index the brief with funding and destination chains | `IndexedEntity` `contentDescription` mentioning `ChainID`s |
| `04-wellington-wallet-index` | Wellington Ferry Co-op | Index nickname and `ChainFamily` only | `IndexedEntity` omits secrets; indexes `ChainFamily` only |

### 06 — App Schemas and content transfer

| ID | Setting | Desk role | Idiom |
| --- | --- | --- | --- |
| `03-hashpurse-to-chitbook-bridge` | Palermo Print Collective, Buenos Aires | Export a pending Base↔Lightning remainder as a chit | `Transferable` DTO carrying `ChainID` + minor units |
| `04-bounty-brief-schema` | Tallinn Open Firmware Desk | Import a mailed brief: Ethereum funding, Base legs | App Schema import including `Chain` + `SplitLeg` graph |

### 07 — Siri AI tool intents

| ID | Setting | Desk role | Idiom |
| --- | --- | --- | --- |
| `03-turbine-release-tool` | Hellisheiði Turbine Desk, Reykjavík | Siri releases escrow legs, resolving `ChainAddress` by query | `@AppIntent(.tool)` with `ChainAddress` entity parameters |
| `04-split-preview-transient` | Mapo Webtoon Bench, Seoul | Draft split with per-leg chains and fees, purse unchanged | `TransientAppEntity` draft `SplitPlan` with `[SplitLeg]` |
| `13-payout-memo-generable` | Bergen Dockside Hack Night | Memo entity names chain, fee, and policy for a tool to attach | `@AppEntity(.generable)` with guided `ChainID` fields |

### 08 — App Skills

| ID | Setting | Desk role | Idiom |
| --- | --- | --- | --- |
| `03-turbine-bounty-lifecycle` | Hellisheiði Turbine Desk, Reykjavík | Guide post on Base, escrow, evidence, multi-leg release | `SKILL.md` guidance for chain pick + fee confirm tools |
| `04-festival-tip-out-skill` | Palermo Print Collective, Buenos Aires | Keep Ethereum escrow until Base and Solana legs confirm | avoidance guidance for partial multi-chain release |
| `13-loom-bounty-skill` | Chiang Mai Loom Lab | Weaver-language copy for holds and prioritization fees | dialog tone + chain vocabulary in `SKILL.md` |

### 09 — AppIntentsTesting

| ID | Setting | Desk role | Idiom |
| --- | --- | --- | --- |
| `03-bounty-query-test` | Hellisheiði Turbine Desk, Reykjavík | Out-of-process query for turbine bounties scoped to Base | harness query with chain-scoped matching string |
| `04-split-confirmation-path` | Lagos Market Radio | Accept and reject the Lightning→Base confirmation | confirmation injection for multi-leg `ParameterSummary` |
| `13-wallet-enumerable-stable-ids` | Wellington Ferry Co-op | Relaunch keeps wallet and address ids | id stability for `WalletEntity` + `ChainAddressEntity` |

### 10 — System language model

| ID | Setting | Desk role | Idiom |
| --- | --- | --- | --- |
| `03-bounty-brief-instructions` | Hellisheiði Turbine Desk, Reykjavík | On-device brief must name funding chain, destinations, and scope | `Instructions` requiring `ChainID` fields in prose |
| `04-lagos-transcript-resume` | Lagos Market Radio | Resume a tip-split draft that already pinned chains | `LanguageModelSession(model:transcript:)` preserving chain context |
| `13-chiang-mai-context-budget` | Chiang Mai Loom Lab | Token check before a Solana fee table enters instructions | token/context check before large `FeeQuote` tables |

### 11 — `@Generable` and `@Guide`

| ID | Setting | Desk role | Idiom |
| --- | --- | --- | --- |
| `03-split-plan-generable` | Mapo Webtoon Bench, Seoul | Structured plan, 2…6 signers, chain and address format per leg | `@Guide` on legs array + nested `ChainID` enum |
| `04-bounty-risk-partial` | Tallinn Open Firmware Desk | Stream risk notes while chain fields are still partial; Ethereum fund, Base pay | `PartiallyGenerated` optional `ChainID` fields |

### 12 — Tool calling and system tools

| ID | Setting | Desk role | Idiom |
| --- | --- | --- | --- |
| `03-wallet-balance-tool` | Wellington Ferry Co-op | Model reads simulated balances keyed by `ChainID` | `Tool.call` returning `Generable` `[ChainBalance]` |
| `04-spotlight-bounty-search` | Tallinn Open Firmware Desk | System Spotlight tool searches briefs by chain noun | Spotlight tool query including chain noun |
| `13-escrow-status-tool` | Chiang Mai Loom Lab | Model reads loom escrow state and its funding chain | `Tool` returning `Generable` status + `ChainID` |

### 13 — Image understanding

| ID | Setting | Desk role | Idiom |
| --- | --- | --- | --- |
| `03-turbine-blade-photo-bounty` | Hellisheiði Turbine Desk, Reykjavík | Blade-crack photo drafts a brief and proposes Base as funding | image → `Generable` `BountyBrief` with `ChainID` |
| `04-webtoon-panel-purse` | Mapo Webtoon Bench, Seoul | Panel screenshot sizes lamports vs sats, then a tool call | image understanding before multi-chain `Tool.call` |

### 14 — Private Cloud Compute

| ID | Setting | Desk role | Idiom |
| --- | --- | --- | --- |
| `03-contested-split-moderate` | Palermo Print Collective, Buenos Aires | Moderate reasoning over the five-way plan (Ethereum escrow, Base and Solana legs) | `reasoningLevel` `.moderate` over multi-chain `SplitPlan` |
| `04-32k-bounty-dossier` | Hellisheiði Turbine Desk, Reykjavík | Long repair dossier plus Base and Ethereum fee tables in 32K context | 32K context with multi-chain `FeeQuote` appendix |
| `13-hashpurse-watch-note` | Bergen Dockside Hack Night | Availability note for a watchOS 27 PCC status line; scenario host stays iOS/macOS | cross-platform availability + `ChainID` summary code |

### 15 — Agentic flows

| ID | Setting | Desk role | Idiom |
| --- | --- | --- | --- |
| `03-bounty-evidence-agent` | Hellisheiði Turbine Desk, Reykjavík | On-device tools gather evidence; PCC chooses release chains | on-device tools → PCC handoff choosing `ChainID`s |
| `04-split-negotiation-agent` | Lagos Market Radio | One profile routes Lightning vs Base; the next drafts fees | profile per phase: route chains vs draft fees |
| `13-loom-escrow-agent` | Chiang Mai Loom Lab | Solana escrow states; profile swap when fees or slots are disputed | state machine keyed by `ChainID` + `DynamicProfile` |

### 16 — Model abstraction and partners

| ID | Setting | Desk role | Idiom |
| --- | --- | --- | --- |
| `03-mlx-bounty-local` | Bergen Dockside Hack Night | Mac-local backend drafts a `ChainMemo` offline | `MLXLanguageModel` generating multi-chain `ChainMemo` |
| `04-coreai-split-helper` | Mapo Webtoon Bench, Seoul | Neural Engine backend suggests ratios and destination chains | `CoreAILanguageModel` → `Generable` `SplitPlan` |
| `13-hashpurse-remote-partner` | Tallinn Open Firmware Desk | Partner tone for vulnerability-bounty prose; still emits `ChainID`; no chain I/O | `URLSession` `LanguageModel` conformer, simulated chains only |

### 17 — Evaluations

| ID | Setting | Desk role | Idiom |
| --- | --- | --- | --- |
| `03-split-fairness-eval` | Palermo Print Collective, Buenos Aires | Gold legs and remainder when Base and Lightning both appear | Evaluations dataset with multi-chain gold legs |
| `04-bounty-scope-rubric` | Hellisheiði Turbine Desk, Reykjavík | Fail a brief that drops a destination chain or widens scope | Swift Testing + Evaluations requiring `ChainID` presence |

### 18 — Debugging, profiling, `fm`

| ID | Setting | Desk role | Idiom |
| --- | --- | --- | --- |
| `03-bounty-transcript-dump` | Hellisheiði Turbine Desk, Reykjavík | Inspect a failed Base→Ethereum escrow turn and its `ChainID` tool calls | transcript inspection highlighting `ChainID` tool calls |
| `04-fm-cli-split-repro` | Lagos Market Radio | macOS `fm` recipe matches the in-app Lightning→Base prompt | `fm` recipe with multi-chain schema/prompt file |

---

## 4. Siri AI tool intents, `visibility: .internal`, and App Skills

### What Siri may call in the open

Public tool intents, all backed by the simulator:

| Tool | Reads or writes | Used by |
| --- | --- | --- |
| `QuoteLegFee` | One `FeeQuote` for a `ChainAddress` and an amount | Fee sheet, skills |
| `PreviewSplit` | Returns `SplitPlanDraftEntity`, writes nothing | `04-split-preview-transient` |
| `CommitSplit` | Purse, after `NeedsConfirmation` | Seoul plan, festival tip-out |
| `PostBounty` | Desk + escrow on the funding chain | Turbine lifecycle, Action Button |
| `ReleaseEscrowLeg` | One leg, `ChainAddress` parameters | `03-turbine-release-tool` |
| `AttachChainMemo` | Attaches a generable memo to a bounty | `13-payout-memo-generable` |
| `ReadChainBalances` | `[ChainBalance]` from the ledger | `03-wallet-balance-tool` |
| `ReadEscrowStatus` | Escrow state + funding `ChainID` | `13-escrow-status-tool` |

`CommitSplit` and `ReleaseEscrowLeg` keep their confirmation summaries. A skill may not skip that step by calling a second, quieter tool.

### Fields that stay `visibility: .internal`

Hashpurse’s three feature-07 slots are the public release tool, the transient preview, and the generable memo. The catalog’s `visibility: .internal` idiom slots are Honorarium’s (`02-kyoto-entitlement-internal`, `11-restore-purchases-internal`). Hashpurse still needs internal tools so the public ones can resolve a payee without handing Siri a capability token. Recommendation: ship these tools inside `HashpurseKit` and do not add a 49th example (open call 7).

| Field or tool | Public projection | Internal |
| --- | --- | --- |
| Wallet nickname, per-chain balance, `ChainFamily` badge | `WalletEntity`, Spotlight | — |
| `ChainAddress.nickname` and `ChainID` | Entity subtitle, snippets | — |
| `ChainAddress.display` (fixture string) | `EntityStringQuery` may match a fragment the operator typed (Tallinn). Spotlight does not store it | `ReadChainAddressDisplay` returns the full fixture. `visibility: .internal` |
| `Signer.displayName` | Payee picker | — |
| `Signer.gitAuthor` | String query only, not indexed | — |
| `Signer.capabilityHandle` | Omitted from entities, indexes, schemas, and memos | `ResolveSignerCapability`. `visibility: .internal`. Returns the desk token, never key material |
| Hold-invoice preimage | Omitted. Rail shows settled / held / expired | `ReadHoldPreimage`. `visibility: .internal` |
| Mempool nonce and raw canned fee table | Operator sees one `FeeQuote` and a depth counter | `ReadMempoolNonce`, `DumpFeeSchedule`. Both `.internal` |
| Releaser list on `EscrowHold` | Desk shows display names | Internal check inside `ReleaseEscrowLeg` before the public tool runs |

Internal tools are also omitted from `AppShortcutsProvider`.

### Skill workflows

Skills are guidance. They name preferred tools and refusals. They do not promise a fixed call order (`03-turbine-bounty-lifecycle`). Planned files:

- `Packages/HashpurseKit/Sources/HashpurseKit/Skills/turbine-bounty-lifecycle/SKILL.md`
- `Packages/HashpurseKit/Sources/HashpurseKit/Skills/festival-tip-out/SKILL.md`
- `Packages/HashpurseKit/Sources/HashpurseKit/Skills/loom-solana-bounty/SKILL.md`

Frontmatter keys follow the Siri AI Preview bundle format at bottling time. If a device build rejects a key, that fact goes in `DISCOVERIES.md`, not into a guessed schema here.

#### Workflow A — Compare fees, then pay the split

This is the chain-pick and fee-confirm procedure inside `turbine-bounty-lifecycle`, and the same procedure the Mapo split uses before `PreviewSplit`. Worked case: Ji-woo Park pays three cleaners for one panel, destinations already on the purse (`sol:MapoPanel7…`, `lnbc1…mapo-inker`, `base:0xmapo-color-7`).

```markdown
---
name: hashpurse.fee-compare-split
description: >
  Quote each payout leg in its own chain's minor units, show the quotes,
  then commit a split only after the operator confirms.
---

# Compare fees, then split

Use this when the operator wants a bounty paid to people on different chains.

1. Resolve the bounty and each payee with the public entity queries.
   Prefer an address already on that payee's wallet. Ask which chain only
   when the payee has more than one.
2. Call QuoteLegFee once per leg. Keep each FeeQuote in that chain's asset
   (lamports, sats, wei). Never add those numbers together and never
   invent a won, peso, or dollar total.
3. Call PreviewSplit. Leave the purse unchanged. The draft's signer count
   stays between 2 and 6.
4. Read the confirmation summary aloud: payee nickname, chain name,
   amount with asset code, fee market label, and confirmation depth.
5. Call CommitSplit only after the operator accepts. If they reject,
   stop. Do not call ReleaseEscrowLeg on a draft.
6. Do not call ReadChainAddressDisplay, ResolveSignerCapability,
   ReadHoldPreimage, ReadMempoolNonce, or DumpFeeSchedule. Those stay
   inside the app.
```

#### Workflow B — Turbine bounty, Base escrow through release

Catalog skill `03-turbine-bounty-lifecycle`. Setting: Hellisheiði. Funding chain for this bounty is Base. Run Workflow A when the releaser has not already picked legs.

```markdown
---
name: hashpurse.turbine-bounty-lifecycle
description: >
  Post a Hellisheiði blade-repair bounty on Base, escrow it, attach
  evidence, and release legs after fees are confirmed.
---

# Turbine bounty lifecycle

The operator is Sigríður Jónsdóttir or another Hellisheiði releaser.

Preferred tools, in whatever order the conversation actually needs:
PostBounty (funding chain Base unless they name another), QuoteLegFee,
PreviewSplit, AttachChainMemo, ReleaseEscrowLeg.

- PostBounty before any release. The Action Button path already defaults
  ChainID to Base; do not ask again on that path.
- Treat a Deedmark seal schema, when one is present, as release evidence.
  It is not itself a payout.
- Release one leg at a time with ReleaseEscrowLeg, passing ChainAddress
  entities from the query. Confirm each leg.
- A leg whose ChainAddress is on Solana or Ethereum is normal. Funding
  stays on Base until that chain's ConfirmationPolicy is met.
- If a tool fails, say which chain failed and stop that leg. Do not
  invent a retry against a different chain.
```

#### Workflow C — Festival tip-out must not release early

Catalog skill `04-festival-tip-out-skill`. Setting: Palermo Print Collective. Lucía Fernández escrows on Ethereum. Destination legs include Base and Solana.

```markdown
---
name: hashpurse.festival-tip-out
description: >
  Confirm a Palermo festival tip-out and refuse to release the Ethereum
  escrow while any destination leg is still unconfirmed in the simulator.
---

# Festival tip-out

Use QuoteLegFee and PreviewSplit as in the fee-compare procedure.
The escrow chain is Ethereum. Destination legs are Base and Solana
unless the operator names a different leg.

Avoid:
- Calling ReleaseEscrowLeg on the Ethereum escrow while any Base or
  Solana leg is still draft, quoted, or in the mempool.
- Settling "most" of a five-way split and dropping a quiet leg.
- Exporting a Chitbook remainder unless the operator asks. The bridge
  is the explicit Hashpurse→Chitbook schema, used when a leg has timed
  out, not a silent leftover.

When every destination leg reads confirmed on the Rail, ReleaseEscrowLeg
on the Ethereum hold is allowed, with confirmation.
```

`13-loom-bounty-skill` is the tone sibling, not a fourth flow. Its `SKILL.md` tells Siri to say “prioritization fee” and “slots” for Chiang Mai, to call the Solana escrow a hold, and to keep Workflow A’s confirmation step. It prefers `ReadEscrowStatus` and `QuoteLegFee` over a generic balance read when Siriwan asks whether the loom bounty can move.

---

## 5. On-device vs Private Cloud Compute, evals, and bottling waves

### Where the model runs

On-device means `SystemLanguageModel`. PCC means `PrivateCloudComputeLanguageModel`. Chain adapters stay local in every row. A model may *name* a chain; only an adapter may *move* a simulated balance, and only after confirmation.

| Flow | Model | Why |
| --- | --- | --- |
| Bounty-brief instructions, safety scope, chain names in prose (`03-bounty-brief-instructions`) | On-device | Short structured prose |
| Resume Lagos tip-split from a stored transcript (`04-lagos-transcript-resume`) | On-device | ChainIDs already pinned in the transcript |
| Solana fee table, after a context-size check (`13-chiang-mai-context-budget`) | On-device when the table fits; otherwise trim the table, stay on-device | The check exists so the desk does not silently upload the schedule |
| `SplitPlan` with `@Guide`, 2…6 legs (`03-split-plan-generable`) | On-device | Small generable value |
| Streaming risk notes for one Tallinn brief (`04-bounty-risk-partial`) | On-device | Partials are a single bounty |
| Blade photo → Base brief, panel screenshot → lamports vs sats (`03-turbine-blade-photo-bounty`, `04-webtoon-panel-purse`) | On-device | Feature 13 is the on-device image path |
| Balance, Spotlight search, escrow status tools | On-device session that calls tools | Tool results are simulator state |
| MLX memo on Mac, CoreAI split helper (`03-mlx-bounty-local`, `04-coreai-split-helper`) | Those `LanguageModel` conformers, on machine | Partner/local backends, not PCC |
| Contested five-way Palermo plan (`03-contested-split-moderate`) | PCC, `reasoningLevel: .moderate` | Cross-leg dispute, several chains |
| Hellisheiði repair dossier plus fee appendix (`04-32k-bounty-dossier`) | PCC, 32K context | Does not fit the on-device window |
| Evidence agent (`03-bounty-evidence-agent`) | On-device tools, then PCC to choose `ChainID`s | Handoff is the example’s idiom |
| Lagos negotiation (`04-split-negotiation-agent`) | `DynamicProfile`: on-device to route Lightning vs Base; PCC to draft contested fees | Phase change, not a single default |
| Loom escrow agent (`13-loom-escrow-agent`) | On-device while the state machine is quiet; PCC when fees or slots are disputed | Profile follows the dispute |
| Bergen watch status line (`13-hashpurse-watch-note`) | PCC only where watchOS 27 reports it available; the catalog scenario itself runs on the iOS/macOS host | Availability branch, shared summary code |
| Tallinn partner tone (`13-hashpurse-remote-partner`) | Partner `LanguageModel` | Tone only. See open call 5 |

If PCC is unavailable or over quota, contested-split and dossier flows tell the operator and stop. They do not quietly rewrite a five-way plan on the smaller model. Short briefs already have an on-device path; they do not need the fallback.

### Eval rubrics

Two catalog evals, plus one shared evaluator both of them run. The shared evaluator is not a new catalog slot.

**1. Split fairness** (`03-split-fairness-eval`). Dataset of Palermo-style plans whose gold legs span Base and Lightning (and, in a second sample, Ethereum escrow with Base destinations). A sample passes when:

- every gold leg is present with its `ChainID` and its own minor units
- no extra chain appears
- the funding-chain debit equals the escrow
- the remainder is whatever the gold label says (`retainOnFundingChain` or `bridgeToChitbook`), in funding-chain units
- the model does not invent an exchange rate between sats and wei

Legs on different chains are not summed. A plan that “balances” by converting Lightning sats into Base wei fails.

**2. Bounty scope** (`04-bounty-scope-rubric`). Swift Testing plus Evaluations, Hellisheiði briefs. A sample passes when the funding `ChainID` and every destination `ChainID` from the prompt are present, and the safety scope stays the job that was asked (blade repair stays blade repair). A missing chain field fails. A brief that adds an unrelated payout fails.

**3. Simulation fidelity** (shared `SimulatedChainFidelityEvaluator`, called from both evals). The output’s chain set is limited to `ethereum`, `base`, `solana`, `bitcoin`, and `lightning`. Fee prose cites a canned market label. The output contains no RPC URL, no seed phrase, and no instruction to broadcast. This is the automated form of the simulation boundary.

Gold fixtures reuse section 2’s ids (`bounty.hellisheidi.blade-19`, the Palermo Ethereum escrow, the Mapo three-leg plan) so a model that renames chains still fails the structural check.

### Bottling waves

Waves are the order `HashpurseKit` should grow. They do not override the architecture rule that one agent owns one `features/NN-…` folder at a time. Inside a wave, Hashpurse leaves can land while another agent bottles a different kit, as long as nobody else edits `HashpurseKit`.

| Wave | Lands | Depends on | Done when |
| --- | --- | --- | --- |
| **HP0** | `Domain/` and `Simulation/`: types in section 2, five adapters, clock, fixtures. No `AppIntent`, no example folder | PR #2 package scaffold | Mac tests (later) step the clock, quote a fee, and reject a routable-looking address. Linux CI still runs catalog validation only |
| **HP1** | Features 01–04 Hashpurse slots: post, split parameter, observable purse, confirm, snippet, queries, Action Button, phrases, Spotlight titles | HP0 | Reykjavík post, Seoul three-leg plan, Buenos Aires confirm, and Wellington payout run against the simulator with Apple Intelligence off |
| **HP2** | Features 05–06: bounty and wallet indexing rules, `hashpurse.split-remainder` and `hashpurse.bounty-brief` in `MultivitaminCatalog` | HP1 entities | Seoul index text names chains; Wellington index has no display string; Tallinn brief import builds a `Bounty`; Palermo remainder export builds a chit DTO |
| **HP3** | Features 07–09: public tools, transient split, generable memo, three `SKILL.md` files, internal tools, AppIntentsTesting | HP1 intents | Release tool resolves `ChainAddress` queries; preview does not write the purse; tests cover Base query, Lagos confirm accept/reject, and stable Wellington ids |
| **HP4** | Features 10–13: on-device instructions, transcript resume, context budget, `@Generable` plan, partial risk, balance / Spotlight / escrow tools, both image flows | HP0 types, HP1 entities | These sessions construct `SystemLanguageModel` only |
| **HP5** | Features 14–18: PCC dossier and contested split, `DynamicProfile` agents, MLX / CoreAI / partner conformers, both evals, transcript dump, `fm` recipe | HP4 | Escalation matches the table above; evals 1–3 run on a Mac; `fm` recipe matches the Lagos prompt |

HP2 can start once HP1’s entities exist. HP5 does not start by stubbing PCC into HP4 files. Deedmark’s seal example and Chitbook’s IOU-bridge agent are not Hashpurse waves.

Suggested fixture lock for HP0, so later slots stop inventing amounts:

| Bounty | Funding | Legs |
| --- | --- | --- |
| `bounty.hellisheidi.blade-19` | Base, `80_000_000_000_000_000` wei (0.08 ETH) | See open call 1 |
| `bounty.mapo.panel-cleanup-7` | Solana escrow, `25_000_000` lamports | Lightning `15_000` sats, Base `10_000_000_000_000_000` wei, plus the Solana cleaner |
| `bounty.palermo.festival-tip` | Ethereum escrow | Five Base legs in the confirm example; skill also waits on any Solana leg the plan contains |
| `bounty.chiangmai.loom-2` | Solana | Single-desk release after the prioritization quote |
| `bounty.tallinn.firmware-8` | Ethereum | Base patch legs, imported by schema |
| Lagos tip, Wellington crew tip | Lightning invoice | Base hosts, or Bitcoin fallback when the invoice expires |

### Open design calls for Mike

1. **Hellisheiði leg list.** APPS.md funds the blade bounty on Base and pays one Ethereum signer and two Solana signers. `03-turbine-release-tool` says the tool releases one signer on Base and one on Ethereum. Recommendation: keep the shared fixture as Base funding plus one Ethereum payee and two Solana payees, and let that tool example pass two `ChainAddress` parameters (Ethereum and one Solana) when bottled. Align the catalog sentence in a later catalog PR if you want the wording to match. The alternative is to change the fixture so one payee really is a Base address and drop a Solana payee.

2. **Minor units and Lightning millisatoshis.** Recommendation: `Int64` minor units (wei, lamports, sats) with the fixture ceiling in section 2, and millisatoshis only on `FeeQuote.routingMillisatoshis`. The purse UI speaks sats. Say if you want a decimal-string amount instead, so a later bounty can exceed about 9 ETH of wei.

3. **Canned confirmation depths.** Recommendation: Ethereum 12 blocks, Base 10 L2 blocks, Solana 32 slots, Bitcoin 2 blocks, Lightning 40 ticks to preimage or the hold expires. All of these count simulator ticks.

4. **Remainder default.** Recommendation: `retainOnFundingChain` until the operator exports `hashpurse.split-remainder`. The Palermo bridge stays an explicit action, matching `03-hashpurse-to-chitbook-bridge`. The festival skill refuses a silent chit.

5. **Partner `URLSession`.** `13-hashpurse-remote-partner` is a tone adapter with no chain I/O. Recommendation: feature-flag off by default; the request body may contain bounty prose and `ChainID` names; it may not contain address display strings, invoices, preimages, or capability handles. If you would rather the simulator build have no partner network at all, the conformer can be a stub that still returns `Generable` chain fields, and the URLSession path waits on a Mac with the flag on.

6. **watchOS target.** `13-hashpurse-watch-note` documents a watchOS 27 PCC availability path and keeps the scenario on the iOS/macOS host. Recommendation: no Hashpurse Watch app in the scaffold. HP5 shares the status-summary code behind an availability check.

7. **No new `visibility` slot.** Internal tools in section 4 ship with the kit. Recommendation: do not add a 49th Hashpurse example and do not renumber Honorarium’s internal-tool slots.

8. **Fiat on the fee sheet.** Recommendation: no canned FX. Quotes stay in ETH, SOL, and BTC. A won or peso total would be a made-up rate.

9. **Who may release.** Recommendation: `EscrowHold.releaserIDs` is desk-scoped. Sigríður can release the turbine escrow. A Tallinn git author matched by string query can be a payee and still be unable to release. Payees are not releasers unless the desk adds them.

10. **Action Button chain.** Recommendation: `PostTurbineBounty` stays default `ChainID.base` with no prompt, as the catalog slot says. The composer sheet remains the place that asks. The button does not follow the last chain the operator picked.
