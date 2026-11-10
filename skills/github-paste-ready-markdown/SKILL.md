---
name: github-paste-ready-markdown
description: When proposing text Dominic will paste into a GitHub input (PR description, issue, comment, review reply), give it as raw Markdown source in a fenced code block, not rendered Markdown. Use whenever drafting such text for him to post himself.
---

# GitHub paste-ready Markdown

Markdown rendered in the chat loses its source when copied: backticks become code styling, links lose their URLs, and lists lose their markers. Dominic pastes into GitHub's Markdown editor, so he needs the source.

## What to do

- Put the draft in a fenced code block so the Markdown source survives the copy. Use `markdown` as the info string.
- Make the fence longer than any run of backticks inside the draft. A draft that contains a fenced code block needs an outer fence of four backticks, or more. With a three-backtick outer fence, the first inner fence closes it early and the rest of the draft spills out as rendered text.
- Give a PR title as its own single-line block, and the body in another, so each copies separately.
- Apply the other rules to the draft, including inside the fence: no AI attribution (`no-ai-attribution`) and no em dashes (`no-em-dashes`).
- Put nothing inside the fence that is not meant to be posted. Commentary goes before or after it.

## When it does not apply

If Dominic has asked you to create the PR or post the comment yourself, there is nothing to copy. Write the body to a file and pass it with `--body-file` (`gh pr create`, `gh pr comment`) so the Markdown stays raw.

For Slack, see `slack-style`.
