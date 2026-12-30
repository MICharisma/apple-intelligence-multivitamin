# Turbine multi-chain bounty skill

Sigríður may ask for a quote before she even has the inspection seal. The skill starts by checking the current state and only posts a hold on an explicit request.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/08-app-skills/03-turbine-bounty-lifecycle) · [Swift](../../../Packages/HashpurseKit/Sources/HashpurseKit/Examples/F08/E03_TurbineBountyLifecycle/TurbineBountyLifecycle.swift) · [Host](HOST.md) · [Bundled skill](../../../Apps/Hashpurse/Skills.skillsbundle/Skills/turbine-bounty-lifecycle/SKILL.md)

## F08E03 · Hashpurse

State-aware skill guidance for a simulated hold and three destination legs

Read the skill in the app and compare it with the bundled SKILL.md. Siri AI tool examples use the 27.3 preview APIs.

1. Let Sigríður ask about a hold without creating one · `SKILL.md`
2. Keep the funding rail separate from payees · `Tool selection`
3. Require evidence before invoking the release · `Skill guidance`
4. Avoid a false settlement claim · `Skill guidance`
5. Translate the purse state into the word Sigríður hears · `if expression`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
