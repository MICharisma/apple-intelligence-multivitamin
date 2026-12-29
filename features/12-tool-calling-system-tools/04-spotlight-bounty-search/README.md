# Spotlight bounty-by-chain search

Liis is comparing the Tallinn patch with earlier mixed payouts. Index the panel brief in F05E03, then look it up by the chain in its description.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/12-tool-calling-system-tools/04-spotlight-bounty-search) · [Swift](../../../Packages/HashpurseKit/Sources/HashpurseKit/Examples/F12/E04_SpotlightBountySearch/SpotlightBountySearch.swift) · [Host](HOST.md)

## F12E04 · Hashpurse

Configure SpotlightSearchTool with a bounded Core Spotlight source

Add the matching chapter 05 sample first. Allow a search of the app’s local Spotlight index. Try **Chain keyword** with `Solana`.

1. Limit the lookup to five items from the app index · `CoreSpotlightSource`
2. Give the model access to indexed briefs without a file search · `SpotlightSearchTool`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
