# Dialogs, confirmations, and SwiftUI result snippets

RequestConfirmation, dialog strings, and SnippetIntent / SwiftUI results.

[All chapters](../../CATALOG.md)

## [01 · Oaxaca mold unlock confirm](01-oaxaca-mold-unlock-confirm/)

**Honorarium** · Oaxaca Clay Guild shopfront

Yaretzi Morales needs the greda molds for a second firing. Before she commits, the guild counter must quote the current price and wait for her answer.

A buy confirmation precedes a non-consumable purchase

## [02 · Lyon family seat dialog](02-lyon-family-seat-dialog/)

**Honorarium** · Lyon Marionette Coop

Camille Dupont has changed phones before the matinee. She asks for the shared family seat by name. A successful sync alone cannot tell her whether it is still active.

Read the refreshed family entitlement into an interpolated IntentDialog

## [03 · Buenos Aires Ethereum/Base split confirm](03-buenos-aires-festival-split-confirm/)

**Hashpurse** · Palermo Print Collective, Buenos Aires

Lucía Fernández divides the festival tip between five printers on Base. The simulated Ethereum pot leaves three wei unassigned, which she wants to see before approving anything.

One payment confirmation itemizes the funding rail and five destination fees

## [04 · Lagos Lightning tip snippet](04-lagos-radio-tip-snippet/)

**Hashpurse** · Lagos Market Radio

A listener tips Adaeze Okonkwo during the handover between radio shifts. She checks the Lightning invoice above two simulated Base legs, one for each host.

An independent SnippetIntent lists destination legs with ForEach

## [05 · Haarlem bite tally dialog](05-haarlem-bite-tally-dialog/)

**Chitbook** · Haarlem Bite Bench

Bram Visser is wearing acid-resistant gloves at the bite bench. He wants to hear the morning tally without touching a screen.

A dialog-only result reads the morning tally aloud

## [06 · Arequipa kilo-credit snippet](06-arequipa-kilo-credit-snippet/)

**Chitbook** · Arequipa Scour Shed

Sofía Huamán weighs the first rinse. She wants a large number on screen and the very same number in the shortcut that prepares tomorrow’s load.

A numeric return and a SwiftUI capsule share one snapshot

## [07 · Lyon repair-thread confirm](07-lyon-repair-thread-confirm/)

**Deedmark** · Lyon Marionette Coop

Émile Renaud and Camille tested a marionette’s new wrist after the matinee. Before the workshop seals the repair, Émile checks that the right conversation is attached.

Interpolate the selected thread’s participants into a private confirmation

## [08 · Accra revoke-seal dialog](08-accra-revoke-seal-dialog/)

**Deedmark** · Accra Drainage Desk

Ama Boateng discovers that a culvert appears twice in A-12. She checks the seal number and records why the public register needs a correction.

A destructive custom confirmation names the seal before revocation

## [09 · Mapo panel score snippet](09-mapo-panel-score-snippet/)

**Painted Bench** · Mapo Concept Lab, Seoul

Min-jun Lee thinks the stairwell pause works, but the reader’s gaze slips off the door. Three meters let the cleanup team see which mark brought the average down.

A snippet draws one SwiftUI ProgressView per criterion

## [10 · Vienna impression dialog](10-vienna-impression-dialog/)

**Painted Bench** · Albertina Bench, Vienna

Greta Lang hears where the burr is wearing thin before she goes back to Elif’s draft. The follow-up opens the same accession on the bench.

Combine a spoken observation and an OpensIntent result

## [11 · Tallinn fiddle tip confirm](11-tallinn-fiddle-tip-confirm/)

**Honorarium** · Tallinn Fiddle Atelier

Liis Kask stayed an extra hour to quiet a buzz in the bridge. The tip prompt should sound familiar to the Tallinn staff and still work for a visiting player.

A localized accept label with alternate spoken answers

## [12 · Qamsar still settle snippet](12-qamsar-still-settle-snippet/)

**Chitbook** · Qamsar Still House, Iran

Parisa Karimi’s copper-still book already nets to zero. After the cooling shift she checks the count of open slips, the number that should actually change.

A parameterized SnippetIntent compares two snapshots side by side

## [13 · Chiang Mai Solana escrow confirm](13-chiang-mai-escrow-confirm/)

**Hashpurse** · Chiang Mai Loom Lab

Siriwan Chaiyasit is ready to pay for a repaired shuttle. She asks to hear the Solana priority fee and the number of slots before releasing the simulated hold.

A ParameterSummary names the chain while the live confirmation quotes its fee and depth
