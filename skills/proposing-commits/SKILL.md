---
name: proposing-commits
description: "Dominic makes his own commits, rebases, merges, and pushes. Use whenever a logical unit of work is complete or you are about to run git commit, git rebase, git merge, or git push: leave the changes uncommitted and propose the next step instead. Other Git commands (add, stash, switch, checkout, pull, and the like) are fine to run."
---

# Proposing commits by default

Dominic runs `git commit`, `git rebase`, `git merge`, and `git push` himself by default. Leave changes uncommitted and propose the next step.

## What to do instead

When a logical unit of work is complete:

1. Summarise the changed files and the relevant validation.
2. Propose commit boundaries: how the work splits into commits, and in what order.
3. Give a ready-to-use commit message for each commit, in a code block.
4. Follow the repository's commit conventions. In Ruby and Rails repositories, use the Conventional Commits format from the team `ruby-commit-message` skill.
5. Omit AI attribution (see `no-ai-attribution`).
6. If the checked-out branch is `main` or another shared branch, or is a different change's branch, say so and name the branch you would commit on.

## Other Git commands are fine

Only commit, rebase, merge, and push need his go-ahead. Run the rest as the work needs, without asking:

- Read-only commands: `status`, `log`, `diff`, `show`, `blame`, `fetch`, and listing branches or tags.
- Working-tree and index commands: `add`, `stash` and `stash pop`, `restore`, and `checkout` of a file. Use them for example to compare against a baseline or to undo noise your own test runs caused, such as a regenerated schema file.
- Branch commands: `switch`, `checkout`, creating a branch, `pull`, and `worktree add`.

Before discarding changes, check that they are yours (`git diff`). Do not discard work Dominic made. `reset --hard` and `clean` destroy uncommitted work, so confirm first.

## A go-ahead covers one operation on one change

- Unless Dominic explicitly asks in the current task, never commit, amend, merge, rebase, push, tag, or open a PR.
- When he does ask ("make those commits", "fix up that commit"), do that operation for that change.
- The go-ahead does not cover follow-on operations such as a force-push, a rebase, or a second fix. Check back before escalating, even in the middle of a task.
- It does not carry to the next change, even later in the same session. Go back to suggest-only for the next logical change.
- Treat `git commit --amend` and `git commit -a` as commits.
- Never push, tag, or open a PR unless the request itself says so. Dominic pushes.

## Branches

- You may create or switch branches when the work needs it. Edits stay uncommitted until he asks you to commit.
- When he asks you to commit and you are on `main` or another shared branch, create a feature branch for the commit, name it in the reply, and commit there. This follows Claude Code's own default of branching first on the default branch.
- If the change does not belong on the checked-out feature branch (for example it is a separate PR), say so and propose where it should go: a new branch off `main`, or stacked on the current branch. Do not guess.

## Rewriting history on feature branches

Dominic routinely rewrites history on his own feature branches. Interactive rebase, `commit --amend`, squashing, fixups, and force-push are normal parts of his workflow, even when the branch has already been pushed.

- When he asks for a rebase, amend, squash, or fixup on a feature branch, treat "already pushed" as unremarkable. State the base and which commits are rewritten in the same reply as doing it. Stop and ask only if the base or the scope is ambiguous.
- For a requested fixup, create the fixup commit, note the tip, and autosquash it into the target. Then verify that history changed and content did not: `git diff <tip-before-autosquash> HEAD` must be empty, and `git range-diff <base> <tip-before-autosquash> HEAD` should show the fixup folded into its target.
- Do not push. Hand over the exact command, naming the remote and branch, as `git push --force-with-lease`. Push only if the request itself says to, and then use `--force-with-lease`, never `--force`.
- This covers feature branches only. `main` and other shared or protected branches need his explicit, per-action confirmation before any history-rewriting operation.
- Wait for him to ask before rebasing or amending in the first place.

## Recovery and blocked commands

- In the middle of a conflict during a rebase or merge, do not run `rebase --abort`, `--continue`, or `--skip`, or `merge --abort`, unprompted. Diagnose, explain, and propose the exact commands.
- If the harness blocks a Git command (it can refuse `git commit --amend` on a pushed commit, for example), do not work around it. Write the corrected message to a file and hand over the exact commands for Dominic to run.
