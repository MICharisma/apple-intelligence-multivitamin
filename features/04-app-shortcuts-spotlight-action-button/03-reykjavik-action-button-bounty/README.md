# Reykjavík Action Button Base bounty

Sigríður was just looking at a Solana repair. At the turbine she presses the Action Button to post a new Base hold without inheriting that previous choice.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/04-app-shortcuts-spotlight-action-button/03-reykjavik-action-button-bounty) · [Swift](../../../Packages/HashpurseKit/Sources/HashpurseKit/Examples/F04/E03_ReykjavikActionButtonBounty/ReykjavikActionButtonBounty.swift) · [Host](HOST.md) · [Shortcuts.swift](../../../Apps/Hashpurse/HashpurseApp.swift)

## F04E03 · Hashpurse

An AppEnum default makes an Action Button posting unambiguous

Preview the action here. Run it in Shortcuts for the system interaction.

1. Point the Action Button shortcut at the posting intent · `AppShortcutsProvider`
2. Keep the turbine shortcut independent of the last open composer · `AppEnum`
3. Verify the default against the escrow fixture · `AppShortcut`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
