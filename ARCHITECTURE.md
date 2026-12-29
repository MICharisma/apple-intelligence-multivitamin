# Architecture

PR #2 lands the empty Xcode workspace, five mega-app targets, and `*Kit` /
shared Swift package scaffold. No Multivitamin feature examples are bottled yet
(`Examples/FNN/` trees stay empty until later PRs).

## Goals

1. One Xcode workspace, five coherent mega-apps, one shared catalog.
2. Multivitamin surface stays familiar: `features/NN-name/` with thirteen scenarios each.
3. Implementation code lives in per-app Swift packages so cloud agents can bottle features in parallel with few merge conflicts.
4. Linux cloud VMs never pretend to compile Apple SDKs; verification is documented for macOS + Xcode 27.

## SDK assumptions

| Target | Value |
| --- | --- |
| Swift | 6 language mode with Swift tools 6.4, strict concurrency |
| iOS deployment | 27.0 (Siri AI Developer Preview APIs require 27.3+ where noted) |
| macOS deployment | 27.0 |
| Xcode | 27 |
| Primary frameworks | AppIntents, AppIntentsTesting, FoundationModels, Evaluations, StoreKit 2, SwiftUI, Swift Testing |
| Preview APIs | `@AppIntent(.tool)`, App Skills (`Skills.skillsbundle`), `PrivateCloudComputeLanguageModel`, `DynamicProfile`, `LanguageModel` protocol, `fm` CLI — document availability in each example README when bottling |

Where WWDC26 / iOS 27.3 Preview behavior is still soft, examples stay planned and [DISCOVERIES.md](DISCOVERIES.md) records what a real device or simulator showed.

## Workspace layout

```
AppleIntelligenceMultivitamin.xcworkspace
├── README.md
├── ARCHITECTURE.md
├── APPS.md
├── CATALOG.md
├── DISCOVERIES.md
├── multivitamin.json                 # catalog root for multivitamin-web
├── schema/                           # JSON Schemas for catalog metadata
├── Apps/
│   ├── Honorarium/                   # iOS + macOS app target
│   ├── Hashpurse/
│   ├── Chitbook/
│   ├── Deedmark/
│   └── PaintedBench/
├── Packages/
│   ├── MultivitaminCatalog/          # shared index + lesson metadata types
│   ├── HonorariumKit/
│   ├── HashpurseKit/
│   ├── ChitbookKit/
│   ├── DeedmarkKit/
│   ├── PaintedBenchKit/
│   └── MultivitaminSupport/          # tiny shared UI + verification helpers
├── features/                         # Multivitamin format (scenario folders)
│   └── NN-feature-slug/
│       ├── README.md
│       ├── feature.json
│       └── NN-place-scenario/
│           ├── README.md             # scenario contract (required before code)
│           ├── lesson.json           # filled when bottled
│           └── HOST.md               # pointer to kit path + mega-app id
└── Tests/
    ├── CatalogConsistencyTests/      # JSON ↔ folder ↔ HOST pointers (runs on Linux)
    └── AppIntentsScaffolding/        # XCUITest + AppIntentsTesting bundles (macOS only)
```

The workspace and package manifests now exist on disk:

| Artifact | Path |
| --- | --- |
| Workspace | `AppleIntelligenceMultivitamin.xcworkspace` |
| App projects | `Apps/<Name>/<Name>.xcodeproj` (shared schemes match target names) |
| Kits + shared packages | `Packages/<Name>/Package.swift` |
| Scaffold generator | `scripts/scaffold_workspace.py` (idempotent; does not bottle examples) |

SDK settings on every app target and package: Swift **6.4**, iOS **27.0**, macOS **27.0**, strict concurrency. Bundle IDs use `studio.micharisma.<AppName>` (never `com.example`).

**Next:** bottle features starting at 01 into the declared kit `Examples/FNN/…` paths. Do not invent new workspace/package roots without updating this document.

## Per-app design specs

Deep product designs (UX, domain types, StoreKit / ledger / seal models, Skills, PCC routing, bottling order) live under `docs/apps/` so they can iterate without touching the empty workspace scaffold:

| App | Design doc |
| --- | --- |
| Honorarium | [docs/apps/honorarium-design.md](docs/apps/honorarium-design.md) |
| Hashpurse | *(pending)* |
| Chitbook | *(pending)* |
| Deedmark | *(pending)* |
| Painted Bench | *(pending)* |

[APPS.md](APPS.md) stays the one-page sketch per mega-app; `docs/apps/*-design.md` is what Mike reviews before that app’s examples are bottled.

## Mega-app ↔ package convention

Each mega-app is an app target that depends only on:

- its own `*Kit` package
- `MultivitaminCatalog`
- `MultivitaminSupport`

Kits do **not** import each other. Cross-app bridges go through App Schemas / shared transfer DTOs declared in `MultivitaminCatalog`, not through kit-to-kit coupling.

```
Packages/HonorariumKit/
  Sources/HonorariumKit/
    Domain/                 # models, StoreKit facades
    Intents/                # AppIntent types owned by Honorarium
    Entities/               # AppEntity + queries
    Skills/                 # Skills.skillsbundle content (copied into app)
    FoundationModels/       # sessions, generable types, tools
    Examples/
      F01/                  # feature 01 implementations hosted here
      F02/
      ...
  Tests/                    # agent scaffolding; not shipping product
```

### Where a bottled example’s code lives

For feature `05`, scenario `03`, hosted by Deedmark:

| Surface | Path |
| --- | --- |
| Multivitamin folder | `features/05-spotlight-semantic-indexing/03-kiyomizu-dawn-seal-index/` |
| Pointer | `…/HOST.md` → mega-app `deedmark`, kit path below |
| Implementation | `Packages/DeedmarkKit/Sources/DeedmarkKit/Examples/F05/E03_KiyomizuDawnSealIndex/` |
| App wiring | `Apps/Deedmark/` registers the example’s intents/entities only |

`HOST.md` is the join key. Catalog JSON duplicates the same three fields (`megaApp`, `kitPath`, `featureId`) so agents and multivitamin-web agree.

## Feature folder conventions (parallel agents)

1. **One agent owns one feature folder at a time** (`features/NN-…`), or one mega-app kit (`Packages/FooKit`) — not both overlapping edits without coordination.
2. **Scenario folders are append-only by number.** Never renumber; retire with `status: withdrawn` in `multivitamin.json` if Mike cuts a slot.
3. **Kit example directories use `FNN/Eaton…`** matching the feature and example numbers so git conflicts stay inside one leaf.
4. **Shared catalog edits** (`multivitamin.json`, `CATALOG.md`, `Packages/MultivitaminCatalog`) are small, mechanical registration patches — do them last in a bottling PR.
5. **Tests are scaffolding.** `Tests/` and `*Kit/Tests` exist for agents and CI on Mac; they are not part of the published Multivitamin product narrative.

### Suggested parallelization matrix

| Workstream | Owns | Avoids |
| --- | --- | --- |
| Agent A | `features/01-…` + Honorarium examples only | HashpurseKit |
| Agent B | `features/03-…` + Chitbook entity queries | HonorariumKit |
| Agent C | `features/14-…` + PaintedBench PCC | DeedmarkKit |
| Integration | `MultivitaminCatalog` registration + workspace project file | scenario prose |

When two examples in the same feature sit in different mega-apps, two agents can bottle them concurrently as long as each only touches its kit leaf and its scenario folder.

## How the 18 features sit inside the mega-apps

Every feature has thirteen scenarios. Each scenario names exactly one **host** mega-app. Distribution is intentional, not round-robin:

| Feature band | Natural hosts | Why |
| --- | --- | --- |
| 01–04 App Intents core, dialogs, entities, shortcuts | All five; denser in Honorarium + Chitbook | Actions and queries need product nouns |
| 05–06 Spotlight + App Schemas | Deedmark + Honorarium + Painted Bench | Indexing certificates/works; transfer offerings |
| 07–09 Siri tools, Skills, AppIntentsTesting | Hashpurse + Deedmark + Chitbook | Multi-step pay / seal / settle |
| 10–13 On-device model, Generable, tools, images | Painted Bench + Deedmark | Critique + evidence photos |
| 14–16 PCC, agents, model abstraction | Painted Bench + Hashpurse | Deep reasoning, DynamicProfile, partners |
| 17–18 Evaluations + debugging / `fm` | Painted Bench lead; others sample | Rubrics and profiling need a critical desk |

Exact per-slot hosts are in [CATALOG.md](CATALOG.md) and `multivitamin.json`.

## Hashpurse multi-chain (simulated)

Hashpurse is **local/simulated only** (no live RPC, no real keys) and **multi-chain by design**. Domain types (`Chain`, `ChainAddress`, `FeeQuote`, `ConfirmationPolicy`, `SplitLeg`, …) and catalog examples must exercise several realistic chains (Ethereum, Base, Solana, Bitcoin, Lightning) rather than assuming one chain. See [APPS.md](APPS.md#2-hashpurse).

## Multivitamin catalog format

Root `multivitamin.json` follows the family shape used by Terminal Multivitamin, extended with mega-app metadata:

```json
{
  "name": "apple-intelligence",
  "title": "Apple Intelligence Multivitamin",
  "language": "swift",
  "grammar": "swift",
  "repo": "MICharisma/apple-intelligence-multivitamin",
  "theme": "compensation",
  "megaApps": [ "honorarium", "hashpurse", "chitbook", "deedmark", "painted-bench" ],
  "features": [ "01-app-intent-actions", "…" ],
  "examples": [ { "feature": "01-app-intent-actions", "id": "01-…", "megaApp": "honorarium", "status": "planned", "…": "…" } ]
}
```

Per-feature `feature.json` and per-lesson `lesson.json` arrive when a feature is bottled. Schemas live under `schema/` so `tests/check_metadata` (planned) can validate on Linux without Xcode.

## Verification plan (Linux cannot compile Apple SDKs)

### On every PR (Linux cloud / CI)

1. `python3 scripts/validate_catalog.py` — counts 18×13, unique IDs, valid mega-app hosts, folder/pointer consistency when folders exist.
2. `python3 scripts/validate_scaffold.py` — workspace refs, app/kit manifests, Swift 6.4 / iOS 27 / macOS 27 settings, no bottled `Examples/FNN` trees yet.
3. Markdown link check for `features/*/README.md` once stubs exist.
4. No `xcodebuild`, no `swift build` against iOS/macOS SDKs.

### On a Mac with Xcode 27 (human or Mac CI)

1. Open `AppleIntelligenceMultivitamin.xcworkspace`.
2. Resolve packages; build each of the five apps for iOS Simulator 27 and macOS 27.
3. Run Swift Testing targets in each kit.
4. Run AppIntentsTesting XCUITest bundles on a booted simulator (out-of-process).
5. For Foundation Models / PCC / Siri AI Preview examples: Apple Intelligence–capable hardware or documented simulator limits; record gaps in `DISCOVERIES.md`.
6. Optional: `fm` CLI recipes from feature 18 against the same prompts as the in-app sessions.

### Agent bottling checklist (per scenario)

1. Scenario `README.md` + `HOST.md` match `multivitamin.json`.
2. Implementation only under the declared kit path.
3. Vivid names; no `foo` / `bar` / `com.example`.
4. Distinct Swift/API idiom vs the other twelve in that feature (see the idiom column in the catalog).
5. Flip `status` from `planned` → `bottled` in the same PR that adds runnable code.
6. Update the README feature table count.

## Feature boundary refinements (vs the kickoff list)

The kickoff’s 18 topics are preserved. Ordering is tightened into four bands so agents learn App Intents before Siri AI tools, and on-device models before PCC/agents/evals:

1. **App Intents core** (01–04): actions → dialogs/snippets → entities/queries → shortcuts/Spotlight/Action Button  
2. **Discovery & transfer** (05–06): semantic indexing / onscreen awareness → App Schemas  
3. **Siri AI orchestration** (07–09): tool intents → App Skills → AppIntentsTesting  
4. **Foundation Models stack** (10–18): on-device → Generable → tools → images → PCC → agents → abstraction/partners → evaluations → debugging/`fm`

Minor naming polish only:

- 07 emphasizes `@AppIntent(.tool)`, `visibility: .internal`, `@AppEntity(.generable)`, `TransientAppEntity`
- 15 centers `DynamicProfile` + on-device/PCC handoff + context management
- 16 centers the `LanguageModel` protocol plus partner / Core ML / MLX-style integrations
- 18 includes token/latency APIs and the macOS `fm` CLI

No topics were dropped; none were merged. If Mike wants a different band split (for example Skills before tool intents), adjust titles in `multivitamin.json` before bottling starts.
