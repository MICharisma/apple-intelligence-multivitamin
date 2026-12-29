# Cape Town patron string query

The District Six door list says Thandiwe Nkosi, but the pianist signed the setlist as T. Keys. The usher needs to find one patron under either name.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/03-app-entities-and-queries/02-cape-town-patron-string-query) · [Swift](../../../Packages/HonorariumKit/Sources/HonorariumKit/Examples/F03/E02_CapeTownPatronStringQuery/CapeTownPatronStringQuery.swift) · [Host](HOST.md)

## F03E02 · Honorarium

An EntityStringQuery intersects stage-name and surname tokens

Run the built-in sample in the host app. Use the local Honorarium.storekit configuration for any store interactions. Try **Name or part of a stage name** with `Keys Nkosi`.

1. Disambiguate stage names with the registered name · `DisplayRepresentation`
2. Accept a name spoken at the door · `EntityStringQuery`
3. Match every word across the two names · `localizedStandardContains`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
