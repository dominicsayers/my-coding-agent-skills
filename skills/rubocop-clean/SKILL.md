---
name: rubocop-clean
description: All Ruby code changes must be green on RuboCop before being considered done, with no offenses introduced. Use after making any Ruby change, in any of Dominic's personal Ruby projects.
---

# RuboCop must be green

Every Ruby code change must pass RuboCop cleanly, no offenses introduced, before it's considered done.

After making a Ruby change, run `bundle exec rubocop` on the touched files (or the whole repo if config changed) and fix any offenses before proposing a commit or reporting the work as complete. Prefer fixing the code properly over adding `rubocop:disable` comments.

Confirmed for `url-canonicalize`; treat as the default across Dominic's personal Ruby repos unless a repo's own docs say otherwise. Team repos with their own linting workflow (e.g. the `rubocop-todo-check` skill for repos whose CI regenerates `.rubocop_todo.yml`) take precedence there.
