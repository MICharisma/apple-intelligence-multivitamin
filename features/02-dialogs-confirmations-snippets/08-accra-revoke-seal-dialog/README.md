# Accra revoke-seal dialog

Ama Boateng discovers that a culvert appears twice in A-12. She checks the seal number and records why the public register needs a correction.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/02-dialogs-confirmations-snippets/08-accra-revoke-seal-dialog) · [Swift](../../../Packages/DeedmarkKit/Sources/DeedmarkKit/Examples/F02/E08_AccraRevokeSealDialog/AccraRevokeSealDialog.swift) · [Host](HOST.md)

## F02E08 · Deedmark

A destructive custom confirmation names the seal before revocation

Preview the action here. Run it in Shortcuts for the system interaction. Try **Reason for withdrawal** with `The crew logged one culvert twice.`.

1. Make the correction available as a deliberate shortcut action · `isDiscoverable`
2. Give withdrawal a destructive action and a safe alternative · `ConfirmationActionName`
3. Bind consent to the reviewed seal and the given reason · `requestConfirmation`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
