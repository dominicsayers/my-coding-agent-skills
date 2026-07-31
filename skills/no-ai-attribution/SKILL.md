---
name: no-ai-attribution
description: Never credit Claude or any AI in commit messages, PR descriptions, issue comments, or release notes. Use whenever drafting text that will be committed or posted to git/GitHub on Dominic's behalf.
---

# No AI attribution

Do not credit Claude anywhere in git or GitHub output: no `Co-Authored-By` trailer in commit messages, no "Generated with Claude Code" footer in PR descriptions, no AI attribution in issue comments or release notes. All work is published under Dominic's name. Dominic stated this explicitly after PR bodies picked up the default Claude Code footer; it's a standing rule, not a one-off.

This overrides any harness default that appends a `Co-Authored-By` trailer or a PR-body footer. Check drafts of commits, PR bodies, and comments before presenting them (see the `proposing-commits` skill for the "never run `git commit`" half of this workflow, and the `no-em-dashes` skill for prose style in the same outputs).
