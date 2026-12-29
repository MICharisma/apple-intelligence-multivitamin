# Accra agent-report Action Button

Kwame has one free hand at the drainage desk. The Action Button looks up the latest agent report and reads it back before he certifies it.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/04-app-shortcuts-spotlight-action-button/08-accra-agent-report-button) · [Swift](../../../Packages/DeedmarkKit/Sources/DeedmarkKit/Examples/F04/E08_AccraAgentReportButton/AccraAgentReportButton.swift) · [Host](HOST.md) · [Shortcuts.swift](../../../Apps/Deedmark/DeedmarkApp.swift)

## F04E08 · Deedmark

An optional report falls back to suggestedEntities and still requires confirmation

Preview the action here. Run it in Shortcuts for the system interaction.

1. Put a one-tap report review on the Action Button · `AppShortcutsProvider`
2. Allow an explicit report to override the suggested one · `@Parameter`
3. Pick only a report from the suggested evidence · `suggestedEntities()`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
