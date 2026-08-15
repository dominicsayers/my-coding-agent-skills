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

## Rewriting history on feature branches

Dominic routinely rewrites history on his own feature branches — interactive rebase, `commit --amend`, squashing, and force-push are normal parts of his workflow, not exceptions. This holds even when the branch has already been pushed to the remote.

- When he asks for a rebase, amend, squash, or force-push on a feature branch, treat "already pushed" as unremarkable. Don't add extra warnings or ask a second time for confirmation beyond his original request.
- This standing authorization covers feature branches only. `main` and other shared/protected branches still need his explicit, per-action confirmation before any history-rewriting operation.
- This doesn't change the rule above: still wait for Dominic to ask before rebasing, amending, or pushing in the first place.
