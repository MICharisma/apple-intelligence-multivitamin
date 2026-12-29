# Apps

Five multiplatform (iOS 27 + macOS 27) app targets live here:

| Directory | Scheme | Bundle ID | Kit |
| --- | --- | --- | --- |
| `Honorarium/` | `Honorarium` | `studio.micharisma.Honorarium` | `HonorariumKit` |
| `Hashpurse/` | `Hashpurse` | `studio.micharisma.Hashpurse` | `HashpurseKit` |
| `Chitbook/` | `Chitbook` | `studio.micharisma.Chitbook` | `ChitbookKit` |
| `Deedmark/` | `Deedmark` | `studio.micharisma.Deedmark` | `DeedmarkKit` |
| `PaintedBench/` | `PaintedBench` | `studio.micharisma.PaintedBench` | `PaintedBenchKit` |

Open the root workspace:

```sh
open AppleIntelligenceMultivitamin.xcworkspace
```

Each app is a thin SwiftUI shell that imports its `*Kit`, `MultivitaminCatalog`,
and `MultivitaminSupport`. Example bottling belongs in the kits, not here.
