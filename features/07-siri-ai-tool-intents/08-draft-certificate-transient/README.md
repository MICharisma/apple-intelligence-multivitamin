# Draft certificate transient

Camille needs to show the puppet repair wording to Émile. Only after he reads it should the second tool place a certificate in the register.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/07-siri-ai-tool-intents/08-draft-certificate-transient) · [Swift](../../../Packages/DeedmarkKit/Sources/DeedmarkKit/Examples/F07/E08_DraftCertificateTransient/DraftCertificateTransient.swift) · [Host](HOST.md)

## F07E08 · Deedmark

A transient draft passes between a nonmutating tool and a confirmed commit tool

Run the built-in sample in the host app. Siri AI tool examples use the 27.3 preview APIs.

1. Return a draft without touching the register · `TransientAppEntity`
2. Take the draft as a distinct second tool’s input · `@Parameter`
3. Show the actual wording before changing the register · `requestConfirmation`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
