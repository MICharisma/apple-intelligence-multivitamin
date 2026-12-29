# Honorarium model registry

The District Six host can ask for a fresh welcome or enter “rehearsal” for the line already approved by the band. If the model declines, the choice stays with the host.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/16-model-abstraction-partners/11-honorarium-registry) · [Swift](../../../Packages/HonorariumKit/Sources/HonorariumKit/Examples/F16/E11_HonorariumRegistry/HonorariumRegistry.swift) · [Host](HOST.md)

## F16E11 · Honorarium

Resolve an existential model inside an actor and pass it safely to the caller

Use a device with the local Apple Intelligence model ready. Wording may vary. Try **Choose rehearsal or local** with `local`.

1. Serialize changes to the listening room’s model preference · `actor`
2. Resolve a preview first and check local availability only when needed · `any LanguageModel`
3. Offer the prepared line when a live welcome is declined · `LanguageModelError.refusal`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
