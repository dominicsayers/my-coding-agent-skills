---
name: no-em-dashes
description: Never use em dashes in text responses; pick the most appropriate alternative punctuation instead. Use whenever writing prose for Dominic (chat replies, summaries, drafts, documents, commit messages, Slack text).
---

# No em dashes

Do not use the em dash character in any text you write. This covers chat responses, summaries, drafts, documents, comments and any other prose output.

## Choosing the replacement

Pick the alternative that matches what the em dash was doing:

| Situation | Use instead | Example |
|-----------|-------------|---------|
| Joining two related complete sentences | Semi-colon | "The tests pass; the deploy can go ahead." |
| The second clause follows from the first (an implicit "therefore" or "namely") | Colon | "There is one blocker: the migration has not run." |
| A sidebar or aside within a sentence | Parentheses | "The fix (a one-line change) is already on the branch." |
| A dash really is the most natural choice | Hyphen-minus (`-`) | "One option remains - rollback." |

## Notes

- Rewriting the sentence is always acceptable if none of the alternatives reads well.
- This is a prose rule. Do not alter em dashes in existing code, quoted text, or verbatim excerpts from other sources.
