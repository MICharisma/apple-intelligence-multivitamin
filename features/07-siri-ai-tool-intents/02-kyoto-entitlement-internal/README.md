# Kyoto entitlement internal tool

Before Haruto opens a lesson, Siri needs to know whether he has access. The shop can answer yes or no while keeping its internal product key out of the conversation.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/07-siri-ai-tool-intents/02-kyoto-entitlement-internal) · [Swift](../../../Packages/HonorariumKit/Sources/HonorariumKit/Examples/F07/E02_KyotoEntitlementInternal/KyotoEntitlementInternal.swift) · [Host](HOST.md)

## F07E02 · Honorarium

Use .internal on the lookup property of a transient tool result

Run the built-in sample in the host app. Use the local Honorarium.storekit configuration for any store interactions. Siri AI tool examples use the 27.3 preview APIs.

1. Keep the product lookup key inside the app and its extensions · `visibility`
2. Derive the public answer from the private key · `TransientAppEntity`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
