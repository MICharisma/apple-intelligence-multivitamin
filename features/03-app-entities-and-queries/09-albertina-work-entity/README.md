# Albertina work entity

Greta is comparing Elif’s fourth impression with a Palermo poster. Her shortcut saved their accession numbers last week, before the new labels were printed.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/03-app-entities-and-queries/09-albertina-work-entity) · [Swift](../../../Packages/PaintedBenchKit/Sources/PaintedBenchKit/Examples/F03/E09_AlbertinaWorkEntity/AlbertinaWorkEntity.swift) · [Host](HOST.md)

## F03E09 · Painted Bench

Look up stable IDs in the caller’s order with a single dictionary

Run the built-in sample in the host app. Try **Accession numbers** with `ALB-441 PAL-3`.

1. Use the museum’s accession number across launches · `AppEntity`
2. Build the lookup once for the entire request · `EntityQuery`
3. Skip retired works and preserve the curator’s order · `compactMap`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
