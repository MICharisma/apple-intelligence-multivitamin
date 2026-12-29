# Apple Intelligence Multivitamin

Thirteen healthy scenarios for each feature of the Apple Intelligence developer
stack — App Intents, Siri AI tools and Skills, Foundation Models, Private Cloud
Compute, Evaluations, and the `fm` CLI — bottled inside five compensation-themed
mega-apps instead of a drawer of toy demos.

This is the Apple Intelligence sibling of
[SwiftData Multivitamin](https://github.com/MICharisma/swiftdata-multivitamin) and
[Terminal Multivitamin](https://github.com/MICharisma/terminal-multivitamin).

| Supplement Facts | |
| --- | --- |
| Serving size | 1 scenario |
| Servings per feature | 13 |
| Features | 18 |
| Scenarios | 234 |
| Bottled | 0 of 234 |
| Theme | Compensation |
| Mega-apps | 5 (Honorarium, Hashpurse, Chitbook, Deedmark, Painted Bench) |
| Active ingredient | iOS 27 / macOS 27 Apple Intelligence + App Intents (Siri AI Preview on 27.3+) |
| Catalog | One Multivitamin scenario per slot, hosted by a mega-app |

## Why

Apple’s sessions explain each API well, but the snippets are often a greeter-sized
intent or a three-line `LanguageModelSession`. That is enough to learn the
macro and not enough to see the same API carry a real desk’s work.

This bottle uses one theme — **compensation** — across five coherent products:
StoreKit tips and unlocks, simulated multi-chain crypto bounties, a basic IOU
ledger, certificates backed by evidence, and Painted Bench critiques. Every
scenario uses vivid,
domain-meaningful names. You will not find `foo`, `bar`, or `com.example` here.

**PR #2 lands the empty Xcode workspace + kit scaffold.** Feature examples are
still unbottled (`0 of 234`); agents start implementing only after Mike opens
`AppleIntelligenceMultivitamin.xcworkspace` on Xcode 27 and confirms the shell.

## Mega-apps

| App | Compensation | One-liner |
| --- | --- | --- |
| [Honorarium](APPS.md#1-honorarium) | StoreKit / IAP | Tips, paid tiers, unlock packs, entitlements |
| [Hashpurse](APPS.md#2-hashpurse) | Simulated multi-chain crypto | Bounties, splits, wallet-tracked payouts across Ethereum/Base/Solana/Bitcoin/Lightning (local only) |
| [Chitbook](APPS.md#3-chitbook) | Internal ledger | Credits, IOUs, simple settlements |
| [Deedmark](APPS.md#4-deedmark) | Certificates | Seals for favors, evidenced by messages, photos, posts, agent reports |
| [Painted Bench](APPS.md#5-painted-bench) | Recognition / critique | Identify and evaluate remarkable art and concepts |

Full designs: [APPS.md](APPS.md). Honorarium deep design: [docs/apps/honorarium-design.md](docs/apps/honorarium-design.md). Workspace layout and agent conventions: [ARCHITECTURE.md](ARCHITECTURE.md). Full roster: [CATALOG.md](CATALOG.md) / [multivitamin.json](multivitamin.json).

## Features (0 of 13 bottled each)

| # | Feature | Status |
| --- | --- | --- |
| 01 | [App Intent actions, parameters, and return values](features/01-app-intent-actions/) | 0 of 13 built |
| 02 | [Dialogs, confirmations, and SwiftUI result snippets](features/02-dialogs-confirmations-snippets/) | 0 of 13 built |
| 03 | [AppEntity modeling and EntityQuery variants](features/03-app-entities-and-queries/) | 0 of 13 built |
| 04 | [AppShortcutsProvider, phrases, Spotlight, Action Button](features/04-app-shortcuts-spotlight-action-button/) | 0 of 13 built |
| 05 | [Spotlight semantic indexing and onscreen awareness](features/05-spotlight-semantic-indexing/) | 0 of 13 built |
| 06 | [App Schemas and cross-app content transfer](features/06-app-schemas-content-transfer/) | 0 of 13 built |
| 07 | [Siri AI tool intents and generable / transient entities](features/07-siri-ai-tool-intents/) | 0 of 13 built |
| 08 | [App Skills (`SKILL.md` in `Skills.skillsbundle`)](features/08-app-skills/) | 0 of 13 built |
| 09 | [AppIntentsTesting](features/09-app-intents-testing/) | 0 of 13 built |
| 10 | [SystemLanguageModel sessions and availability](features/10-system-language-model/) | 0 of 13 built |
| 11 | [`@Generable` / `@Guide` structured output and streaming](features/11-generable-and-guide/) | 0 of 13 built |
| 12 | [Tool calling and system tools (Vision, Spotlight)](features/12-tool-calling-system-tools/) | 0 of 13 built |
| 13 | [Image understanding with the on-device model](features/13-image-understanding/) | 0 of 13 built |
| 14 | [PrivateCloudComputeLanguageModel](features/14-private-cloud-compute/) | 0 of 13 built |
| 15 | [Agentic flows, DynamicProfile, context management](features/15-agentic-flows/) | 0 of 13 built |
| 16 | [Model abstraction and partner integrations](features/16-model-abstraction-partners/) | 0 of 13 built |
| 17 | [Evaluations framework](features/17-evaluations-framework/) | 0 of 13 built |
| 18 | [Debugging, profiling, and the `fm` CLI](features/18-debugging-profiling-fm-cli/) | 0 of 13 built |

## Scaffolding sequence

1. The [architecture](ARCHITECTURE.md) and [catalog](CATALOG.md) define the 234 slots.
2. The shared workspace hosts five app targets, their kits and two shared packages.
3. [App designs](docs/apps/) trace the slots through the same desks and transactions.
4. Each lesson pairs a kit implementation with its catalog entry.

## Workspace & schemes

| Scheme | Bundle ID | Kit package |
| --- | --- | --- |
| `Honorarium` | `studio.micharisma.Honorarium` | `HonorariumKit` |
| `Hashpurse` | `studio.micharisma.Hashpurse` | `HashpurseKit` |
| `Chitbook` | `studio.micharisma.Chitbook` | `ChitbookKit` |
| `Deedmark` | `studio.micharisma.Deedmark` | `DeedmarkKit` |
| `PaintedBench` | `studio.micharisma.PaintedBench` | `PaintedBenchKit` |

Shared packages: `MultivitaminCatalog`, `MultivitaminSupport`. Regenerate the shell with `python3 scripts/scaffold_workspace.py` if layout conventions change (does not bottle examples).

## Local verification (macOS + Xcode 27)

Linux cloud VMs cannot compile Apple SDKs. On a Mac:

```sh
# Catalog + scaffold shape (also safe on Linux)
python3 scripts/validate_catalog.py
python3 scripts/validate_scaffold.py

open AppleIntelligenceMultivitamin.xcworkspace
xcodebuild -workspace AppleIntelligenceMultivitamin.xcworkspace -scheme Honorarium -destination 'platform=iOS Simulator,name=iPhone 17' build
xcodebuild -workspace AppleIntelligenceMultivitamin.xcworkspace -scheme PaintedBench -destination 'platform=macOS' build
```

See the full verification plan in [ARCHITECTURE.md](ARCHITECTURE.md#verification-plan-linux-cannot-compile-apple-sdks).

## Discoveries

Non-obvious behaviors found while bottling go in [DISCOVERIES.md](DISCOVERIES.md).
Nothing is written there until a test or device run has shown it.

## License

[MIT](LICENSE) © Mike Schwab
