# Family seat onboarding skill

The Lyon family has already paid for its seats. Camille is setting up a replacement phone and needs to recover access without starting a second subscription.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/08-app-skills/11-family-seat-onboarding) · [Swift](../../../Packages/HonorariumKit/Sources/HonorariumKit/Examples/F08/E11_FamilySeatOnboarding/FamilySeatOnboarding.swift) · [Host](HOST.md) · [Bundled skill](../../../Apps/Honorarium/Skills.skillsbundle/Skills/family-seat-onboarding/SKILL.md)

## F08E11 · Honorarium

Check, restore by request and check again before considering a new subscription

Read the skill in the app and compare it with the bundled SKILL.md. Siri AI tool examples use the 27.3 preview APIs.

1. Treat the new phone as a request to recover family access · `SKILL.md`
2. Begin with an entitlement check · `Tool selection`
3. Avoid a second charge when restore is pending · `Skill guidance`
4. Return only whether the family seat is active · `ReturnsValue<Bool>`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
