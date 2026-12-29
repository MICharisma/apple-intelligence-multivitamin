# Architecture

One workspace houses five SwiftUI apps. Each has its own Swift package and a desk that a user can operate without a model. The reader and app menus share a catalog of 18 chapters with 13 examples per chapter.

## Design principles

- **One question per example.** Each needs a real caller, an observable result and a reason for its syntax. For example, the third mark on a print determines whether it can go to the certificate desk. Try two adjacent marks.
- **Thirteen approaches per chapter.** Change the control flow, parameter or return type, interaction, failure path, test technique or data shape. Changing the name on the same code is insufficient.
- **Five continuing stories.** Keep product IDs, units, recipients, witnesses and evidence references stable. Each example should be understandable in isolation. See the [six reading paths](README.md#follow-a-story).
- **One owner per action.** Kits share handoff types. The recipient verifies incoming evidence before doing its own work. A model may draft a proposal. A ledger, StoreKit or the user decides what actually happens.
- **Read the real expression.** Each step names one primary region, with optional supporting regions. The same Swift files compile into the apps. The host owns the phrases that Xcode extracts and the skills that Siri reads.

## Workspace

| Path | Responsibility |
| --- | --- |
| `Apps/<Name>/` | App entry, shortcut provider, skill bundle, icons, shared scheme and test targets |
| `Packages/<Name>Kit/` | Domain, intents, examples, Swift Testing and the app’s generated `Catalog.swift` |
| `Packages/MultivitaminCatalog/` | Host identifiers, versioned `DeskHandoff` and transfer rules |
| `Packages/MultivitaminSupport/` | Split-view reader, model availability, image loading, replay and progress |
| `features/<chapter>/feature.json` | Ordered slot metadata, scenario, idiom, app, mode and optional inputs |
| `features/<chapter>/<example>/lesson.json` | Source name, ordered explanations, APIs and highlight regions |
| `Tests/` | Shared Xcode tests, offline script checks and opt-in local-model runs |
| `Optional/LocalModels/` | On-disk MLX and Core AI adapters for chapter 16 |

The Swift 6.4 packages target iOS and macOS 27. The apps use Swift 6 language mode with complete concurrency checking. Build with Xcode 27.3 or newer to compile the Siri AI developer preview declarations. The app checks their availability at runtime. Bundle IDs use `studio.micharisma.<Name>`.

## Edit a lesson

For [F01E01](features/01-app-intent-actions/01-lisbon-belem-tip-jar/), edit the [tip action](Packages/HonorariumKit/Sources/HonorariumKit/Examples/F01/E01_LisbonBelemTipJar/LisbonBelemTipJar.swift), its [steps](features/01-app-intent-actions/01-lisbon-belem-tip-jar/lesson.json) and, if the text or inputs change, its [chapter](features/01-app-intent-actions/feature.json).

1. Preserve the chapter and slot IDs. The authoring convention is `Packages/<Name>Kit/Sources/<Name>Kit/Examples/FNN/ENN_Title/Title.swift` with a `FnnEnn.run` entry point. Keep shared behavior in the desk.
2. Bracket the actual code with `// region: label` and `// endregion: label`. Place `// focus: exact expression` just before the source line. A step references the label in its `regions` array. A cross-file reference such as `Shortcuts.swift#shortcut-01` needs the corresponding alias in `sharedSources`.
3. Use each step’s API in the chapter’s `covers` array. Chapter 08 mirrors the exact skill text and chapter 18 mirrors each zsh script. The package tests compare both copies.
4. Run the commands below. Regeneration writes the root JSON, catalog, chapter and lesson guides, host pointers and five Swift menus. It leaves the Swift examples and their step definitions alone.

```sh
python3 scripts/generate_catalog.py
python3 scripts/validate_catalog.py
python3 scripts/validate_scaffold.py
```

The Xcode projects and shared schemes are checked in. XcodeGen is needed only when changing the project layout. Use `python3 scripts/scaffold_workspace.py` after moving an F09 or F17 test file or editing the target definitions. The generator leaves app sources, package manifests and lesson data alone.

## Feature boundaries

| Chapters | Read for |
| --- | --- |
| 01–04 | Actions, dialogs, SwiftUI snippets, queries and discoverable shortcuts |
| 05–06 | Semantic indexing, onscreen context, app schemas and transfer |
| 07–09 | Siri tools, bundled skills and out-of-process tests |
| 10–13 | Availability, sessions, guided types, streaming, tools and local images |
| 14–16 | Private Cloud Compute, agents, context management and alternative models |
| 17–18 | Evaluation datasets, rubrics, timing, transcripts and the `fm` CLI |

The Swift source is authoritative for which SDK APIs are used. The [design notes](docs/apps/) preserve the original product proposals. The [catalog](CATALOG.md) lists the implementation in each slot.

## Hashpurse multi-chain (simulated)

[Hashpurse](APPS.md#2-hashpurse) advances one local clock across Ethereum, Base, Solana, Bitcoin and Lightning. Each leg has its own address, minor units, fee and confirmation rule. A release stages all legs before changing the purse. The fixture amounts are independently chosen. There are no conversions, external wallets, real keys or network transactions.

## Optional models

The default projects resolve only local Swift packages. The examples distinguish the system model, a deterministic replay, and an optional local adapter. For adapters, install the Xcode Metal toolchain, build `swift build --package-path Optional/LocalModels` and supply compatible resources you can use locally under `Optional/Resources/WorkshopMLX` or `Optional/Resources/WorkshopCoreAI`. Each directory should be the model root, including its configuration, tokenizer and weights. No weights are checked in.

Regenerate with `python3 scripts/scaffold_workspace.py --local-models` to link the adapters into Hashpurse and Painted Bench and copy any supplied folders. Do this only for local experiments. Regenerate without the flag before committing the regular projects.

## Verification

[Run the checks](Tests/README.md) for source, simulator, StoreKit and model coverage. Record reproducible differences between hosts in [Discoveries](DISCOVERIES.md).
