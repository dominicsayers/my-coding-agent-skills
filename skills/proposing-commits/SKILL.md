---
name: proposing-commits
description: Dominic makes all git commits himself. Use whenever a logical unit of work is complete, or whenever you would normally run git commit — propose a commit message instead of committing.
---

# Proposing commits (never committing)

Dominic makes all git commits himself, to stay in control of what lands and when. Never run `git commit`.

## What to do instead

When a logical unit of work is complete:

1. Summarise what changed (a short diff/staging summary is fine — `git add` for staging is acceptable if asked, committing is not).
2. Present a ready-to-use commit message in a code block.
3. Follow the repo's commit conventions — in Ruby/Rails repos, use the Conventional Commits format from the team `ruby-commit-message` skill.
4. Include the co-author trailer the repo/session conventions specify (e.g. `Co-Authored-By: Claude ...`).

## Scope

- Applies to `git commit` in any form (including `--amend`, `commit -a`).
- Also don't push, tag, or open PRs unless Dominic explicitly asks in the current task.
