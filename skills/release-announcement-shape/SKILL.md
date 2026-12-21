---
name: release-announcement-shape
description: "Reformat the output of bin/unreleased, in any Tussell app (Barbican, Harvester, Tussell Categorizer and others), into Dominic's preferred Slack release announcement: no release tag in the header, ticket and conventional-commit prefixes stripped from titles, bullets grouped under Features and Maintenance/security. Use whenever drafting a release announcement for #releases or when bin/unreleased output is pasted, even though announcing-a-release says to use the script's output as printed."
---

# Release announcement shape

`bin/unreleased` prints one flat bullet per commit. Dominic wants it reshaped before it goes to Slack. This skill applies to every app, not just Barbican: Barbican, Harvester and Tussell Categorizer each have the script, and they print the same shape (only the app name and repo URLs differ). It changes the content only, and it overrides the `announcing-a-release` instruction to use the script's output as printed. Delivery stays as that skill and `slack-style` describe.

## Transform

1. **Header.** Write `*<App> release going out:*`, with the app name exactly as the script prints it (`Barbican`, `Harvester`, `Tussell Categorizer`). Drop the proposed release tag: it is only what `bin/unreleased --ask` would create.
2. **Footer.** Drop the `Compare on GitHub:` lines. The message ends at the last bullet.
3. **Titles.** Remove what the link already says and leave the rest of the wording and casing alone. Strip, from the start of the title:
   - a conventional-commit prefix such as `fix(imports):` or `feat(mcp):`
   - then a ticket reference, with or without a colon, such as `TSL-1234:` or `TSL-1234`

   Both can be present: `feat(mcp): TSL-9695 return a top 5 share ...` becomes `return a top 5 share ...`. The script only removes a ticket written in parentheses, so a bare one always reaches you.
4. **Links and order.** Keep each bullet's link exactly as the script built it (ticket, else PR, else commit). Keep the script's order within each group.
5. **Group.** Put each bullet under one of two headings, Features first:
   - `:dizzy: *Features*`: new capability, or a deliberate change in what users, API clients or downstream consumers can do or get (new endpoints, tools, notifications, limits, outputs).
   - `:hammer_and_wrench: *Maintenance/security*`: everything else. Bug, data and UI-glitch fixes, validation and permission hardening, performance and indexes, evaluations and other tooling, dependency bumps.

   A conventional-commit type is a hint: `feat` leans Features; `fix`, `perf`, `refactor`, `test`, `build`, `ci`, `docs`, `chore` and dependency bumps lean Maintenance/security. A ticket title has no prefix, so judge it from the wording. Leave out a group that has no bullets, heading included.
6. **Layout.** A blank line after the header and between groups. Each heading sits directly above its bullets. Bullets start with `*` and a space, never `•`.

Leave a title alone unless it is meaningless out of context, which `announcing-a-release` already allows you to fix. Ignore the Deploy risk warnings the script prints to stderr: they are for Dominic, not the message.

## Example

Barbican's script output:

```text
*Barbican release-2026-12-21-1125 going out:*

* [TSL-9234](https://app.clickup.com/t/9015364292/TSL-9234) TSL-9234: Downloads permissions
* [#5959](https://github.com/tussell-dev/barbican/pull/5959) fix(imports): Scope buyer contact lookup to buyer
* [TSL-9709](https://app.clickup.com/t/9015364292/TSL-9709) TSL-9709: Re-import missing supplier groups

Compare on GitHub:
https://github.com/tussell-dev/barbican/compare/<previous release tag>...main
```

Announcement:

```text
*Barbican release going out:*

:hammer_and_wrench: *Maintenance/security*
* [TSL-9234](https://app.clickup.com/t/9015364292/TSL-9234) Downloads permissions
* [#5959](https://github.com/tussell-dev/barbican/pull/5959) Scope buyer contact lookup to buyer
* [TSL-9709](https://app.clickup.com/t/9015364292/TSL-9709) Re-import missing supplier groups
```

A release with both groups, for calibrating the split:

```text
*Barbican release going out:*

:dizzy: *Features*
* [TSL-9510](https://app.clickup.com/t/9015364292/TSL-9510) List a framework’s call-offs in API v2
* [TSL-9517](https://app.clickup.com/t/9015364292/TSL-9517) Add v2 spend rankings, categories, share and trend (3/3)
* [TSL-9582](https://app.clickup.com/t/9015364292/TSL-9582) Sign Teams card links and stop recording unsigned clicks
* [#5908](https://github.com/tussell-dev/barbican/pull/5908) rate limit every MCP tool per user and document how to write one

:hammer_and_wrench: *Maintenance/security*
* [TSL-9578](https://app.clickup.com/t/9015364292/TSL-9578) Add trigram indexes for description searches
* [TSL-9509](https://app.clickup.com/t/9015364292/TSL-9509) Reject non-numeric values on ID filters
* [#5902](https://github.com/tussell-dev/barbican/pull/5902) Stop the Tussell logo being cropped at the bottom
* [#5911](https://github.com/tussell-dev/barbican/pull/5911) evaluations for the MCP tools
* [#5912](https://github.com/tussell-dev/barbican/pull/5912) Upload evaluation reports to S3
* [#5915](https://github.com/tussell-dev/barbican/pull/5915) Populate the supplier spend view before running evaluations
* [#5910](https://github.com/tussell-dev/barbican/pull/5910) bump ruby_llm to 2.2
```

## Notes

- Do not annotate the message itself. When a bullet is a close call between the groups, say so in your reply so Dominic can move it. If `slack-style`'s one-block paste-ready rule applies, return the block alone.
- The examples are Barbican's, and the Features/Maintenance split above was calibrated on Barbican releases. For Harvester and other apps, apply the same principle and name close calls in your reply.
- In an app with no `bin/unreleased`, build the same input yourself (`git log <latest release tag>..main`, one bullet per commit linked to its ticket, else PR, else commit) and then apply the steps above.
- Keep each bullet's link exactly as that app's script built it: ticket links share the same ClickUp base, but PR and commit links point at that app's own repo.
