# Entitlement lookup tool

Before the late set, the host checks a guest’s backstage pass. Run this before and after unlocking the local setlist to see how the same question changes.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/12-tool-calling-system-tools/01-entitlement-lookup-tool) · [Swift](../../../Packages/HonorariumKit/Sources/HonorariumKit/Examples/F12/E01_EntitlementLookupTool/EntitlementLookupTool.swift) · [Host](HOST.md)

## F12E01 · Honorarium

Look up a verified entitlement inside Tool.call, with no purchase method

Run the Honorarium scheme with the local StoreKit configuration and the on-device model.

1. Give the model a read-only view of the local listening room · `Tool`
2. Refresh verified Xcode transactions when the model asks · `Tool.call`
3. Expose the lookup without exposing a checkout · `LanguageModelSession`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
