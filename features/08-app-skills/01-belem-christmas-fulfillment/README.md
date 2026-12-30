# Belém Christmas fulfillment skill

Inês says “thank them and open my Christmas orders.” It sounds like one errand, but the jar and the pack have different prices and different receipts.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/08-app-skills/01-belem-christmas-fulfillment) · [Swift](../../../Packages/HonorariumKit/Sources/HonorariumKit/Examples/F08/E01_BelemChristmasFulfillment/BelemChristmasFulfillment.swift) · [Host](HOST.md) · [Bundled skill](../../../Apps/Honorarium/Skills.skillsbundle/Skills/belem-christmas-fulfillment/SKILL.md)

## F08E01 · Honorarium

A narrow skill description and two distinct confirmation paths

Read the skill in the app and compare it with the bundled SKILL.md. Siri AI tool examples use the 27.3 preview APIs.

1. Recognize the thank-you inside a request for Christmas orders · `SKILL.md`
2. Separate the two purchases · `Tool selection`
3. Check ownership before offering the pack · `Skill guidance`
4. Respect an unfinished checkout · `Skill guidance`
5. Check the wallet again before showing the price · `Set.contains`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
