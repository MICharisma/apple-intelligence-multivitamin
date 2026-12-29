# IOU draft generable entity

Nino starts with one overtime hour, then remembers a second proof. Siri can revise the draft and read it back to her before a single mark enters the book.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/07-siri-ai-tool-intents/06-iou-draft-generable-entity) · [Swift](../../../Packages/ChitbookKit/Sources/ChitbookKit/Examples/F07/E06_IouDraftGenerableEntity/IouDraftGenerableEntity.swift) · [Host](HOST.md)

## F07E06 · Chitbook

A generable transient entity separates draft refinement from posting

Run the built-in sample in the host app. Siri AI tool examples use the 27.3 preview APIs. Try **Hours** with `2`.

1. Let Siri assemble an editable IOU instead of finding an existing row · `@AppEntity(.generable)`
2. Accept a freshly generated draft as the tool argument · `@Parameter`
3. Validate the shift even after generation · `TransientAppEntity`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
