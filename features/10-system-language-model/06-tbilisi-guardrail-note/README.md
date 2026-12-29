# Tbilisi guardrail note

Nino needs an overtime note for the quince job. If the model cannot transform it, the book should stay empty and the original wording should stay out of the error message.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/10-system-language-model/06-tbilisi-guardrail-note) · [Swift](../../../Packages/ChitbookKit/Sources/ChitbookKit/Examples/F10/E06_TbilisiGuardrailNote/TbilisiGuardrailNote.swift) · [Host](HOST.md)

## F10E06 · Chitbook

Catch typed generation failures without logging the private note

Use a device with the local Apple Intelligence model ready. Wording may vary. Try **Job note** with `I stayed two extra hours to redo the quince proofs for Oliwia.`.

1. Offer manual entry without repeating sensitive input · `LanguageModelError`
2. Give a different recovery when the model declines · `LanguageModelError`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
