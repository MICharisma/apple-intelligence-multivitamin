# Patron member schema

The District Six usher scans a QR card for T. Keys. It points to a door-list entry, so the wallet can still check the seat independently of whatever the card says.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/06-app-schemas-content-transfer/11-patron-member-schema) · [Swift](../../../Packages/HonorariumKit/Sources/HonorariumKit/Examples/F06/E11_PatronMemberSchema/PatronMemberSchema.swift) · [Host](HOST.md)

## F06E11 · Honorarium

Parse an editable QR payload with URLComponents and resolve the patron by ID

Prepare the JSON, then choose whether to share it. The receiving desk reviews it before use. Use the local Honorarium.storekit configuration for any store interactions. Try **Door link** with `honorarium://member/district-six?id=room-8`.

1. Accept only a local membership link with a known route · `URLComponents`
2. Resolve the scanned identifier instead of trusting a name in the URL · `EntityQuery`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
