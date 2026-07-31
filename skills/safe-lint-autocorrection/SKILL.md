---
name: safe-lint-autocorrection
description: "Resolve autocorrectable lint findings with a minimal, verified diff. Use when a formatter, linter, static analysis tool, or documentation check reports mechanical corrections that may be safely applied."
---

# Safe lint autocorrection

Keep autocorrection narrow, reproducible, and reviewable.

## Workflow

1. Reproduce the exact reported lint failure before editing. Record the command, affected files, and whether the failure is autocorrectable.
2. Apply only mechanical corrections that address the reported findings. Do not combine the change with refactoring, copy rewrites, unrelated formatting, dependency changes, or cleanup.
3. Inspect a scoped diff and preserve unrelated or pre-existing user changes. Stop for direction if autocorrection touches unexpected files or produces changes outside the expected mechanical correction.
4. Rerun the relevant lint command and report its result. Run any focused check needed to show that the affected file still parses or behaves as expected.
5. Validate rendered output when documentation, Markdown, templates, snapshots, or formatting could change meaning or presentation.

Stop and ask for direction if the available autocorrection broadens the scope, changes semantics, produces a large unrelated diff, or requires a judgement call beyond the reported lint finding. Do not silently broaden the task.
