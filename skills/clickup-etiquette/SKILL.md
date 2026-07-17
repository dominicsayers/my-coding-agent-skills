---
name: clickup-etiquette
description: Dominic's rules for writing to ClickUp — merge-safe description edits and the Tussell Bug template. Use when creating or updating ClickUp tasks or task descriptions (complements the team clickup skill, which covers tool mechanics).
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

Use this structure for bug tickets (from Tussell's Bug template), with `task_type: Bug`:

```
**Issue Description**
(what broke, regression?, deterministic or intermittent, links/screenshots)

**Impact / Cost of Delay**
(severity, what happens if unfixed)

**Is there a workaround?**

**Expected Behaviour**
(full acceptance criteria as a bullet list — not just "it is fixed")

**Steps to Replicate**

**Screenshots/Videos**

**Additional Info**
(affected users, URLs, error codes; implementation plans go here)
```

Custom fields to set when known: App (Barbican/Harvester/...), Bug Type (Functional/UX/Operational), Environment (Production/Staging), Impact on Customers (Critical→None), Type dropdown (Story/Spike/Task/Bug/...).

For non-bug task types, ask Dominic for an example task to copy — don't invent a structure.
