# Bench fm batch

Lucía needs one note per poster before the jury meets. Turn three local responses into a JSON dataset and load it with the PosterBatch test in PaintedBenchEvaluations.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/18-debugging-profiling-fm-cli/13-bench-fm-batch) · [Swift](../../../Packages/PaintedBenchKit/Sources/PaintedBenchKit/Examples/F18/E13_BenchFmBatch/BenchFmBatch.swift) · [Host](HOST.md) · [Terminal recipe](../../../scripts/fm/F18E13.zsh)

## F18E13 · Painted Bench

Collect independent CLI generations into an Evaluations JSONLoader dataset

Read the recipe in the app. Run the linked script with zsh on a configured Mac.

1. Group the three poster notes under a single batch path · `mktemp`
2. Generate a separate response for each member of the triptych · `fm respond`
3. Write the array expected by the Painted Bench evaluation loader · `JSONLoader`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
