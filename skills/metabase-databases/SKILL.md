---
name: metabase-databases
description: Metabase database IDs and quirks for Tussell's production Postgres databases (Barbican, Harvester, Dojang). Use when querying production data via the Metabase MCP connector.
---

# Metabase production databases

The Metabase MCP connector has read access to Tussell's production Postgres databases, useful for cross-system investigations (e.g. H2 import divergence between Barbican and Harvester):

- **Barbican**: `database_id: 4`
- **Harvester**: `database_id: 2`
- **Dojang**: `database_id: 5`

## Gotchas

- Harvester's `organisations` table has **no `name` column** — use `current_name`.
- Harvester orgs/groups use one-shot `export_required` flags plus `last_exported_at`; Barbican confirms imports via `ExportCompleted`, which flips the flag off. A divergence between the two systems (e.g. a group deleted in one but not the other) can show up as a stuck `export_required` flag on the Harvester side.
