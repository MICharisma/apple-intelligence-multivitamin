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
| Bottled | 234 of 234 |
| Theme | Compensation |
| Mega-apps | 5 (Honorarium, Hashpurse, Chitbook, Deedmark, Painted Bench) |
| Active ingredient | iOS 27 / macOS 27 Apple Intelligence + App Intents (Siri AI Preview on 27.3+) |
| Catalog | One Multivitamin scenario per slot, hosted by a mega-app |

[Open the highlighted reader](https://micharisma.github.io/apple-intelligence-multivitamin/) · [Choose a story](https://micharisma.github.io/apple-intelligence-multivitamin/#/stories?catalog=apple-intelligence) · [Browse every example](CATALOG.md) · [Combine with another vitamin](https://micharisma.github.io/multivitamin-web/#/combinations)

## How to read a chapter

Each chapter tells thirteen short stories with a different Swift technique in each one.
Follow its numbered steps in the reader. The primary highlight marks the expression to study.
A second highlight can reach into the file that supplied the data or registered the shortcut.
For a running example, open the workspace and search the named app for the code beside its title.

## Follow a story

| Story | Open in | Lessons | What to try |
| --- | --- | --- | --- |
| Belém at Christmas | Honorarium | [F01E01](features/01-app-intent-actions/01-lisbon-belem-tip-jar/) → [F04E01](features/04-app-shortcuts-spotlight-action-button/01-lisbon-tip-phrases/) → [F08E01](features/08-app-skills/01-belem-christmas-fulfillment/) → [F17E01](features/17-evaluations-framework/01-tip-copy-dataset/) | Inês leaves €3 at the counter. Try the Portuguese phrase and check why the order pack needs its own receipt. |
| The blade inspection | Hashpurse and Deedmark | [F01E03](features/01-app-intent-actions/03-reykjavik-turbine-bounty-post/) → [F06E07](features/06-app-schemas-content-transfer/07-deedmark-to-hashpurse-seal/) → [F07E03](features/07-siri-ai-tool-intents/03-turbine-release-tool/) → [F15E03](features/15-agentic-flows/03-bounty-evidence-agent/) | Follow Sigríður from a Base hold through the inspection record to the inspector and both welders. The release is simulated. |
| Closing the mill | Chitbook | [F01E05](features/01-app-intent-actions/05-fabriano-damp-pack-credit/) → [F03E05](features/03-app-entities-and-queries/05-fabriano-chit-entity/) → [F11E05](features/11-generable-and-guide/05-settlement-proposal/) → [F15E05](features/15-agentic-flows/05-shift-close-agent/) | Post Chiara’s sheets, look up the open slip and review which two slips the agent could close. |
| The dawn sweep | Deedmark | [F01E07](features/01-app-intent-actions/07-kiyomizu-dawn-seal/) → [F12E07](features/12-tool-calling-system-tools/07-vision-evidence-tool/) → [F13E07](features/13-image-understanding/07-dawn-path-photo-seal/) → [F17E07](features/17-evaluations-framework/07-seal-prose-eval/) | Compare Aiko’s photo with her checklist. See which draft credits both the witness and the evidence. |
| Fourth impression | Painted Bench | [F01E09](features/01-app-intent-actions/09-albertina-impression-assay/) → [F13E09](features/13-image-understanding/09-albertina-impression-read/) → [F06E09](features/06-app-schemas-content-transfer/09-painted-bench-to-deedmark-score/) → [F17E09](features/17-evaluations-framework/09-scorecard-calibration/) | Examine ALB-441, then try burr marks of 79 and 80. Only the second reaches the nomination threshold. |
| The rotated middle print | Painted Bench | [F08E10](features/08-app-skills/10-poster-series-critique-skill/) → [F13E10](features/13-image-understanding/10-poster-series-triptych/) → [F18E13](features/18-debugging-profiling-fm-cli/13-bench-fm-batch/) | Compare the Palermo triptych in order. Turn three local notes into a dataset for the jury. |

Each lesson carries enough sample data to read on its own. The desks share the characters, rules and references. Only an explicit action changes a ledger, indexes a record, presents a local purchase or exports a file.

## Mega-apps

| App | Compensation | One-liner |
| --- | --- | --- |
| [Honorarium](APPS.md#1-honorarium) | StoreKit / IAP | Tips, paid tiers, unlock packs, entitlements |
| [Hashpurse](APPS.md#2-hashpurse) | Simulated multi-chain crypto | Bounties, splits, wallet-tracked payouts across Ethereum/Base/Solana/Bitcoin/Lightning (local only) |
| [Chitbook](APPS.md#3-chitbook) | Internal ledger | Credits, IOUs, simple settlements |
| [Deedmark](APPS.md#4-deedmark) | Certificates | Seals for favors, evidenced by messages, photos, posts, agent reports |
| [Painted Bench](APPS.md#5-painted-bench) | Recognition / critique | Identify and evaluate remarkable art and concepts |

Full designs: [APPS.md](APPS.md). Honorarium deep design: [docs/apps/honorarium-design.md](docs/apps/honorarium-design.md). Workspace layout and agent conventions: [ARCHITECTURE.md](ARCHITECTURE.md). Full roster: [CATALOG.md](CATALOG.md) / [multivitamin.json](multivitamin.json).

## Features

| # | Feature | Status |
| --- | --- | --- |
| 01 | [App Intent actions, parameters, and return values](features/01-app-intent-actions/) | 13 of 13 built |
| 02 | [Dialogs, confirmations, and SwiftUI result snippets](features/02-dialogs-confirmations-snippets/) | 13 of 13 built |
| 03 | [AppEntity modeling and EntityQuery variants](features/03-app-entities-and-queries/) | 13 of 13 built |
| 04 | [AppShortcutsProvider, phrases, Spotlight, Action Button](features/04-app-shortcuts-spotlight-action-button/) | 13 of 13 built |
| 05 | [Spotlight semantic indexing and onscreen awareness](features/05-spotlight-semantic-indexing/) | 13 of 13 built |
| 06 | [App Schemas and cross-app content transfer](features/06-app-schemas-content-transfer/) | 13 of 13 built |
| 07 | [Siri AI tool intents and generable / transient entities](features/07-siri-ai-tool-intents/) | 13 of 13 built |
| 08 | [App Skills (`SKILL.md` in `Skills.skillsbundle`)](features/08-app-skills/) | 13 of 13 built |
| 09 | [AppIntentsTesting](features/09-app-intents-testing/) | 13 of 13 built |
| 10 | [SystemLanguageModel sessions and availability](features/10-system-language-model/) | 13 of 13 built |
| 11 | [`@Generable` / `@Guide` structured output and streaming](features/11-generable-and-guide/) | 13 of 13 built |
| 12 | [Tool calling and system tools (Vision, Spotlight)](features/12-tool-calling-system-tools/) | 13 of 13 built |
| 13 | [Image understanding with the on-device model](features/13-image-understanding/) | 13 of 13 built |
| 14 | [PrivateCloudComputeLanguageModel](features/14-private-cloud-compute/) | 13 of 13 built |
| 15 | [Agentic flows, DynamicProfile, context management](features/15-agentic-flows/) | 13 of 13 built |
| 16 | [Model abstraction and partner integrations](features/16-model-abstraction-partners/) | 13 of 13 built |
| 17 | [Evaluations framework](features/17-evaluations-framework/) | 13 of 13 built |
| 18 | [Debugging, profiling, and the `fm` CLI](features/18-debugging-profiling-fm-cli/) | 13 of 13 built |

## Run an example

1. Open `AppleIntelligenceMultivitamin.xcworkspace` in Xcode 27.3 or later. Select a scheme below and a Mac or an iOS 27 simulator. The deployment target is 27.0. The Siri AI preview exercises check for 27.3.
2. Choose **Open** at the top of the sidebar to try the desk, or search for a setting, title, technique or code such as `F06E09`. Pick **Walk through the source** to open that exact lesson.
3. Use **Preview action** to inspect an intent. Run the intent from Shortcuts to exercise a system confirmation. For a transfer, use **Prepare handoff**, share the JSON to Files, then **Import handoff** in the recipient app. The receiver checks the route and shows the evidence for review.

Desk state is for practice and lives in the current process. The local StoreKit test session and any Spotlight items have their own lifetimes. Use the Honorarium scheme’s `Honorarium.storekit` and **Remove from Spotlight** after an indexing experiment. Hashpurse uses only in-memory fixtures.

## Workspace and schemes

| Scheme | Bundle ID | Kit package |
| --- | --- | --- |
| `Honorarium` | `studio.micharisma.Honorarium` | `HonorariumKit` |
| `Hashpurse` | `studio.micharisma.Hashpurse` | `HashpurseKit` |
| `Chitbook` | `studio.micharisma.Chitbook` | `ChitbookKit` |
| `Deedmark` | `studio.micharisma.Deedmark` | `DeedmarkKit` |
| `PaintedBench` | `studio.micharisma.PaintedBench` | `PaintedBenchKit` |

## What needs a device

- The desk, deterministic examples, test instructions, skills and recipes are available without a model. The on-device exercises check model availability. For images, choose sample artwork or use the generated cards in the [test suite](Tests/README.md).
- Cloud examples label the transfer. Use fictional samples and a provisioned host with [Private Cloud Compute access](https://developer.apple.com/private-cloud-compute/). Chapter 16 has optional [local model adapters](ARCHITECTURE.md#optional-models).
- Chapter 18 includes five macOS `fm` scripts. The live model, local license, optional cloud step, and evaluation handoff are covered in [Run the checks](Tests/README.md).

## Verify and extend

```sh
python3 scripts/validate_catalog.py
python3 scripts/validate_scaffold.py
python3 Tests/check_recipes.py
```

[Architecture and authoring](ARCHITECTURE.md) · [Swift, simulator and model checks](Tests/README.md) · [Discoveries](DISCOVERIES.md)

## License

[MIT](LICENSE) © Mike Schwab
