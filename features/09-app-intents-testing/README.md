# AppIntentsTesting for intents and queries

Drive the installed app, inspect intent results and verify changes with AppIntentsTesting.

[All chapters](../../CATALOG.md)

## [01 · Tip intent by name](01-tip-intent-by-name/)

**Honorarium** · Pastelaria Belém, Lisbon

The Belém menu has no four-euro jar. The test deliberately requests one and expects the counter to name the valid prices before checkout can start.

Resolve a tool by bundle and name, then exercise its pre-purchase validation

## [02 · Unlock parameter injection](02-unlock-parameter-injection/)

**Honorarium** · Koto Workshop, Kyoto

Haruto’s saved shortcut remembers the fingering product ID. It should still open the Kyoto listing even if the order of the shop changes.

Inject an entity reference through the dynamic parameter subscript

## [03 · Bounty query by chain test](03-bounty-query-test/)

**Hashpurse** · Hellisheiði Turbine Desk, Reykjavík

The turbine welders receive Solana, but the repair is funded on Base. A search for a Solana-funded blade should miss even though two destinations use it.

An out-of-process string query distinguishes funding from destination

## [04 · Cross-chain split confirmation path](04-split-confirmation-path/)

**Hashpurse** · Lagos Market Radio

Adaeze cancels the review once before accepting the Lagos split. The harness reads the rail after each decision, so a stray simulated payout cannot hide behind a dismissed sheet.

Use XCUITest for the system sheet and AppIntentsTesting for the rail state

## [05 · Chit enumerable test](05-chit-enumerable-test/)

**Chitbook** · Fabriano Mill Desk, Italy

A mill shift is only useful if the picker can find it again. The test credits seventeen sheets and asks the installed copy of Chitbook how many open racks it sees.

Drive a named action, enumerate open chits and read a typed property

## [06 · IOU return value test](06-iou-return-value-test/)

**Chitbook** · Vera District Print Room, Tbilisi

Nino has two late proofs. The test reads the balance after each IOU to catch a shortcut that returns the last hour instead of the new debt.

Decode two typed ReturnsValue payloads in an out-of-process test

## [07 · Certificate intent test](07-certificate-intent-test/)

**Deedmark** · Kiyomizu Dawn Sweep Network, Kyoto

Aiko is still comparing the path photograph with K-71. The test passes a real evidence reference into the draft tool and checks that the register stays empty.

Inspect a returned transient entity and independently query the register

## [08 · Revoke dialog test](08-revoke-dialog-test/)

**Deedmark** · Accra Drainage Desk

Ama wants the public correction to identify the exact seal and the reason. A wording test would catch an edit that accidentally removed either one.

Test a shared confirmation string through a read-only preview action

## [09 · Bench critique intent smoke](09-bench-critique-intent-smoke/)

**Painted Bench** · Albertina Bench, Vienna

Greta opens the Albertina assay from a shortcut. The draft reference lets the test verify the selected impression before she starts scoring.

A parameterless foreground intent returns a stable draft ID

## [10 · Rubric query miss](10-rubric-query-miss/)

**Painted Bench** · Lyon Design Coop

The Palermo desk knows two rubrics for line work. It has none for basalt. The test checks a successful lookup before it accepts an empty answer.

Pair a ranked positive control with an empty-result assertion

## [11 · Entitlement gate test](11-entitlement-gate-test/)

**Honorarium** · District Six Listening Room, Cape Town

The District Six guest list includes Thandiwe’s stage name. That alone should never expose the backstage list to a fresh wallet.

Verify an empty query and the matching access failure across processes

## [12 · Settlement pair test](12-settlement-pair-test/)

**Chitbook** · Champagnole Spruce Yard

Marisol has two known slip IDs. The test supplies each in a separate role, checks the returned match and makes sure neither can appear in another open pair.

Run a settlement with two type-erased entity parameters and verify the picker state

## [13 · Multi-chain wallet stable ids](13-wallet-enumerable-stable-ids/)

**Hashpurse** · Wellington Ferry Co-op

Aroha restarts her phone at the ferry terminal. A saved wallet reference and its fallback destination must still resolve after the purse rebuilds its fixtures.

Compare wallet and child identifiers across two actual app launches
