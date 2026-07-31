---
name: proposing-commits
description: "Dominic performs all Git commits himself by default. Use whenever a logical unit of work is complete or a Git operation would normally stage, commit, publish, or change branches: leave changes unstaged and propose the next step instead."
---

# Proposing commits by default

Dominic performs all Git commits himself by default. Leave changes unstaged by default.

## What to do instead

When a logical unit of work is complete:

1. Summarise the changed files and relevant validation. Do not run `git add` unless Dominic explicitly asks to stage specific files.
2. Present a ready-to-use commit message in a code block.
3. Follow the repository's commit conventions. In Ruby and Rails repositories, use the Conventional Commits format from the team `ruby-commit-message` skill.
4. Omit AI attribution from proposed output.

## Scope

- Unless Dominic explicitly asks in the current task, never commit, amend, push, tag, switch branches, check out, rebase, or open a PR.
- Treat `git commit --amend` and `git commit -a` as commits.
- If Dominic explicitly asks to stage files, stage only the named files.
