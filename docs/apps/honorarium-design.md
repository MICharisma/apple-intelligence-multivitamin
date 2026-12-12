# Honorarium — Product & Feature Design

**Status:** design review for Mike (no implementation code in this PR)  
**Host id:** `honorarium`  
**Kit:** `Packages/HonorariumKit`  
**Catalog load:** 54 of 234 Multivitamin examples (exactly 3 slots in every feature 01–18)  
**Peers:** Hashpurse · Chitbook · Deedmark · Painted Bench — see [APPS.md](../../APPS.md)

This document turns Honorarium’s short APPS.md sketch and its 54 catalog scenarios into one coherent StoreKit tip / tier / unlock desk. Every example stays a distinct Swift / Apple Intelligence idiom, but they all share one domain model, one product navigation, and one entitlement story.

---

## 0. Design thesis

Honorarium is **not** “54 StoreKit snippets.” It is a **venue desk** used by ateliers, schools, workshops, and small listening rooms to compensate people through Apple’s commerce stack:

| Mechanic | StoreKit shape | Desk metaphor |
| --- | --- | --- |
| Tip | Consumable IAP | Drop coins in a named jar |
| Paid tier | Auto-renewable subscription | Monthly / yearly membership seat |
| Unlock pack | Non-consumable (default) or non-renewing subscription (seasonal) | Buy the mold / fingering / setlist pack once |
| Entitlement | `Transaction` / `Product.SubscriptionInfo` derived state | What this patron may open, tip into, or transfer |

Apple Intelligence sits **on top of** that desk: Siri tips a jar, Shortcuts restore a seat, on-device models draft tip copy, PCC writes long unlock essays, Skills orchestrate tip → unlock → verify, Evaluations keep copy honest about prices.

**Non-goals for v1**

- No custom server-side receipt validator (StoreKit 2 + StoreKit Testing + `.storekit` local config is enough for Multivitamin).
- No live App Store Connect products required to bottle examples (local StoreKit Configuration file is the source of truth).
- No kit-to-kit imports — cross-app bridges use App Schemas / transfer DTOs in `MultivitaminCatalog` only ([ARCHITECTURE.md](../../ARCHITECTURE.md)).

---

## 1. Product & UX architecture

### 1.1 Primary navigation (iOS + macOS)

One tab / sidebar composition. Brand: **Honorarium** as the desk name; venues are “ateliers” under it.

| Screen | Role | Primary StoreKit state |
| --- | --- | --- |
| **Desk** | Home for the active venue (Belém, Koto Workshop, …) — jars, packs, tiers at a glance | Product catalog + current entitlements |
| **Tip Jars** | Consumable tips with amount pickers and thank-you dialogs | Consumable products + tip history |
| **Unlock Shop** | Non-consumable / seasonal packs with confirm-before-charge | Non-consumables + owned packs |
| **Membership** | Auto-renewable tiers + Family Sharing seats | Subscriptions + `SharedFamilySeat` |
| **Patron Wallet** | Entitlement receipts, restore, refunds, Spotlight-indexed seats | `EntitlementReceipt` list |
| **Desk Assistant** | On-device / PCC sessions for tip copy, unlock blurbs, photo-driven recommendations | Model availability + entitlement-gated tools |

Settings (secondary): StoreKit Configuration picker (DEBUG), locale / currency display, iCloud+ PCC quota note, `#if DEBUG` profiling overlay (feature 18).

### 1.2 Recurring venues (world atlas)

These settings appear across the 54 examples. Accra Highlife Archive is reserved for subscription catalog transfers in later bottling if Mike wants an 8th desk; v1 catalog density is already covered by the seven below.

| Venue | City | Compensation signature | Heavy features |
| --- | --- | --- | --- |
| Pastelaria Belém | Lisbon | Christmas tip jar + seasonal order pack | 01, 03–08, 10–11, 14–18 |
| Koto Workshop | Kyoto | Lesson tiers + advanced fingering unlock | 01, 04, 07–11, 14–15, 17–18 |
| District Six Listening Room | Cape Town | Member entitlements + setlist unlocks | 03, 05–06, 09, 12–13, 16 |
| Tallinn Fiddle Atelier | Tallinn | Consumable “extra hour” packs | 02, 07, 13, 16 |
| Oaxaca Clay Guild shopfront | Oaxaca | Non-consumable mold unlocks | 02, 04, 06, 12–13 |
| Lyon Marionette Coop | Lyon | Family shared entitlements | 02, 05, 08, 11, 14–15, 17 |
| Bergen Boatwright Shed | Bergen | Tip-for-favor unlocks (minutes) | 01, 03, 10, 12, 18 |

### 1.3 User journeys (product flows)

#### A. Creator / venue desk — tip jar

1. Desk opens on Belém → **Tip Jars** shows `lisbon.belem.tip.jar`.
2. Patron (or Siri / Shortcut) chooses €3 → confirmation (F02) → StoreKit consumable purchase.
3. Dialog thanks Inês Carvalho; Desk Assistant may draft microcopy (F10 / F11).
4. Tip does **not** by itself unlock packs unless a Skill explicitly chains tip → unlock (F08 Belém Christmas).

#### B. Patron — unlock pack

1. Unlock Shop shows `kyoto.koto.fingering.advanced`.
2. Confirm purchase (F02 Oaxaca pattern) → non-consumable → `EntitlementReceipt` minted.
3. Spotlight reindexes the pack / seat (F05); gated tools unlock (F07 / F09 gate test).

#### C. Recurring tier + family seat

1. Membership offers `lyon.marionette.family.monthly`.
2. Family Sharing seat restore shows interpolated dialog (F02); Skill / agent guard against double charge (F08 / F15).
3. Internal restore tool (F07) is Skills-only, never an App Shortcut verb.

#### D. Entitlement gating

Any tip / unlock / critique handoff that requires ownership checks `EntitlementStore.current` before:

- running a `.tool` intent with public visibility
- indexing a member seat into Spotlight
- exporting an entitlement schema to Deedmark
- recommending a gated pack from a photo session

Fail closed (F09 entitlement gate test).

#### E. Refunds & restores

| Action | Surface | Visibility |
| --- | --- | --- |
| Restore purchases | Patron Wallet button + internal tool | UI public; tool `.internal` |
| Begin refund request | Patron Wallet → system refund sheet (`Transaction.beginRefundRequest`) | In-app only; never a Siri verb |
| Transaction updates | `Transaction.updates` listener in kit | Silent |

#### F. Siri / Shortcuts handoffs

| Phrase / entry | Intent | Notes |
| --- | --- | --- |
| “Tip Honorarium Belém jar” | `TipBelémJar` | F04 phrases PT/EN |
| Spotlight “Advanced fingering pack” | Unlock intent shortTitle | F04 / F05 |
| Action Button | Fixed Oaxaca tip | F04 |
| Siri AI multi-step Christmas order | Skill `belem-christmas-fulfillment` | F08 → tools tip + unlock + entitlement probe |
| Onscreen pack detail | Follow-up tip | F05 Lyon onscreen |

#### G. Intelligence moments

| Moment | Model | Why |
| --- | --- | --- |
| Tip-jar microcopy, thank-you lines, availability UI | `SystemLanguageModel` | Short, on-device, no deep reasoning |
| Structured tip receipts / tier suggestions | On-device `@Generable` | Guided fields, streaming blurbs |
| Shelf / setlist / ledger photos | On-device image understanding | Local photo; no PCC needed for v1 |
| Long unlock essays, contested copy | `PrivateCloudComputeLanguageModel` | Depth + larger context |
| Tip → purchase → verify loops | Agent + tools + optional DynamicProfile | Orchestration, not prose length alone |

---

## 2. Domain model & StoreKit 2 design

### 2.1 Package layout (planned — PR #2 scaffold owns empty kits)

```
Packages/HonorariumKit/Sources/HonorariumKit/
  Domain/           # pure models + entitlement projection
  StoreKit/         # ProductCatalog, PurchaseService, EntitlementStore, .storekit loader
  Intents/          # AppIntent types (shared; examples import/re-export)
  Entities/         # AppEntity + queries projecting Domain types
  Skills/           # Skills.skillsbundle content copied into Apps/Honorarium
  FoundationModels/ # sessions, tools, ModelRegistry
  Examples/F01…F18/ # Multivitamin leaves (one folder per catalog id)
```

Kits do not import peer kits. Transfer DTOs live in `MultivitaminCatalog`.

### 2.2 Core Swift 6 types (`HonorariumKit.Domain`)

Design-level shapes (names locked to catalog / APPS.md; fields may grow when bottling):

```swift
// Product identity — never com.example…
public struct ProductID: Hashable, Sendable, Codable, RawRepresentable {
    public var rawValue: String  // e.g. "lisbon.belem.christmas-pack.2026"
}

public enum CommerceKind: String, Sendable, Codable {
    case tipConsumable
    case unlockNonConsumable
    case unlockNonRenewing  // seasonal packs that expire with the season
    case tierAutoRenewable
}

public struct TipJar: Identifiable, Sendable, Codable {
    public var id: ProductID
    public var venueID: VenueID
    public var displayName: String
    public var suggestedAmounts: [Decimal]  // locale-aware display elsewhere
    public var currencyCode: String
}

public struct UnlockPack: Identifiable, Sendable, Codable {
    public var id: ProductID
    public var venueID: VenueID
    public var title: String
    public var synopsis: String
    public var kind: CommerceKind  // .unlockNonConsumable | .unlockNonRenewing
    public var seasonTag: String?  // "christmas-2026", "fingering-advanced"
}

public struct PaidTier: Identifiable, Sendable, Codable {
    public var id: ProductID
    public var venueID: VenueID
    public var title: String
    public var period: TierPeriod  // .monthly / .yearly
    public var familyShareable: Bool
}

public struct PatronMember: Identifiable, Sendable, Codable {
    public var id: PatronID
    public var stageName: String
    public var legalName: String?
    public var venueIDs: [VenueID]
}

public struct SharedFamilySeat: Identifiable, Sendable, Codable {
    public var id: SeatID
    public var tierID: ProductID
    public var organizerPatronID: PatronID
    public var memberPatronIDs: [PatronID]
}

public struct SeasonalOffering: Identifiable, Sendable, Codable {
    public var id: OfferingID
    public var pack: UnlockPack
    public var tipJar: TipJar?
    public var availableFrom: Date
    public var availableUntil: Date
}

public struct EntitlementReceipt: Identifiable, Sendable, Codable {
    public var id: ReceiptID
    public var productID: ProductID
    public var kind: CommerceKind
    public var patronID: PatronID?
    public var obtainedAt: Date
    public var expiresAt: Date?          // nil for permanent non-consumables
    public var sourceTransactionID: String  // StoreKit Transaction.id string
    public var isRevoked: Bool
}

public struct Venue: Identifiable, Sendable, Codable {
    public var id: VenueID
    public var name: String
    public var city: String
    public var localeIdentifiers: [String]  // "pt_PT", "ja_JP", …
}
```

**Entitlement projection rule.** `EntitlementStore` is the single source of truth derived from `Transaction.currentEntitlements` (+ local tip history for consumables). UI, App Entities, IndexedEntity, tools, and Skills all read this store — they never invent a parallel “owned packs” boolean.

### 2.3 Local StoreKit Configuration (`.storekit`)

File (planned): `Apps/Honorarium/Honorarium.storekit` (and a mirrored copy under `HonorariumKit/StoreKit/` for package tests).

| Product ID | Type | Price (fixture) | Used by |
| --- | --- | --- | --- |
| `lisbon.belem.tip.jar` | Consumable | €0.99 / €2.99 / €4.99 tiers as separate consumables **or** one consumable + amount metadata in intent | F01 tip jar, F04 phrases, F07 tip tool, F08 skill |
| `lisbon.belem.christmas-pack.2026` | Non-Consumable | €9.99 | F03 offering, F05 indexed pack, F06 schema, F08 skill |
| `kyoto.koto.fingering.advanced` | Non-Consumable | ¥1,500 | F01 unlock, F04 Spotlight, F07 internal, F11 blurb |
| `kyoto.koto.lesson.monthly` | Auto-Renewable | ¥2,900 / month | F08 lesson-tier skill |
| `oaxaca.clay.mold.greda-set` | Non-Consumable | MXN 199 | F02 confirm, F04 Action Button tip companion, F13 shelf photo |
| `tallinn.fiddle.extra-hour` | Consumable | €5.00 | F02 tip confirm, F07 restore sibling venue |
| `bergen.boatwright.lofting-hour` | Consumable | NOK 89 | F01 Measurement minutes → purchase mapping |
| `lyon.marionette.family.monthly` | Auto-Renewable (Family Sharing on) | €7.99 / month | F02 restore dialog, F08 / F15 family seat |
| `capetown.districtsix.member.yearly` | Auto-Renewable | ZAR 499 / year | F03 patron query, F05 entitlement index, F12 lookup tool |
| `capetown.districtsix.setlist.backstage` | Non-Consumable | ZAR 79 | F13 setlist photo pitch |

**Refunds.** Exercised via StoreKit Testing / Configuration “Enable Ask to Buy” / refund APIs in Patron Wallet — not as Multivitamin spoken verbs.

### 2.4 AppEntity / IndexedEntity / Generable projection (no duplication)

| Domain type | App Intents surface | Notes |
| --- | --- | --- |
| `UnlockPack` | `UnlockPackEntity: AppEntity, IndexedEntity` | `attributeSet` for seasonal search (F05) |
| `SeasonalOffering` | `SeasonalOfferingEntity` | Default `EntityQuery` (F03 Belém) |
| `PatronMember` | `PatronMemberEntity` | `EntityStringQuery` on stage name (F03) |
| `EntitlementReceipt` | `EntitlementReceiptEntity` | `EntityPropertyQuery` on `productID` (F03); schema export (F06) |
| `TipJar` | `TipJarEntity` | Parameters for tip intents |
| `PaidTier` | `PaidTierEntity` | Tier suggestion + Skills |
| Draft tip receipt / tier suggestion | `@Generable` structs **and/or** `@AppEntity(.generable)` / `TransientAppEntity` | Generable types are **not** persisted entitlements; commit tools write StoreKit then project receipts |

**Rule:** `@Generable TipReceipt` (F11) is a language-model output shape. `EntitlementReceipt` is commerce state. Bridging is explicit (`TipReceipt → propose tip → purchase → EntitlementReceipt` for unlocks; consumable tips store a `TipEvent` log instead of an entitlement).

### 2.5 App Schemas / transfer DTOs (`MultivitaminCatalog`)

| Schema DTO | Direction | Catalog anchor |
| --- | --- | --- |
| `EntitlementProofDTO` | Honorarium → Deedmark | `01-honorarium-to-deedmark-entitlement` |
| `UnlockPackDTO` | Honorarium ↔ Shortcuts / peers | `02-belem-pack-schema` |
| `PatronMemberDTO` | QR / URL → Honorarium | `11-patron-member-schema` |
| `RubricGateDTO` | Painted Bench → Honorarium (peer-hosted) | `10-rubric-pack-transfer` (Painted Bench host) |

Honorarium owns the first three examples; Painted Bench owns the rubric bridge but Honorarium must accept `RubricGateDTO` to unlock a concept pack when bottling F06 peer wiring.

---

## 3. Feature-by-feature blueprint (Features 01–18)

For each feature: Honorarium’s three example IDs, how they attach to real desk flows, the Swift idiom flexed, and cross-app notes.

### Feature 01 — App Intent actions, parameters, return values

| ID | Setting | Flow hook | Idiom |
| --- | --- | --- | --- |
| `01-lisbon-belem-tip-jar` | Pastelaria Belém | Journey A tip | `struct TipBelémJar: AppIntent` + `Decimal` `@Parameter` + `.result(dialog:)` |
| `02-kyoto-koto-unlock-pack` | Koto Workshop | Journey B unlock; map StoreKit errors | `async throws perform()` → `Product.PurchaseError` → `IntentError` |
| `11-bergen-boatwright-tip-hour` | Bergen Shed | Tip minutes of lofting help | `@Parameter` `constrained(to: .greaterThan(0))` on Measurement-backed Double |

**Cross-app:** none required. Establishes tip / unlock as the two verb families every later feature reuses.

### Feature 02 — Dialogs, confirmations, snippets

| ID | Setting | Flow hook | Idiom |
| --- | --- | --- | --- |
| `01-oaxaca-mold-unlock-confirm` | Oaxaca Clay Guild | Confirm before non-consumable charge | `requestConfirmation(resultActionName:dialog:)` |
| `02-lyon-family-seat-dialog` | Lyon Marionette Coop | Restore Family Sharing seat | `IntentDialog` with `\(member.name)` interpolation |
| `11-tallinn-fiddle-tip-confirm` | Tallinn Fiddle Atelier | Confirm consumable tip; ET/EN label | `LocalizedStringResource` confirmation action name |

**Cross-app:** confirmation pattern reused by Deedmark seals and Hashpurse releases (those hosts bottle their own copies).

### Feature 03 — AppEntity & EntityQuery variants

| ID | Setting | Flow hook | Idiom |
| --- | --- | --- | --- |
| `01-lisbon-offering-entity` | Belém | Desk / Unlock Shop query Christmas packs | `AppEntity` + `EntityQuery` `defaultQuery` |
| `02-cape-town-patron-string-query` | District Six | Resolve patron by stage name at the door | `EntityStringQuery.entities(matching:)` |
| `11-bergen-entitlement-property` | Bergen | Filter receipts by product id | `EntityPropertyQuery` equality on `productID` |

**Cross-app:** `PatronMemberEntity` schema later opens from QR (F06).

### Feature 04 — App Shortcuts, Spotlight, Action Button

| ID | Setting | Flow hook | Idiom |
| --- | --- | --- | --- |
| `01-lisbon-tip-phrases` | Belém | Siri / Shortcuts tip phrases PT+EN | `AppShortcutsProvider` phrases with `\(.applicationName)` |
| `02-kyoto-unlock-spotlight` | Koto | Spotlight entry for unlock | `shortTitle` + `systemImageName` |
| `11-oaxaca-tip-action-button` | Oaxaca | Hardware Action Button fixed tip | `parameterSummary` + fixed amount |

### Feature 05 — Spotlight semantic indexing & onscreen awareness

| ID | Setting | Flow hook | Idiom |
| --- | --- | --- | --- |
| `01-lisbon-pack-indexed-entity` | Belém | Index seasonal packs | `IndexedEntity` `attributeSet` |
| `02-cape-town-entitlement-index` | District Six | Reindex after purchase / revoke | `index()` / `deleteFromIndex()` lifecycle |
| `11-lyon-offering-onscreen` | Lyon | Onscreen pack → Siri follow-up tip | Assistant / onscreen entity publish |

**Cross-app:** Deedmark indexes certificates similarly; keep attribute keys namespaced (`honorarium.*`).

### Feature 06 — App Schemas & content transfer

| ID | Setting | Flow hook | Idiom |
| --- | --- | --- | --- |
| `01-honorarium-to-deedmark-entitlement` | Oaxaca | Entitlement proves kiln-favor seal eligibility | App Schema export of `EntitlementReceipt` |
| `02-belem-pack-schema` | Belém | Shortcuts typed offering payload | Typed schema for `UnlockPack` |
| `11-patron-member-schema` | District Six | Door QR → create / open patron | URL payload → entity |

**Peer (not hosted here):** Painted Bench `10-rubric-pack-transfer` feeds a rubric into Honorarium to gate a concept-unlock pack — Honorarium implements the **import** side in `MultivitaminCatalog` + Desk Assistant.

### Feature 07 — Siri AI tool intents

| ID | Setting | Flow hook | Idiom |
| --- | --- | --- | --- |
| `01-belem-tip-tool` | Belém | Public tip tool for Siri AI | `@AppIntent(.tool)` + rich `IntentDescription` |
| `02-kyoto-entitlement-internal` | Koto | Probe entitlements while drafting | `visibility: .internal` |
| `11-restore-purchases-internal` | Tallinn | Skills-only restore | Internal tool omitted from App Shortcuts |

See §4 for visibility matrix.

### Feature 08 — App Skills

| ID | Setting | Flow hook | Idiom |
| --- | --- | --- | --- |
| `01-belem-christmas-fulfillment` | Belém | tip → unlock Christmas pack → verify | `SKILL.md` frontmatter + steps |
| `02-kyoto-lesson-tier-skill` | Koto | Prefer upgrade-tier tool over tip | Tool preference guidance |
| `11-family-seat-onboarding` | Lyon | Onboard shared seats without double charge | Guardrail prose |

Concrete `SKILL.md` drafts: §4.2.

### Feature 09 — AppIntentsTesting

| ID | Setting | Flow hook | Idiom |
| --- | --- | --- | --- |
| `01-tip-intent-by-name` | Belém | Out-of-process tip perform | `intent(named:in:)` style |
| `02-unlock-parameter-injection` | Koto | Type-erased pack parameter | `setParameter` without importing kit |
| `11-entitlement-gate-test` | District Six | Gated tool fails closed | Expect throw / failure |

Scaffolding for agents — not shipping product UI ([ARCHITECTURE.md](../../ARCHITECTURE.md)).

### Feature 10 — SystemLanguageModel

| ID | Setting | Flow hook | Idiom |
| --- | --- | --- | --- |
| `01-belem-tip-copy-session` | Belém | Draft tip-jar microcopy | `LanguageModelSession(model: .default)` + `Instructions` |
| `02-kyoto-availability-guard` | Koto | Hide AI unlock blurbs if unavailable | `SystemLanguageModel.default.availability` |
| `11-bergen-tip-thanks` | Bergen | Thank-you lines via prompt style only | Single-turn `respond` with constraints |

### Feature 11 — `@Generable` / `@Guide`

| ID | Setting | Flow hook | Idiom |
| --- | --- | --- | --- |
| `01-receipt-generable` | Belém | Structured tip receipt draft | `@Generable` + `@Guide` amount ranges |
| `02-unlock-blurb-stream` | Koto | Stream marketing blurbs to SwiftUI | `streamResponse(generating:)` partials |
| `11-patron-tier-suggest` | Lyon | Family vs individual seat suggestion | `@Guide` case disambiguation |

### Feature 12 — Tool calling & system tools

| ID | Setting | Flow hook | Idiom |
| --- | --- | --- | --- |
| `01-entitlement-lookup-tool` | District Six | Mid-session StoreKit entitlement lookup | `struct EntitlementLookup: Tool` |
| `02-product-catalog-tool` | Oaxaca | List recommendable packs | Tool arguments `@Generable` |
| `11-tip-jar-tool-parallel` | Bergen | Parallel tip + entitlement tools | Multiple tools in one session |

### Feature 13 — Image understanding

| ID | Setting | Flow hook | Idiom |
| --- | --- | --- | --- |
| `01-guild-shelf-photo-unlock` | Oaxaca | Shelf photo → mold pack recommendation | Session prompt + image attachment |
| `02-fiddle-atelier-receipt` | Tallinn | Handwritten ledger photo → tip amounts | Image + text dual prompt |
| `11-listening-room-setlist` | District Six | Setlist photo → member unlock pitch | Model OCR-ish understanding |

Recommendations must still pass through confirmation + StoreKit (never silent charge).

### Feature 14 — Private Cloud Compute

| ID | Setting | Flow hook | Idiom |
| --- | --- | --- | --- |
| `01-deep-unlock-copy` | Koto | Long-form unlock essay | `PrivateCloudComputeLanguageModel` + `reasoningLevel: .deep` |
| `02-quota-fallback-tip` | Belém | PCC quota exhausted → on-device tip copy | Catch quota → `SystemLanguageModel` |
| `11-icloud-plus-note` | Lyon | Honest UI about higher PCC limits | User-facing quota messaging (no private API) |

### Feature 15 — Agentic flows / DynamicProfile

| ID | Setting | Flow hook | Idiom |
| --- | --- | --- | --- |
| `01-dynamic-profile-unlock` | Koto | Route on-device → PCC for essays | `DynamicProfile` swap mid-session |
| `02-tip-then-entitle-agent` | Belém | Draft → tip tool → verify entitlement | Tool loop + stop condition |
| `11-family-seat-agent` | Lyon | Prevent double charges | Guardrail tool + instructions |

### Feature 16 — Model abstraction & partners

| ID | Setting | Flow hook | Idiom |
| --- | --- | --- | --- |
| `01-language-model-protocol-tip` | Belém | Tip-copy against protocol, not concrete type | `SessionFactory<M: LanguageModel>` |
| `02-storekit-partner-reroute` | Tallinn | Partner model for creative copy only | Hard boundary: purchases stay Apple |
| `11-honorarium-registry` | District Six | Feature-flag backend picker | `actor ModelRegistry: Sendable` |

**Hard rule:** partner / Core ML / MLX adapters may draft copy; they must not initiate StoreKit purchases.

### Feature 17 — Evaluations framework

| ID | Setting | Flow hook | Idiom |
| --- | --- | --- | --- |
| `01-tip-copy-dataset` | Belém | Warmth vs clarity rubric | Evaluation dataset + samples |
| `02-unlock-blurb-metric` | Koto | Forbid price hallucinations | Custom evaluator / rubric |
| `11-entitlement-copy-regression` | Lyon | Mac CI regression set | CI-friendly evaluation target |

Details: §5.2.

### Feature 18 — Debugging, profiling, `fm` CLI

| ID | Setting | Flow hook | Idiom |
| --- | --- | --- | --- |
| `01-tip-token-count` | Belém | Count instruction/prompt tokens pre-call | Token counting API |
| `02-unlock-latency-span` | Koto | Latency around unlock-blurb generation | `os.signpost` / `ContinuousClock` |
| `11-honorarium-debug-menu` | Bergen | DEBUG overlay of last tip-session stats | `#if DEBUG` profiling UI |

---

## 4. Siri AI tool intents & App Skills

### 4.1 Tool inventory & visibility

| Tool / intent | Trait | Visibility | May charge? | Notes |
| --- | --- | --- | --- | --- |
| `TipBelémJar` / Belém tip tool | `@AppIntent(.tool)` + Shortcuts | public | Yes (consumable) | Always confirm amount |
| Unlock pack purchase intent | AppIntent (+ optional tool) | public | Yes | `requestConfirmation` required |
| `ProbeEntitlement` (Kyoto) | `@AppIntent(.tool)` | **`.internal`** | No | Skills / agents only |
| `RestorePurchases` | `@AppIntent(.tool)` | **`.internal`** | No | Never App Shortcut |
| Begin refund | In-app only | n/a | No | Not a Siri tool |
| Entitlement export schema | AppIntent | public (returns proof DTO) | No | Cross-app |

**Sensitive data boundary.** Anything that returns raw `Transaction.id`, restoration state, or family-organizer identity stays `.internal` or in-app. Public tools may say “you already own Advanced Fingering” without dumping receipt payloads into the conversation transcript.

### 4.2 Concrete Skills (`Skills.skillsbundle`)

Bundle root (planned):

```
Apps/Honorarium/Skills.skillsbundle/
  belem-christmas-fulfillment/SKILL.md
  kyoto-lesson-tier/SKILL.md
  family-seat-onboarding/SKILL.md
```

Mirrored under `HonorariumKit/Skills/` for review in this design; bottling copies into the app target per Apple’s Skills packaging rules.

#### Skill A — `belem-christmas-fulfillment` (F08 E01)

```markdown
---
name: belem-christmas-fulfillment
description: Help a Pastelaria Belém patron tip the Christmas counter and unlock the 2026 order pack.
---

# Belém Christmas fulfillment

When the user wants a Christmas pastry order pack or mentions Pastelaria Belém seasonal unlocks:

1. Confirm the venue is Pastelaria Belém, Lisbon.
2. Prefer the Belém tip tool for a small thank-you tip (€2.99–€4.99) if they offer to tip.
3. Call the unlock intent for `lisbon.belem.christmas-pack.2026` with confirmation.
4. Use the **internal** entitlement probe to verify ownership before celebrating success.
5. Never claim a pack is unlocked unless the entitlement probe succeeds.
6. Do not call restore-purchases unless the user says the pack was bought on another device.
```

#### Skill B — `kyoto-lesson-tier` (F08 E02)

```markdown
---
name: kyoto-lesson-tier
description: Guide Koto Workshop patrons toward the right lesson tier vs a one-off tip.
---

# Kyoto lesson-tier guidance

When the user asks for advanced pieces, fingering packs, or monthly lessons at Koto Workshop:

1. If they need ongoing lessons, prefer the **lesson.monthly** subscription tool over a tip.
2. If they already subscribe and need the advanced fingering pack, unlock `kyoto.koto.fingering.advanced`.
3. Use the internal entitlement probe before recommending a repurchase.
4. Tips are appropriate only for one-off thanks, not as a substitute for the monthly tier.
```

#### Skill C — `family-seat-onboarding` (F08 E11)

```markdown
---
name: family-seat-onboarding
description: Onboard Lyon Marionette Coop family seats without charging twice.
---

# Family seat onboarding

1. Ask who the Family Sharing organizer is.
2. Check entitlements (internal) for `lyon.marionette.family.monthly`.
3. If an organizer already pays, restore / attach seats — never start a second subscription.
4. Only present the purchase tool when no family entitlement exists.
5. After success, confirm each member seat by name in the dialog.
```

### 4.3 Skill ↔ agent overlap

F15 agents implement the same guardrails in code (tool loops). Skills supply **prose preference** for Siri AI; agents supply **deterministic stop conditions**. Both must call the same `.internal` probe tools.

---

## 5. On-device vs PCC & evaluations plan

### 5.1 Routing policy

| Flow | Default model | Escalate to PCC when… | Fallback |
| --- | --- | --- | --- |
| Tip microcopy / thanks | SystemLanguageModel | Never (keep local) | Static strings if unavailable |
| Unlock blurbs (short) | SystemLanguageModel | User asks for long-form essay / deep compare | Quota → on-device (F14 E02) |
| Deep unlock essays | PCC + `.deep` | Always for F14 E01 / F15 DynamicProfile path | On-device abbreviated blurb |
| Photo shelf / setlist / ledger | On-device image | Not in v1 (privacy + latency) | Manual pack picker |
| Tier suggestion `@Generable` | On-device | Conflicting family vs individual rationale needs long context | Heuristic: prefer existing entitlement |
| Partner creative copy | Partner adapter via `LanguageModel` | n/a | Apple on-device |
| StoreKit purchase / restore | n/a (no model) | — | — |

**DynamicProfile (F15 E01):** start on-device for routing (“is this a tip or an essay?”); swap to PCC only when generating long unlock copy. Never swap mid-purchase.

### 5.2 Evaluation datasets & rubrics

#### Dataset `tip-copy-warmth-clarity` (F17 E01)

- **Samples:** ≥ 30 prompts across Belém, Bergen, Tallinn (PT/EN/ET/NO fixture locales in metadata).
- **Inputs:** venue, jar name, amount, patron stage name.
- **Rubric dimensions (0–3 each):** warmth, clarity, locale appropriateness, **no invented discounts**, length ≤ 140 characters for jar labels.
- **Pass:** mean clarity ≥ 2 and zero price/discount hallucinations.

#### Metric `unlock-blurb-no-price-hallucination` (F17 E02)

- **Samples:** blurbs for Kyoto / Oaxaca / Cape Town packs with **known** StoreKit prices supplied in context.
- **Fail conditions:** any numeric price not equal to catalog; any “free unlock” claim; any currency mismatch.
- **Also score:** fidelity to pack synopsis (soft).

#### Regression `entitlement-copy-ci` (F17 E11)

- Frozen set of 15 entitlement-explanation prompts (family seat, already-owned pack, expired non-renewing season).
- Run on Mac CI against on-device simulator limits; record PCC-only samples as `status: manual` until hardware available.
- Wire into `HonorariumKit` evaluation target — not the shipping app.

---

## 6. Implementation sequence & open questions

### 6.1 Recommended bottling order (after Mike approves + PR #2 scaffold)

Honorarium can bottle **vertical slices** (domain → intent → one example) without waiting for all 18 features:

| Wave | What to bottle | Why this order |
| --- | --- | --- |
| **H0** | Domain types + `Honorarium.storekit` + `EntitlementStore` + empty Desk tabs | Shared spine for every example |
| **H1** | F01 tips/unlocks + F02 confirmations + F03 entities | Core verbs and nouns |
| **H2** | F04 Shortcuts / Action Button + F05 indexing + F06 schemas | Discovery & bridges |
| **H3** | F07 tools + F08 Skills + F09 tests | Siri AI orchestration + fail-closed gates |
| **H4** | F10–F13 on-device FM + images + tool calling | Desk Assistant without PCC |
| **H5** | F14–F16 PCC, agents, registry | Escalation & abstraction |
| **H6** | F17–F18 evaluations + debug / `fm` | Quality gates last |

Parallelism: another agent may bottle Hashpurse F01 concurrently; Honorarium waves stay inside `HonorariumKit` + Honorarium-owned scenario folders only.

### 6.2 Open questions for Mike

1. **Seasonal packs:** Prefer **non-consumable** (`lisbon.belem.christmas-pack.2026` permanent) or **non-renewing subscription** that expires after Epiphany? Catalog allows either; UX and entitlement expiry differ.
2. **Tip amounts:** One consumable product + Decimal parameter (Belém F01) vs separate consumable product IDs per price point (cleaner StoreKit Reporting)? Recommendation: **one product + Decimal** for tip jars; discrete IDs only if App Store Connect requires it later.
3. **Family Sharing:** Is Lyon the only Family Sharing subscription in v1, or should Cape Town yearly also be shareable?
4. **Accra Highlife Archive:** Listed in APPS.md settings but unused in the 54 slots — keep as worldbuilding only, or swap one Tallinn/Bergen slot later for subscription-catalog transfer?
5. **Refunds as Multivitamin scenario:** Currently in-app only. Add a 14th “bonus” scenario later, or keep refunds outside the 13-per-feature grid?
6. **PCC for image flows:** Confirm v1 keeps all F13 photo understanding on-device (recommended).
7. **Partner models (F16):** OK to ship a **stub** partner adapter that echoes copy, or wait for a real Core ML / MLX fixture?
8. **Desk IA:** Five tabs (Desk / Tips / Unlock / Membership / Wallet) + Assistant as 6th vs Assistant embedded on Desk — preference?

### 6.3 Sharp tradeoffs (design stance)

| Topic | Stance in this design | Risk if wrong |
| --- | --- | --- |
| Single `EntitlementStore` | All surfaces project it | Duplicate “owned” flags drift from StoreKit |
| `.internal` restore / probe | Skills yes, Shortcuts no | Users can’t say “restore” to Siri — intentional |
| Partner models never purchase | Hard boundary in F16 | Policy / Guideline 3.1.1 issues if violated |
| Consumable tips ≠ entitlements | TipEvent log separate from receipts | Spotlight noise if tips were indexed as seats |
| No kit-to-kit imports | Schemas only | Slightly more DTO boilerplate |

---

## 7. Traceability

| Artifact | Role |
| --- | --- |
| [APPS.md §1](../../APPS.md#1-honorarium) | One-page product sketch |
| [CATALOG.md](../../CATALOG.md) / [multivitamin.json](../../multivitamin.json) | 54 example IDs, settings, idioms |
| [ARCHITECTURE.md](../../ARCHITECTURE.md) | Kit layout, parallel agents, verification |
| `features/*/README.md` | Per-feature Honorarium rows |
| **This doc** | Unified UX, StoreKit, Skills, PCC, evals, bottling order |

When bottling starts, each scenario folder’s `README.md` + `HOST.md` must match `multivitamin.json`; this design is the narrative glue those stubs point at.

---

## 8. Out of scope (explicit)

- No edits to `.xcworkspace`, `Package.swift`, or app targets in the Honorarium design PR (PR #2 owns scaffold).
- No bottled Swift example code, no `lesson.json`, no status flips to `bottled`.
- No merge until Mike iterates on §6.2.
