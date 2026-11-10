---
name: cite-prs-not-commit-hashes
description: Refer to a change by its pull request number, not a commit hash, in tickets, runbooks, release notes, and commit messages, and describe the check that proves a fix is in place. Use when writing text that names a change, fix, or commit that someone will need to find later.
---

# Cite PRs, not commit hashes

A commit hash is a fragile name for a change. Dominic rewrites his feature branches (rebase, fixup, squash, amend), so the hash of an unmerged commit changes, and some hashes never reach the remote. A link built from a branch name and a hash dies when the branch is deleted. He called hashes "flaky indicators".

## Rules

- Name a change by its pull request number, linked as `.../pull/N`, or by a file on the default branch.
- For what is deployed, name the release tag and the platform's release number (for example a Heroku `v1456`).
- Describe the check that shows a fix is live (the output or behaviour to look for) instead of "contains commit abc1234".
- In a commit message, say what the earlier change did and link its PR. Don't write "fixes the bug from abc1234".
- Keep a hash that records a deployed artifact, such as the exact SHAs listed in a release freeze. It names what was deployed, not the identity of a fix. Say what it names.
- Hashes in your own terminal output, rebase todos, and scratch notes are fine. The rule covers text other people will read later.

## If you still need to cite one

Check that it is on the remote first: `git branch -r --contains <hash>` prints the remote branches that hold it. A hash from before a force-push is on none of them any more, which is how a runbook ends up naming a commit that does not exist on GitHub. Even when the hash is there, prefer the PR number.
