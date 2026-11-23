---
name: rubocop-clean
description: All Ruby code changes must be green on RuboCop before being considered done, with no offenses introduced. Use after making any Ruby change. In repos with a .rubocop_todo.yml (Tussell Barbican, Harvester), also load tussell-powers:rubocop-todo-check and lint with BYPASS_RUBOCOP_TODO=true.
---

# RuboCop must be green

**First check the repo.** If it has a `.rubocop_todo.yml` (Tussell's Barbican and Harvester do), a plain `bundle exec rubocop` run is not enough: the todo hides offences on new lines in already-excluded files, and CI reports them. Load `tussell-powers:rubocop-todo-check` and run `BYPASS_RUBOCOP_TODO=true bundle exec rubocop <changed files>` instead. The rest of this skill applies to repos without a todo file.

Every Ruby code change must pass RuboCop cleanly, no offenses introduced, before it's considered done.

After making a Ruby change, run `bundle exec rubocop` on the touched files (or the whole repo if config changed) and fix any offenses before proposing a commit or reporting the work as complete. Prefer fixing the code properly over adding `rubocop:disable` comments.

Confirmed for `url-canonicalize`; treat as the default across Dominic's personal Ruby repos unless a repo's own docs say otherwise. Team repos with their own linting workflow (e.g. the `rubocop-todo-check` skill for repos whose CI regenerates `.rubocop_todo.yml`) take precedence there.
