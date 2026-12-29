# App Intent actions, parameters, and return values

Core AppIntent perform(), @Parameter, and IntentResult shapes.

[All chapters](../../CATALOG.md)

## [01 · Lisbon Belém tip jar](01-lisbon-belem-tip-jar/)

**Honorarium** · Pastelaria Belém, Lisbon

Inês Carvalho collects her Christmas order in Belém. She wants to leave €3 for the early shift without buying another pack.

IntentCurrencyAmount carries a Decimal into a dialog-only AppIntent

## [02 · Kyoto koto unlock pack](02-kyoto-koto-unlock-pack/)

**Honorarium** · Koto Workshop, Kyoto

Haruto Mori reaches the first crossed-string exercise. When the fingering pack will not open, he needs to know whether to ask the school or check his purchase settings.

A typed StoreKit catch maps to a LocalizedError

## [03 · Reykjavík Base bounty post](03-reykjavik-turbine-bounty-post/)

**Hashpurse** · Hellisheiði Turbine Desk, Reykjavík

A turbine blade is back in service. Sigríður Jónsdóttir posts the repair hold on simulated Base, then checks the inspector and both welders before anyone is paid.

AppEnum funding parameter and an OpensIntent handoff

## [04 · Seoul cross-chain split plan](04-seoul-webtoon-split-plan/)

**Hashpurse** · Mapo Webtoon Bench, Seoul

Ji-woo Park owes three people for panel seven. The cleaner wants Solana, the letterer has a Lightning invoice and the inker uses Base. She checks the split before posting it.

An array of AppEntity legs retains a chain-scoped destination per person

## [05 · Fabriano damp-pack credit](05-fabriano-damp-pack-credit/)

**Chitbook** · Fabriano Mill Desk, Italy

Chiara Fioravanti hangs the last damp pack and adds its sheets to the mill book. The next shortcut step needs her running balance to decide whether to start another rack.

Return the updated credit as ReturnsValue<Int>

## [06 · Tbilisi quince IOU](06-tbilisi-quince-iou/)

**Chitbook** · Vera District Print Room, Tbilisi

The quince proofs ran late in Tbilisi. Nino Beridze owes Oliwia Wróbel an hour and has room for a short explanation, if she needs one.

A counterparty entity paired with an optional String default

## [07 · Kiyomizu dawn seal](07-kiyomizu-dawn-seal/)

**Deedmark** · Kiyomizu Dawn Sweep Network, Kyoto

Aiko Tanaka photographed the stone path before the gate opened. She wants to hear her name at roll call and keep a certificate in the workshop register.

Return a CertificateEntity and ProvidesDialog from one intent

## [08 · Accra silt-report certificate](08-accra-silt-report-cert/)

**Deedmark** · Accra Drainage Desk

Kwame Mensah finds three cleared culverts in the agent’s report. He chooses a grade before Ama files the public certificate.

A SealGrade AppEnum constrains the available awards

## [09 · Albertina impression assay](09-albertina-impression-assay/)

**Painted Bench** · Albertina Bench, Vienna

Elif Berger slides ALB-441 under the lamp. A reference is enough for now. Greta will inspect the burr before either of them scores it.

A foreground intent returns a draft reference with a named result

## [10 · Cape Town arrangement score](10-cape-town-arrangement-score/)

**Painted Bench** · District Six Listening Room, Cape Town

Thandiwe Nkosi and the band agree on pulse and timbre. Before she saves the critique, she listens for the space the horns leave after a guitar answer.

Detailed parameter descriptions give a score and its evidence separate roles

## [11 · Bergen boatwright tip-hour](11-bergen-boatwright-tip-hour/)

**Honorarium** · Bergen Boatwright Shed

Lars Haugen needed forty-five minutes of help laying out a keel. The shed has a single hour tip, so he checks the time and the price separately.

A range-limited Double becomes a Measurement<UnitDuration>

## [12 · Lucanas second-card settle](12-lucanas-second-card-settle/)

**Chitbook** · Lucanas Shearing Nail, Peru

Marisol Quispe covered a neighbor’s second card at dawn. He returned the favor that evening. She can close the two slips without touching anyone else’s balance.

One AppEntity parameter carries two stable chit identifiers

## [13 · Wellington Lightning tip-out](13-wellington-ferry-payout/)

**Hashpurse** · Wellington Ferry Co-op

Aroha Tamati releases the Wellington crew’s simulated Lightning tip. At tick 39 it is still pending. At 40 the invoice expires and a single Bitcoin fallback takes its place.

An actor-isolated AppIntent updates an observable multi-chain purse
