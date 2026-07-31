---
name: slack-style
description: Formatting rules for Slack-bound text. Use whenever composing a Slack message, whether a paste-ready draft or a message sent through Slack MCP tools.
---

# Slack message style

## Links

Write every link as `[descriptive title](url)`. Never use a bare URL or `Title: https://...`.

Slack's composer converts Markdown links into proper hyperlinks, so the reader sees the title instead of a long raw URL. Apply this to all Slack-bound content: reference docs, Notion pages, tickets, PRs, and dashboards.

## Delivery

When Dominic will post the message himself, deliver paste-ready text. Do not send it through Slack MCP unless he asks.

When Dominic will manually paste a message and literal Slack Markdown markers must survive, return only the complete final text in one fenced raw-text block. Put no commentary before, after, or inside that block. Use concise headings, readable plain-text tables when useful, and `-` bullets.

When Dominic asks for a message to be sent through Slack MCP, compose and send the message through MCP. Do not use the fenced raw-text format unless he also asks for a paste-ready draft.
