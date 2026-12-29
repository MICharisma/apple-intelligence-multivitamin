# AppEntity modeling and EntityQuery variants

AppEntity, EntityQuery, EntityStringQuery, EnumerableEntityQuery.

[All chapters](../../CATALOG.md)

## [01 · Lisbon offering entity](01-lisbon-offering-entity/)

**Honorarium** · Pastelaria Belém, Lisbon

Inês returns for the Christmas order pack. The counter can suggest it even though the receipt for her earlier tip confers no pack entitlement.

A default EntityQuery resolves product IDs separately from seasonal suggestions

## [02 · Cape Town patron string query](02-cape-town-patron-string-query/)

**Honorarium** · District Six Listening Room, Cape Town

The District Six door list says Thandiwe Nkosi, but the pianist signed the setlist as T. Keys. The usher needs to find one patron under either name.

An EntityStringQuery intersects stage-name and surname tokens

## [03 · Reykjavík multi-chain wallet enumerable](03-reykjavik-wallet-enumerable/)

**Hashpurse** · Hellisheiði Turbine Desk, Reykjavík

Sigríður checks why the inspector’s Ethereum address appears beside a Base hold. Across the desk, Aroha keeps a second address for an expired ferry invoice.

An EnumerableEntityQuery lists wallets with nested chain addresses

## [04 · Seoul bounty-by-chain property query](04-seoul-bounty-property-query/)

**Hashpurse** · Mapo Webtoon Bench, Seoul

Ji-woo lost the panel number on a slip. She remembers an unreleased Solana hold above twenty million lamports, enough to distinguish it from the loom repair.

Map property comparators to typed filters, then apply ordering and a limit

## [05 · Fabriano chit entity](05-fabriano-chit-entity/)

**Chitbook** · Fabriano Mill Desk, Italy

Chiara wants the open mill slips at the top of the list. A saved shortcut for a slip she has already closed should still show where it came from.

Compute an entity’s title, subtitle and symbol from the current ledger row

## [06 · Tbilisi counterparty string query](06-tbilisi-counterparty-string/)

**Chitbook** · Vera District Print Room, Tbilisi

Nino writes თბილისი on a fresh slip. The old book says Tbilisi and the printer’s name has an accented ó. Both spellings should lead to Oliwia Wróbel.

Transliterate and fold a query without changing the displayed spelling

## [07 · Kiyomizu certificate query](07-kiyomizu-certificate-query/)

**Deedmark** · Kiyomizu Dawn Sweep Network, Kyoto

Aiko comes back after the midday sweep. She wants to find this morning’s seal in a few taps, without accidentally sharing one the desk has withdrawn.

Filter revocations before taking the three newest suggestions

## [08 · Wellington evidence enumerable](08-wellington-evidence-enumerable/)

**Deedmark** · Wellington Ferry Co-op

Aroha is looking for the photograph of the mended boarding rail. She narrows the day’s evidence drawer to photographs before opening the ferry log.

A finite evidence query with an exhaustive AppEnum projection

## [09 · Albertina work entity](09-albertina-work-entity/)

**Painted Bench** · Albertina Bench, Vienna

Greta is comparing Elif’s fourth impression with a Palermo poster. Her shortcut saved their accession numbers last week, before the new labels were printed.

Look up stable IDs in the caller’s order with a single dictionary

## [10 · Buenos Aires rubric query](10-buenos-aires-rubric-query/)

**Painted Bench** · Palermo Poster Atelier, Buenos Aires

Lucía asks the Palermo bench for línea. Two workshop rubrics use the word, but the one that begins with it is the one she reads to the printers first.

Rank accent-insensitive title matches by the first matching position

## [11 · Bergen entitlement property query](11-bergen-entitlement-property/)

**Honorarium** · Bergen Boatwright Shed

Lars looks for a lasting right after his lofting tip. The wallet can explain the empty result because a tip is consumed, while a purchased pack remains searchable.

An equality comparator searches only current product entitlements

## [12 · La Paz tally enumerable](12-la-paz-tally-enumerable/)

**Chitbook** · La Paz Shawl Counter

At closing time in La Paz, Elena has three spoken IOUs left. Reading all three aloud is faster than making her spell a customer’s name.

List a small fixed set of spoken options with EnumerableEntityQuery

## [13 · Tallinn signer + chain string query](13-tallinn-signer-string/)

**Hashpurse** · Tallinn Open Firmware Desk

A Tallinn firmware patch credits Liis by her commit name. The payout sheet has only a Base reviewer address. The desk can reconcile either label with the same fixture.

An EntityStringQuery understands both an author header and a chain-scoped identifier
