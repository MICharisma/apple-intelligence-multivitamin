# @Generable and @Guide structured output and streaming partials

Structured generation with guides and streaming partially generated values.

[All chapters](../../CATALOG.md)

## [01 · Tip receipt @Generable](01-receipt-generable/)

**Honorarium** · Pastelaria Belém, Lisbon

The early shift wants a thank-you to accompany Inês’s receipt. The model may write the message, but a draft with the wrong price must never reach the counter.

Use a numeric guide and compare the generated amount with the selected tip

## [02 · Unlock blurb stream](02-unlock-blurb-stream/)

**Honorarium** · Koto Workshop, Kyoto

Haruto watches the shelf card fill in. A title can appear immediately, and the caption can follow without leaving a literal nil on the screen.

Use optional fields from a PartiallyGenerated value during streaming

## [03 · Cross-chain SplitPlan @Generable](03-split-plan-generable/)

**Hashpurse** · Mapo Webtoon Bench, Seoul

Ji-woo reads the three panel roles aloud. A correctly shaped array could still send the letterer to the wrong rail, so the desk compares every generated pair with the original.

Nested Generable types constrain the shape, then the purse verifies the route identities

## [04 · Cross-chain bounty risk partial](04-bounty-risk-partial/)

**Hashpurse** · Tallinn Open Firmware Desk

Liis sees the funding chain before the destination arrives. An ellipsis shows which part of her simulated patch review is still unresolved.

Render optional rail fields without guessing a missing value

## [05 · Settlement proposal](05-settlement-proposal/)

**Chitbook** · Fabriano Mill Desk, Italy

The damp-pack book has one credit and one equal debt. Chiara wants the proposed pairing in writing, with no change to either original slip.

Constrain the IDs and quantity, then verify their roles before settlement

## [06 · IOU enum guide](06-iou-enum-guide/)

**Chitbook** · Lucanas Shearing Nail, Peru

Nino has three reasons for extra time at the press. Correcting the quince impression should land in proofing even if the note never uses the word overtime.

Explain domain-specific enum cases on the property that uses them

## [07 · Certificate draft @Generable](07-certificate-draft-generable/)

**Deedmark** · Kiyomizu Dawn Sweep Network, Kyoto

When Aiko forwards a draft to the temple office, the source must still be photograph K-71. Only the sentence describing the sweep is open to interpretation.

Nest a constrained evidence reference inside a Generable certificate draft

## [08 · Seal grade stream](08-seal-grade-stream/)

**Deedmark** · Accra Drainage Desk

Kwame watches a grade suggestion arrive before the supporting sentence. The register should not change while the recommendation is still coming in.

Convert streamed strings into a valid SealGrade before updating the view

## [09 · ScoreCard @Generable](09-scorecard-generable/)

**Painted Bench** · Albertina Bench, Vienna

Elif’s old paper cards use ten points for each print criterion. The digital bench uses a hundred. She wants the scale conversion visible before saving anything.

Apply three numeric guides, then convert the draft into the bench’s native scale

## [10 · Critique paragraph stream](10-critique-paragraph-stream/)

**Painted Bench** · District Six Listening Room, Cape Town

Min-jun wants to read the first observation while the second paragraph is still forming. Each update should extend the thought without duplicating the first sentence.

Treat each streamed string as a cumulative snapshot

## [11 · Patron tier suggest](11-patron-tier-suggest/)

**Honorarium** · Lyon Marionette Coop

Camille is buying for the whole household. A visitor who just asks for a seat should get a question instead of being steered automatically toward the family tier.

A finite choice guide includes an explicit clarification case

## [12 · Tally rewrite @Generable](12-tally-rewrite-generable/)

**Chitbook** · Haarlem Bite Bench

Elena wants a clearer line for Luz, but LP-09 must still match the old paper tag. If the model changes that identifier she keeps the original wording.

Pair an ID-copying guide with an exact equality check

## [13 · Comparison set @Generable](13-comparison-set-generable/)

**Painted Bench** · Wellington Civic Gallery

Wellington’s curators return with their three matching briefs. They want an accessibility ranking in which every work appears once and none shares a place.

Validate nested ranks as a permutation after applying a fixed array count
