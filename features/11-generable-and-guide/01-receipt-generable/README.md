# Tip receipt @Generable

The early shift wants a thank-you to accompany Inês’s receipt. The model may write the message, but a draft with the wrong price must never reach the counter.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/11-generable-and-guide/01-receipt-generable) · [Swift](../../../Packages/HonorariumKit/Sources/HonorariumKit/Examples/F11/E01_ReceiptGenerable/ReceiptGenerable.swift) · [Host](HOST.md)

## F11E01 · Honorarium

Use a numeric guide and compare the generated amount with the selected tip

Use a device with the local Apple Intelligence model ready. Wording may vary. Try **Euro tier** with `3`.

1. Separate a draft receipt from the StoreKit transaction · `@Generable`
2. Limit the draft to the price range displayed at the counter · `@Guide`
3. Request a typed draft rather than parsing prose · `generating:`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
