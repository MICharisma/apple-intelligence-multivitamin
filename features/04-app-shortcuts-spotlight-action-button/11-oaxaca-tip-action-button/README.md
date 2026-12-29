# Oaxaca tip Action Button

The molds are already unlocked. Yaretzi assigns a different action to the button for thanking the kiln crew, with one fixed tip to review.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/04-app-shortcuts-spotlight-action-button/11-oaxaca-tip-action-button) · [Swift](../../../Packages/HonorariumKit/Sources/HonorariumKit/Examples/F04/E11_OaxacaTipActionButton/OaxacaTipActionButton.swift) · [Host](HOST.md) · [Shortcuts.swift](../../../Apps/Honorarium/HonorariumApp.swift)

## F04E11 · Honorarium

A parameter-free shortcut still asks for purchase confirmation

Preview the action here. Run it in Shortcuts for the system interaction. Use the local Honorarium.storekit configuration for any store interactions.

1. Give the guild jar its own fixed Action Button shortcut · `AppShortcutsProvider`
2. Describe the review without a variable amount · `ParameterSummary`
3. Keep the confirmation even on the hardware shortcut · `requestConfirmation`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
