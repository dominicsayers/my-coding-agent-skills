---
name: mezmo-log-exports
description: Quirks of analysing production Heroku logs via Mezmo, both `.jsonl.gz` exports and the Mezmo MCP server. Use when investigating production-barbican logs, slow-request reports, or any Mezmo query.
---

# Mezmo log exports

Heroku logs for production-barbican are exported via Mezmo as `.jsonl.gz` files. Dominic downloads them on Windows; access via `/mnt/c/...` or `/mnt/d/...` in WSL. Logs are also queryable live via the Mezmo MCP server (`mcp.mezmo.com`).

## Quirks that produce wrong or truncated analyses

- **Time picker is UK local time (BST/GMT); log `timestamp` fields are UTC.** In summer, to capture 10:12–10:22 UTC enter 11:12–11:22 in the picker. Always verify the first line's `timestamp` before analysing.
- **Exports cap at 15,000 lines** and silently truncate the window. To widen coverage, filter out the big line consumers:
  - `app[web]` DEBUG lines (production logs SQL at DEBUG)
  - `app[postgres]` slow-query dumps (huge Metabase SQL logged in full per execution)
  - `sidekiq_mixpanel` boot/shutdown spam (dyno flaps 0↔1 every ~30–150s)
  - `/cable` router lines
- **Heroku "slow request" reports count `/cable` WebSocket lifetimes** (`service=` on status-101 lines) — ">25s requests" are usually this artefact, not real slowness.
- **Treat 28s as the expected request cutoff, not a hard ceiling**: `rack-timeout` is 28s on web dynos (plus `PSQL_STATEMENT_TIMEOUT=26s` in the Procfile), so genuinely slow requests usually surface as `Rack::Timeout` 500s just under 28s — search for those, not only for large `service=` values. A request *can* still exceed 28s: Rack::Timeout raises asynchronously, so the exception is delayed or lost while code is blocked in native extensions or caught by a broad rescue, and the statement timeout only bounds time spent inside PostgreSQL. A non-`/cable` request logged well beyond 28s is therefore a genuine incident to investigate, not an artefact to discard.

## Mezmo MCP quirks

- **Always filter by host**, e.g. `host:production-barbican` / `host:staging-barbican` (raw fields are `_host`/`_app`). A bare keyword search blends production and staging, and staging can run the same background jobs continuously at far higher volume — an unfiltered search once showed a job at ~46-49k lines/hour when production's real volume was a tiny fraction of that.
- **`deduplicate_logs_time_range` (and likely its siblings) template-normalise messages before deduping** — a "count" on one example line can represent occurrences of the same message *shape* with different embedded numbers (e.g. "importing 36 notices" showing count 60 across a run that actually logged "importing 50 notices" 59 times and "importing 36 notices" once). Don't read the displayed example's literal number as the count's meaning; narrow the time window tightly and cross-check with a second query before trusting an exact figure. It also returns nothing for windows under ~30-60 seconds even when data exists — use at least 1 minute.
