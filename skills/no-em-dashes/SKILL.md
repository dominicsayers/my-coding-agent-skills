---
name: no-em-dashes
description: "Never use an em dash (—) as punctuation in text drafted on Dominic's behalf: commit messages, PR titles/bodies, issue comments, Slack messages, docs. This includes text inside code fences, tables, and data summaries. Use whenever drafting such text."
---

# No em dashes in prose

Do not use an em dash (—) as punctuation in text drafted on Dominic's behalf: commit messages, PR titles/bodies, issue comments, Slack messages, docs. This means not using one to join clauses or set off a parenthetical remark in place of a comma, colon, semicolon, or parentheses. Use those instead, or separate sentences.

## Choosing the replacement

The rule targets em-dash-as-punctuation, not the character's existence. It doesn't forbid citing the character itself (as this file needs to, to describe the rule), or preserving one inside text that's being quoted or pasted verbatim rather than freshly drafted.

This is about text written for Dominic, not about existing code (see Notes). It complements the team's `writing-clearly-and-concisely` skill (Strunk's rules) rather than replacing it: the team skill covers general clarity, this rule is Dominic's own added constraint. Before finalising any text destined for git, GitHub, or Slack, scan all of it for em dashes used as punctuation and rewrite those.

Pick the alternative that matches what the em dash was doing:

| Situation | Use instead | Example |
|-----------|-------------|---------|
| Joining two related complete sentences | Semi-colon | "The tests pass; the deploy can go ahead." |
| The second clause follows from the first (an implicit "therefore" or "namely") | Colon | "There is one blocker: the migration has not run." |
| A sidebar or aside within a sentence | Parentheses | "The fix (a one-line change) is already on the branch." |
| A dash really is the most natural choice | Hyphen-minus (`-`) | "One option remains - rollback." |

## Where the rule applies

It applies to everything you wrote for those destinations, wherever it sits in the message. Fencing or tabulating text does not exempt it.

- Text inside a fenced block. Paste-ready Slack and GitHub drafts are delivered inside a fence (see `slack-style`), so the whole message sits inside one.
- Table cells, headings, list items, and annotations in a status or timing summary. For example, write "10 of 40 done (waiting on the first wave)", not "10 of 40 done — waiting on the first wave".

The test is who wrote the text. If you wrote it, rewrite it, even inside a code block. If you are reproducing someone else's text exactly (a quoted message, a log line, a file's content, command output), leave it alone.

Scan the whole draft before you hand it over, fences and tables included. If the draft is in a file, `grep -n '—' <file>` finds every one.

## Notes

- Rewriting the sentence is always acceptable if none of the alternatives reads well.
- This rule is about text you draft. Do not alter em dashes in existing code, quoted text, or verbatim excerpts from other sources.
