# Kiyomizu certificate index

After the ceremony Aiko wants to find her dawn sweep by the stone path. She can add a short local search label without indexing the photo or the private citation.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/05-spotlight-semantic-indexing/07-kiyomizu-certificate-index) · [Swift](../../../Packages/DeedmarkKit/Sources/DeedmarkKit/Examples/F05/E07_KiyomizuCertificateIndex/KiyomizuCertificateIndex.swift) · [Host](HOST.md)

## F05E07 · Deedmark

Add searchable attributes to a certificate entity and hide revocations

Add the sample to this device’s Spotlight index. Use Remove from Spotlight to undo it.

1. Give the ceremony a searchable name and omit the witness and citation · `IndexedEntity`
2. Hide the ceremony when its proof is withdrawn · `hideInSpotlight`
3. Publish only a currently valid ceremony reference · `indexAppEntities`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
