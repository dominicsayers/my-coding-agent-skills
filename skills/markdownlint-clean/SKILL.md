---
name: markdownlint-clean
description: Any Markdown document created or edited must pass markdownlint with no offences left unresolved before being considered done. Use whenever writing or editing a README, design doc, plan, or skill file.
---

# Markdownlint must be clean

Every Markdown document created or edited must pass markdownlint cleanly, no offences left unresolved, before it's considered done.

After writing or editing a Markdown file, check it with `npx --yes markdownlint-cli2 "<path>"` (no local install needed) and fix what it reports before proposing a commit or reporting the work as complete.

If `npx` cannot fetch the linter (downloads blocked, or no network), use another markdownlint implementation that is already installed, such as the Ruby `mdl`, and mirror the repo's `.markdownlint.jsonc` in that tool's own format. If no linter can run at all, say so plainly. Do not report the file clean.

## Reading output from a different linter

Implementations disagree, so judge each offence against the repo's config and the Node tool's rules, not the raw output. With `mdl`, for example:

- It flags line length (`MD013`) and `1. 2. 3.` numbering (`MD029`) that the repo accepts.
- It reports YAML front matter as a missing top-level heading (`MD041`), which is a false positive for skill files.

A style file that mirrors the usual config:

```ruby
all
exclude_rule 'MD013'
rule 'MD029', :style => :ordered
```

Run it with `mdl -s <style-file> <path>`. If the linter is confined (a snap package cannot read `/tmp`), keep the style file and the document under your home directory.

## Config, headings, and ownership

If a repo has no markdownlint config, add a `.markdownlint.jsonc` rather than fighting the zero-config defaults. `MD013` (line length) is a reasonable rule to disable project-wide for prose documents that contain tables or code blocks, since wrapping those at 80 characters makes them worse, not better. `MD024` (duplicate headings) is usually better scoped with `siblings_only: true` than by renaming legitimately repeated section headings, for example a plan document that repeats "Step 1: ..." under every numbered task.

Prefer promoting a bold pseudo-heading (`**Step 1: ...**`) to a real heading over disabling the rule that flags it. A document with a genuine step-by-step structure reads and navigates better with actual headings.

Do not edit a document you did not author just to satisfy the linter. Leave someone else's source document alone even if it fails a check, and flag it to them instead of changing it yourself.
