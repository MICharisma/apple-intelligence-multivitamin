# Turbine multi-leg release tool

The Base hold is posted. Sigríður asks for release to the Ethereum inspector and both Solana welders. The tool must reject a second copy of one welder in place of the other.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/07-siri-ai-tool-intents/03-turbine-release-tool) · [Swift](../../../Packages/HashpurseKit/Sources/HashpurseKit/Examples/F07/E03_TurbineReleaseTool/TurbineReleaseTool.swift) · [Host](HOST.md)

## F07E03 · Hashpurse

Validate an array of chain-scoped entity parameters before a tool releases escrow

Preview the action here. Run it in Shortcuts for the system interaction. Siri AI tool examples use the 27.3 preview APIs.

1. Resolve the inspector and two welders as chain-scoped entities · `@Parameter`
2. Reject a duplicate, a missing welder or a substituted chain · `AppEntity`
3. Require approval of all legs before touching the posted hold · `requestConfirmation`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
