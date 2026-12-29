# Kyoto unlock Spotlight

Haruto is searching Spotlight with one hand on the koto. The tile needs only two words, but opening it should still say which fingering pack he chose.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/04-app-shortcuts-spotlight-action-button/02-kyoto-unlock-spotlight) · [Swift](../../../Packages/HonorariumKit/Sources/HonorariumKit/Examples/F04/E02_KyotoUnlockSpotlight/KyotoUnlockSpotlight.swift) · [Host](HOST.md) · [Shortcuts.swift](../../../Apps/Honorarium/HonorariumApp.swift)

## F04E02 · Honorarium

A short title and music symbol identify the full unlock action

Preview the action here. Run it in Shortcuts for the system interaction. Use the local Honorarium.storekit configuration for any store interactions.

1. Keep the searchable title short enough for a tile · `AppShortcutsProvider`
2. Keep the longer action name available to the person reviewing the unlock · `AppShortcut`
3. Check the destination before showing the local purchase dialog · `systemImageName`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
