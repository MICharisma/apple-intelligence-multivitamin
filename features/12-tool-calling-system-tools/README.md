# Tool calling and system tools (Vision and Spotlight)

Tool protocol, custom tools, and system Vision / Spotlight tools.

[All chapters](../../CATALOG.md)

## [01 · Entitlement lookup tool](01-entitlement-lookup-tool/)

**Honorarium** · District Six Listening Room, Cape Town

Before the late set, the host checks a guest’s backstage pass. Run this before and after unlocking the local setlist to see how the same question changes.

Look up a verified entitlement inside Tool.call, with no purchase method

## [02 · Product catalog tool](02-product-catalog-tool/)

**Honorarium** · Oaxaca Clay Guild shopfront

The potters have two offerings on the counter. A visitor who needs molds should see the Greda set, even though the kiln tip lives on the same shelf.

Generate a city argument and compactMap the matching unlocks

## [03 · Per-chain wallet balance tool](03-wallet-balance-tool/)

**Hashpurse** · Wellington Ferry Co-op

Aroha checks the Base pool, the crew’s Lightning allocation and the Bitcoin reserve before the ferry departs. Adding the three figures would produce a meaningless total.

Build an array of Generable rows from simulated ChainID and Int64 pairs

## [04 · Spotlight bounty-by-chain search](04-spotlight-bounty-search/)

**Hashpurse** · Tallinn Open Firmware Desk

Liis is comparing the Tallinn patch with earlier mixed payouts. Index the panel brief in F05E03, then look it up by the chain in its description.

Configure SpotlightSearchTool with a bounded Core Spotlight source

## [05 · Chit find tool](05-chit-find-tool/)

**Chitbook** · Fabriano Mill Desk, Italy

Chiara thinks the morning crew still owes her sheets. Issue the credit in F01E05 and repeat this search to compare the empty book with a live entry.

Read a MainActor ledger inside a concurrent tool using a generated name

## [06 · Settlement apply tool](06-settlement-apply-tool/)

**Chitbook** · Champagnole Spruce Yard

Luc returned all four boards. Allow one match between the delivery of four and the return of four in a fresh sample ledger. The workshop book stays untouched.

Approve a pair outside the model, then give its tool only those two ledger IDs

## [07 · Vision evidence tool](07-vision-evidence-tool/)

**Deedmark** · Kiyomizu Dawn Sweep Network, Kyoto

Aiko photographed the path beside the paper checklist. The seal desk can read the sign and describe the stones. A witness must still identify who swept them.

Combine a labeled image with Vision’s OCRTool in a PromptBuilder

## [08 · Spotlight certificate tool](08-spotlight-certificate-tool/)

**Deedmark** · Georgian National Museum Works on Paper, Tbilisi

A visiting Tbilisi registrar is checking Kiyomizu’s filing system. List the path seal in F05E07, look for a second filing and leave the decision with the registrar.

Pair Spotlight with a read-only revocation preview that checks the live register

## [09 · Vision work bench tool](09-vision-work-bench-tool/)

**Painted Bench** · Albertina Bench, Vienna

The fourth impression arrived with a handwritten inventory tag. Photograph ALB-441 beside the print and let the bench match the tag against its register before suggesting a rubric.

Ask Vision for a label before passing its text to a custom Tool

## [10 · Rubric fetch tool](10-rubric-fetch-tool/)

**Painted Bench** · Lyon Design Coop

The Lyon crew needs a rubric before anyone scores the wrist. Try the same question with a gallery entrance to see the criteria change with the brief.

Give a tool a precise name and description, then return the chosen medium’s axes

## [11 · Tip jar tool parallel calls](11-tip-jar-tool-parallel/)

**Honorarium** · Bergen Boatwright Shed

A volunteer in Bergen is also on the District Six guest list. The two checks can happen together. A plus sign shows which calls really appeared in one batch.

Inspect the transcript for grouped tool calls without assuming execution order

## [12 · IOU Spotlight hybrid](12-iou-spotlight-hybrid/)

**Chitbook** · La Paz Shawl Counter

Elena is borrowing Fabriano’s shorthand for her La Paz counter. Index a mill slip in F05E05, then turn its signed count into a caption without calling sheets shawls.

Find an indexed amount, then translate its sign with a second tool

## [13 · Per-chain escrow status tool](13-escrow-status-tool/)

**Hashpurse** · Chiang Mai Loom Lab

Siriwan checks the loom before work, after release and again after 32 slots. The sample desk can distinguish a held amount from a settled payout.

Return a Generable snapshot from the simulator’s actual escrow state
