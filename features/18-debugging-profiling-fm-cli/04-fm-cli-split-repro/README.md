# fm CLI cross-chain split repro

Adaeze wants to reproduce the two-host split from the terminal. Save the fictional prompt and a schema that allows two Base entries under a single Lightning source.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/18-debugging-profiling-fm-cli/04-fm-cli-split-repro) · [Swift](../../../Packages/HashpurseKit/Sources/HashpurseKit/Examples/F18/E04_FmCliSplitRepro/FmCliSplitRepro.swift) · [Host](HOST.md) · [Terminal recipe](../../../scripts/fm/F18E04.zsh)

## F18E04 · Hashpurse

Build a generation schema and save the local session transcript

Read the recipe in the app. Run the linked script with zsh on a configured Mac.

1. Give each radio split its own directory for the prompt and transcript · `mktemp`
2. Describe the destination list separately from the funding rail · `fm schema object`
3. Use the same prompt file and schema on every attempt · `fm respond`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
