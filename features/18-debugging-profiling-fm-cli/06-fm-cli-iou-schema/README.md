# fm CLI IOU schema

Nino wants to check the quince proof against F11E06 without launching Chitbook. The terminal script accepts only the expected reason and one integer hour.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/18-debugging-profiling-fm-cli/06-fm-cli-iou-schema) · [Swift](../../../Packages/ChitbookKit/Sources/ChitbookKit/Examples/F18/E06_FmCliIouSchema/FmCliIouSchema.swift) · [Host](HOST.md) · [Terminal recipe](../../../scripts/fm/F18E06.zsh)

## F18E06 · Chitbook

Generate a schema at the command line and validate the returned record locally

Read the recipe in the app. Run the linked script with zsh on a configured Mac.

1. Stop on a failed command or unset variable before reading the slip · `set -eu`
2. Generate the same reason and hour fields as the print-room slip · `fm schema object`
3. Use the same note and three allowed reason names as the Swift exercise · `fm respond`
4. Check both content and type instead of trusting the printed JSON · `JSON`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
