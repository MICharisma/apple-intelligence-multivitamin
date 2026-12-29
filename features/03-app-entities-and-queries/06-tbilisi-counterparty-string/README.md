# Tbilisi counterparty string query

Nino writes თბილისი on a fresh slip. The old book says Tbilisi and the printer’s name has an accented ó. Both spellings should lead to Oliwia Wróbel.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/03-app-entities-and-queries/06-tbilisi-counterparty-string) · [Swift](../../../Packages/ChitbookKit/Sources/ChitbookKit/Examples/F03/E06_TbilisiCounterpartyString/TbilisiCounterpartyString.swift) · [Host](HOST.md)

## F03E06 · Chitbook

Transliterate and fold a query without changing the displayed spelling

Run the built-in sample in the host app. Try **Desk or neighbor** with `თბილისი`.

1. Take a name or the name of a desk · `EntityStringQuery`
2. Transliterate a Georgian place name before folding accents · `applyingTransform`
3. Preserve the original spelling in every returned entity · `compactMap`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
