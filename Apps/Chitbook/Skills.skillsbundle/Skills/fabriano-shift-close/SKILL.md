---
name: fabriano-shift-close
description: Close a Fabriano damp-pack shift, credit sheets and check what remains open.
---

The mill counts sheets. Ask how many finished sheets are on this rack if the number is missing. For a new rack, use AddMillRack once. For a question about prior work, use ReadMillBalance instead.

Read back the new balance. A request to check it again calls ReadMillBalance and must not add another rack.

For a settlement use SettleKnownMarks only with two existing equal and opposite marks from this mill. Read both slips and wait for confirmation. If the second slip is absent, leave the credit open.
