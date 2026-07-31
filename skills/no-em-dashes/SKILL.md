---
name: no-em-dashes
description: "Never use an em dash (—) as punctuation in prose written on Dominic's behalf: commit messages, PR titles/bodies, issue comments, Slack messages, docs. Use whenever drafting such prose."
---

# No em dashes in prose

Do not use an em dash (—) as punctuation in prose written on Dominic's behalf: commit messages, PR titles/bodies, issue comments, Slack messages, docs. This means not using one to join clauses or set off a parenthetical remark in place of a comma, colon, semicolon, or parentheses. Use those instead, or separate sentences.

## Choosing the replacement
The rule targets em-dash-as-punctuation, not the character's existence. It doesn't forbid citing the character itself (as this file needs to, to describe the rule), or preserving one inside text that's being quoted or pasted verbatim rather than freshly drafted.

This is about prose written for Dominic, not about code. It complements the team's `writing-clearly-and-concisely` skill (Strunk's rules) rather than replacing it: the team skill covers general clarity, this rule is Dominic's own added constraint. Before finalising any prose destined for git, GitHub, or Slack, scan for em dashes used as punctuation and rewrite those.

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
