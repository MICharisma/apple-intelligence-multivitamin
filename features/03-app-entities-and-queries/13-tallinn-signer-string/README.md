# Tallinn signer + chain string query

A Tallinn firmware patch credits Liis by her commit name. The payout sheet has only a Base reviewer address. The desk can reconcile either label with the same fixture.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/03-app-entities-and-queries/13-tallinn-signer-string) · [Swift](../../../Packages/HashpurseKit/Sources/HashpurseKit/Examples/F03/E13_TallinnSignerString/TallinnSignerString.swift) · [Host](HOST.md)

## F03E13 · Hashpurse

An EntityStringQuery understands both an author header and a chain-scoped identifier

Run the built-in sample in the host app. Try **Author or simulated address** with `Liis Kask <patch@example.org>`.

1. Take only the name from a commit author · `EntityStringQuery`
2. Also accept a fragment that names the simulated chain · `localizedStandardContains`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
