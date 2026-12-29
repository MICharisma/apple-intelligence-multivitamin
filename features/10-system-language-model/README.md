# SystemLanguageModel sessions, instructions, and availability

On-device LanguageModelSession, instructions, and availability checks.

[All chapters](../../CATALOG.md)

## [01 · Belém tip-copy session](01-belem-tip-copy-session/)

**Honorarium** · Pastelaria Belém, Lisbon

Inês needs a sentence short enough for the card beside the Belém jar. It should thank the early shift without implying that tipping buys a Christmas pack.

An Instructions value sets the role before a single local request

## [02 · Kyoto availability guard](02-kyoto-availability-guard/)

**Honorarium** · Koto Workshop, Kyoto

Haruto is trying the lesson shop on a borrowed phone. A missing model should leave him with a useful pack description and a clear reason.

Switch on specific availability reasons and keep a catalog fallback

## [03 · Multi-chain bounty brief instructions](03-bounty-brief-instructions/)

**Hashpurse** · Hellisheiði Turbine Desk, Reykjavík

Sigríður needs a two-sentence turbine brief. The inspector and both welders must know which simulated chain is holding the funds and which chain pays each worker.

Build instructions from a typed bounty and verify the resulting chain names

## [04 · Lagos Lightning transcript resume](04-lagos-transcript-resume/)

**Hashpurse** · Lagos Market Radio

The day host signs off before Adaeze finishes the radio announcement. The next host needs the same Lightning and Base context when shortening the script.

Recreate a session from a previous turn’s transcript

## [05 · Fabriano spoken tally](05-fabriano-spoken-tally/)

**Chitbook** · Fabriano Mill Desk, Italy

Chiara calls out a sheet count from the drying rack. She wants a line to check before making a real credit entry.

A plain String goes in and a proposed one-line tally comes out

## [06 · Tbilisi guardrail note](06-tbilisi-guardrail-note/)

**Chitbook** · Vera District Print Room, Tbilisi

Nino needs an overtime note for the quince job. If the model cannot transform it, the book should stay empty and the original wording should stay out of the error message.

Catch typed generation failures without logging the private note

## [07 · Dawn seal citation style](07-dawn-seal-citation-style/)

**Deedmark** · Kiyomizu Dawn Sweep Network, Kyoto

Aiko wants the citation to sound like the volunteers’ handwritten register. The desk may name an observed task but cannot promote it to an award or name a witness from a guess.

A multiline instruction block limits the citation to observable evidence

## [08 · Accra availability unavailable UI](08-accra-availability-unavailable-ui/)

**Deedmark** · Accra Drainage Desk

The Accra crew borrows a phone before the next inspection. They still need the exact A-12 record even if Apple Intelligence is unavailable.

Use an early return to keep the manual review path open

## [09 · Albertina medium instructions](09-albertina-medium-instructions/)

**Painted Bench** · Albertina Bench, Vienna

Greta wants the model to ask about burr on the Albertina print and framing on a Mapo panel. The two works need different instruction sets even under the same lamp.

A factory translates the selected work’s rubric into session instructions

## [10 · Mapo session prewarm](10-mapo-prewarm/)

**Painted Bench** · Mapo Concept Lab, Seoul

While Min-jun reads the panel description, the bench can get the local session ready for his next question about the stairwell pause.

Prewarm a session with the prefix shared by later panel requests

## [11 · Bergen tip thanks](11-bergen-tip-thanks/)

**Honorarium** · Bergen Boatwright Shed

The boatwright would like to thank Lars for the extra lofting time. A small detail from the shed will sound more personal than an invented price or promise.

A single prompt sets the voice without tuning sampling settings

## [12 · La Paz IOU rewrite](12-la-paz-iou-rewrite/)

**Chitbook** · La Paz Shawl Counter

Elena dictates a shawl favor and then asks for the name to come first. The second request should remember both the number of fringes and who promised them.

Two responses share one in-memory transcript

## [13 · Chiang Mai fee-table context budget](13-chiang-mai-context-budget/)

**Hashpurse** · Chiang Mai Loom Lab

The loom desk has thirty identical fee lines in its work log. Siriwan checks how much room the Solana notes would leave for an explanation before asking for one.

Count input tokens against the device’s actual context size
