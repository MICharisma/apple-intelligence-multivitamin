# Tests

Scaffolding for agents and Mac CI — not part of the published Multivitamin
product narrative.

- `CatalogConsistencyTests/` — validate JSON ↔ folders (can run on Linux via `scripts/validate_catalog.py` today)
- `AppIntentsScaffolding/` — XCUITest + AppIntentsTesting bundles (macOS / Xcode 27 only)

Linux/CI: keep using `python3 scripts/validate_catalog.py`.

Each Swift package under `Packages/*/Tests` has a minimal Swift Testing target for
Mac/Xcode 27. `CatalogConsistencyTests/` and `AppIntentsScaffolding/` remain
placeholders for richer agent scaffolding — not required to open the workspace.
