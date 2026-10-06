---
name: commit-message-not-comments
description: "Put the explanation for a code change in the commit message, not in inline comments. Use whenever writing or editing code and tempted to add a comment, or when preparing a commit message for a change that needs explaining."
---

# Explain in the commit message, not in comments

Exposition belongs in the commit message. A future engineer who wants to know why a line is the way it is can run `git blame` and read the message of the commit that last changed it. That explanation stays attached to the change it describes.

Inline comments are a hostage to fortune. They drift out of step with the code and end up irrelevant or actively misleading, and nothing fails when that happens.

## Rules

- Make sure everything needed to understand a change (the why, the constraint, the alternative rejected, the bug being worked around) is stated clearly in the commit message.
- Do not write long inline comments. If an explanation runs to more than a line or two, it belongs in the commit message.
- Do not add comments that restate what the code does.
- Short comments are sometimes fine, for example a brief heading over a section of code.
- Magic comments that instruct linters, compilers, or other tools (`# rubocop:disable`, `// @ts-expect-error`, `# frozen_string_literal: true`, and the like) are sometimes an unfortunate necessity. Keep them as narrow as possible.

## Working with existing comments

- Leave existing comments alone unless the change makes them wrong. Update or delete a comment that your change has made stale.
- Do not strip comments from code you are not otherwise changing.
- If the repository or a maintainer has an explicit commenting convention (for example required doc comments on public APIs), follow it.

## Notes

- Commit messages are Dominic's to make (see `proposing-commits`). When proposing one, include the explanation you would otherwise have put in a comment.
- Write the message following the usual prose rules (`no-ai-attribution`, `no-em-dashes`).
