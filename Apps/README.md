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

The SwiftUI entry point imports its own kit, registers App Shortcuts and includes the local skill bundle. The [architecture](../ARCHITECTURE.md) explains how the kit supplies its desk and numbered examples.

The five app icons and light and dark accent colors ship in each asset catalog. To redraw the marks from the original shapes, use `python3 scripts/render_icons.py` with librsvg installed.
