# Bergen boatwright tip-hour

Lars Haugen needed forty-five minutes of help laying out a keel. The shed has a single hour tip, so he checks the time and the price separately.

[Highlighted source](https://micharisma.github.io/apple-intelligence-multivitamin/#/apple-intelligence/01-app-intent-actions/11-bergen-boatwright-tip-hour) · [Swift](../../../Packages/HonorariumKit/Sources/HonorariumKit/Examples/F01/E11_BergenBoatwrightTipHour/BergenBoatwrightTipHour.swift) · [Host](HOST.md)

## F01E11 · Honorarium

A range-limited Double becomes a Measurement<UnitDuration>

Preview the action here. Run it in Shortcuts for the system interaction. Use the local Honorarium.storekit configuration for any store interactions. Try **Minutes at the loft** with `45`.

1. Keep the time slip inside one billable hour · `@Parameter`
2. Keep the unit when converting the slip · `Measurement`
3. Show the actual work time and the fixed tip together · `requestConfirmation`

[All thirteen examples in this chapter](../) · [Run and verify](../../../Tests/README.md)
