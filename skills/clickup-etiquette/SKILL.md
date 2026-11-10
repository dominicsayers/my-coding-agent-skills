---
name: clickup-etiquette
description: Dominic's rules for writing to ClickUp — merge-safe description edits and his organisation's Bug template. Use when creating or updating ClickUp tasks or task descriptions (complements the team clickup skill, which covers tool mechanics).
---

# ClickUp etiquette

## Never blind-overwrite a task description

`clickup_update_task`'s `markdown_description` replaces the **entire** description, and Dominic edits tickets directly — a blind overwrite from a cached draft destroys his amendments.

Always:

1. `clickup_get_task` first to fetch the current description.
2. Locate the section to change in the **fetched** text and apply the edit there.
3. If the fetched text differs from what was last written, preserve the differences.
4. Send the merged result — never resend a previously-drafted description wholesale.

## Bug ticket template

Use this structure for bug tickets (from Dominic's organisation's Bug template), with `task_type: Bug`. Section headings are Heading 3 (`###`) in `markdown_description`, not bold text — even though the Bug template itself renders them as bold:

```markdown
### Issue Description
(what broke, regression?, deterministic or intermittent, links/screenshots)

### Impact / Cost of Delay
(severity, what happens if unfixed)

### Is there a workaround?

### Expected Behaviour
(full acceptance criteria as a bullet list — not just "it is fixed")

### Steps to Replicate

### Screenshots/Videos

### Additional Info
(affected users, URLs, error codes; implementation plans go here)
```

Custom fields to set when known: App (your product names), Bug Type (Functional/UX/Operational), Environment (Production/Staging), Impact on Customers (Critical→None), Type dropdown (Story/Spike/Task/Bug/...).

For non-bug task types, ask Dominic for an example task to copy — don't invent a structure.

## Connector limitations

The ClickUp MCP connector has gaps worth planning around:

- **No comment edit or delete.** Corrections to an existing comment must be handed to Dominic as paste-ready text for him to edit manually. When he pastes, check afterwards for leftovers — originals surviving alongside replacements, or literal `~~` tildes instead of real strikethrough.
- **`get_task_comments` strips formatting**, returning plain text — applied strikethrough/bold can't be verified via the API, only content duplication and literal markdown characters can.
- **Story points are readable but not writable.** `clickup_get_task` doesn't show them, but the operator tool does: `clickup_execute_operator` with model `task`, operator `get_many`, and a JMESPath query on `data.sprint_points` (null when unset). Nothing can set them, so give Dominic a table to apply by hand. The "Effort" custom field is a separate, mostly unused number field; don't use it for points.
- **Embedded tables in comments come back as the literal string `"undefined"`** via the API — don't wholesale paste over a comment containing one.
