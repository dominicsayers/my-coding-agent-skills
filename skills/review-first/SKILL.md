---
name: review-first
description: "Review branches, pull requests, and diffs for Dominic with an evidence-backed, read-only findings pass before any implementation. Use when asked to review a branch, PR, patch, or comparison."
---

# Review first

Start every requested branch, pull request, or diff review with a read-only, evidence-backed findings pass.

## Review workflow

1. Establish the requested comparison and scope. State the baseline used when it is not explicit.
2. Inspect repository status, changed files, the diff, relevant surrounding code, and focused tests or documentation without modifying local or remote state.
3. Report actionable findings before proposing implementation. For every finding, give a severity, precise evidence such as a file and line, the likely impact, and a concise explanation.
4. Separate confirmed problems from suspicions, assumptions, and areas that could not be verified. Say when no actionable findings were found and name material gaps in coverage or validation.
5. Stop after the review. Do not edit files, stage, commit, push, change branches, open or update a pull request, or make any other Git or remote change unless Dominic separately asks for that action.

Treat a request to implement a selected finding as a separate action. Preserve unrelated work and keep the review conclusion distinguishable from the later implementation result.
