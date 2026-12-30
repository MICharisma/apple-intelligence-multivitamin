# Neighbor IOU skill

A neighbor offers to take over a missing card. Marisol needs to know why the desk will only settle two existing slips belonging to the same pair.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/08-app-skills/12-neighbor-iou-skill) · [Swift](../../../Packages/ChitbookKit/Sources/ChitbookKit/Examples/F08/E12_NeighborIouSkill/NeighborIouSkill.swift) · [Host](HOST.md) · [SettlePairTool.swift](../../../Packages/ChitbookKit/Sources/ChitbookKit/Examples/F07/E12_SettlePairTool/SettlePairTool.swift) · [Bundled skill](../../../Apps/Chitbook/Skills.skillsbundle/Skills/neighbor-iou/SKILL.md)

## F08E12 · Chitbook

An explicit counterexample prevents a tool from silently rerouting a favor

Read the skill in the app and compare it with the bundled SKILL.md. Siri AI tool examples use the 27.3 preview APIs.

1. Identify a two-person settlement in the Lucanas book · `SKILL.md`
2. Disallow an invisible third party · `Tool selection`
3. Wait for both references · `Skill guidance`
4. Trace both original slip IDs through the confirmed match · `Ledger.settle`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
