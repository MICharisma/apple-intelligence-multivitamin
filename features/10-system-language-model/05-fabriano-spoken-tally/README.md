# Fabriano spoken tally

Chiara calls out a sheet count from the drying rack. She wants a line to check before making a real credit entry.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/10-system-language-model/05-fabriano-spoken-tally) · [Swift](../../../Packages/ChitbookKit/Sources/ChitbookKit/Examples/F10/E05_FabrianoSpokenTally/FabrianoSpokenTally.swift) · [Host](HOST.md)

## F10E05 · Chitbook

A plain String goes in and a proposed one-line tally comes out

Use a device with the local Apple Intelligence model ready. Wording may vary. Try **Spoken tally** with `Chiara finished 24 sheets on the damp-pack shift.`.

1. Keep spoken workshop notes on the local model · `LanguageModelSession`
2. Ask for a preview without granting the model any ledger tools · `respond(to:)`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
