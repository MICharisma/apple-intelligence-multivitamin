# Siri AI tool intents and generable / transient entities

@AppIntent(.tool), visibility, @AppEntity(.generable), TransientAppEntity.

[All chapters](../../CATALOG.md)

## [01 · Belém tip as tool](01-belem-tip-tool/)

**Honorarium** · Pastelaria Belém, Lisbon

Inês asks Siri to thank the pastry crew. The words Christmas and Belém could also describe her order pack, so the tool explains which purchase it can make.

Use a focused IntentDescription on a foreground Siri tool

## [02 · Kyoto entitlement internal tool](02-kyoto-entitlement-internal/)

**Honorarium** · Koto Workshop, Kyoto

Before Haruto opens a lesson, Siri needs to know whether he has access. The shop can answer yes or no while keeping its internal product key out of the conversation.

Use .internal on the lookup property of a transient tool result

## [03 · Turbine multi-leg release tool](03-turbine-release-tool/)

**Hashpurse** · Hellisheiði Turbine Desk, Reykjavík

The Base hold is posted. Sigríður asks for release to the Ethereum inspector and both Solana welders. The tool must reject a second copy of one welder in place of the other.

Validate an array of chain-scoped entity parameters before a tool releases escrow

## [04 · Cross-chain split preview transient](04-split-preview-transient/)

**Hashpurse** · Mapo Webtoon Bench, Seoul

Ji-woo asks what the three cleanup legs would cost before committing to them. The answer should disappear with the conversation and leave the simulator untouched.

Return a TransientAppEntity containing three split-leg entities

## [05 · Chit balance tool](05-chit-balance-tool/)

**Chitbook** · Fabriano Mill Desk, Italy

Chiara’s hands are wet. She wants the current sheet count spoken to her without another shift posting to the ledger.

A background tool returns an Int and leaves the book unchanged

## [06 · IOU draft generable entity](06-iou-draft-generable-entity/)

**Chitbook** · Vera District Print Room, Tbilisi

Nino starts with one overtime hour, then remembers a second proof. Siri can revise the draft and read it back to her before a single mark enters the book.

A generable transient entity separates draft refinement from posting

## [07 · Dawn seal tool](07-dawn-seal-tool/)

**Deedmark** · Kiyomizu Dawn Sweep Network, Kyoto

Aiko has the photograph open. When she says “seal this”, the tool brings her checklist to the foreground and waits for her confirmation.

A foreground tool consumes the visible EvidenceEntity and asks before sealing

## [08 · Draft certificate transient](08-draft-certificate-transient/)

**Deedmark** · Georgian National Museum Works on Paper, Tbilisi

Camille needs to show the puppet repair wording to Émile. Only after he reads it should the second tool place a certificate in the register.

A transient draft passes between a nonmutating tool and a confirmed commit tool

## [09 · Start bench critique tool](09-start-bench-critique-tool/)

**Painted Bench** · Albertina Bench, Vienna

Greta has just found the fourth impression in Spotlight. Starting a critique should bring up line, burr and plate tone. Try a panel instead to see the rubric change.

A richly described entity parameter connects a Spotlight result to a critique tool

## [10 · Score partial generable entity](10-score-partial-generable-entity/)

**Painted Bench** · Mapo Concept Lab, Seoul

Min-jun is still deciding the pacing mark. The other two marks and his note can stay in the conversation while he hears a provisional score.

Nested generable entities model the marks and the observation separately

## [11 · Restore purchases internal](11-restore-purchases-internal/)

**Honorarium** · Tallinn Fiddle Atelier

Liis asks why a fiddle tip did not reappear after a restore. The wallet can refresh and report how many seats are active without offering to purchase anything.

Keep a restore helper out of discovery and mark its source property internal

## [12 · Settle pair tool](12-settle-pair-tool/)

**Chitbook** · Lucanas Shearing Nail, Peru

Marisol points to the two cards she already has open. If a neighbor closes one during the confirmation, the desk must catch the change when it finally settles them.

Two ChitEntity parameters are rechecked at commit time

## [13 · Multi-chain payout memo generable](13-payout-memo-generable/)

**Hashpurse** · Bergen Dockside Hack Night

A Bergen tool lender needs a note for the next simulated leg. Siri supplies the reason while the purse supplies the fee and the confirmation rule.

A generable ChainID field selects the deterministic quote used by a memo tool
