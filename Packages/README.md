# Packages

Local Swift packages referenced by `AppleIntelligenceMultivitamin.xcworkspace`:

| Package | Role |
| --- | --- |
| `MultivitaminCatalog` | Shared index types + cross-app transfer DTOs |
| `MultivitaminSupport` | Tiny shared SwiftUI / verification helpers |
| `HonorariumKit` | Honorarium domain, intents, entities, examples |
| `HashpurseKit` | Hashpurse domain, intents, entities, examples |
| `ChitbookKit` | Chitbook domain, intents, entities, examples |
| `DeedmarkKit` | Deedmark domain, intents, entities, examples |
| `PaintedBenchKit` | Painted Bench domain, intents, entities, examples |

Kits depend on `MultivitaminCatalog` and `MultivitaminSupport` only — **never**
on each other. Bottled scenarios land under
`Packages/<Kit>/Sources/<Kit>/Examples/FNN/…` with a `HOST.md` pointer from
`features/…`.
