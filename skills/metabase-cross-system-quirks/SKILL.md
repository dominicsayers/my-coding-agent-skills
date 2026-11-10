---
name: metabase-cross-system-quirks
description: Footguns when querying multiple related production Postgres databases via a Metabase MCP connector. Use when doing a cross-system data investigation via Metabase.
---

# Metabase cross-system database quirks

A Metabase MCP connector's read access to several related production databases is useful for cross-system investigations (e.g. reconciling two systems that are supposed to stay in sync), but comes with footguns:

- **Confirm each database's `database_id` before querying** rather than trusting a value from memory, because these are specific to the Metabase instance and can differ between environments or get reassigned.
- **Don't assume a column with the same purpose has the same name across systems.** One system's table may have a `name` column while an equivalent table in another system exposes the same data under a different name (e.g. `current_name`). Check the actual columns before writing a cross-system query.
- **Watch for stuck one-shot sync flags** (e.g. an `export_required`-style flag plus a `last_exported_at` timestamp) when reconciling data that's supposed to flow between two systems. The receiving system usually confirms the import and flips the flag off; a divergence between systems (e.g. a record deleted on one side but not the other) often shows up as a flag stuck in the wrong state rather than as an obvious error.
