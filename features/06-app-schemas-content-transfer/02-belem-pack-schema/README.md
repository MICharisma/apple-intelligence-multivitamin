# Belém pack schema

The Christmas counter wants a critique of its seasonal pack. Inês sends the offering document to Painted Bench while her personal wallet stays at the shop.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/06-app-schemas-content-transfer/02-belem-pack-schema) · [Swift](../../../Packages/HonorariumKit/Sources/HonorariumKit/Examples/F06/E02_BelemPackSchema/BelemPackSchema.swift) · [Host](HOST.md)

## F06E02 · Honorarium

A .files.file App Schema gives a JSON draft its own file identity

Prepare the JSON, then choose whether to share it. The receiving desk reviews it before use. Use the local Honorarium.storekit configuration for any store interactions.

1. Describe the offering document using the system file schema · `@AppEntity(schema:)`
2. Use a stable draft identifier before a file has a location · `FileEntityIdentifier`
3. Send the listing without a price or an invented receipt · `Transferable`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
