---
name: mezmo-log-exports
description: Quirks of analysing production Heroku logs exported from Mezmo (.jsonl.gz). Use when investigating production-barbican logs, slow-request reports, or any Mezmo export.
---

# Mezmo log exports

Heroku logs for production-barbican are exported via Mezmo as `.jsonl.gz` files. Dominic downloads them on Windows; access via `/mnt/c/...` or `/mnt/d/...` in WSL.

## Quirks that produce wrong or truncated analyses

- **Time picker is UK local time (BST/GMT); log `timestamp` fields are UTC.** In summer, to capture 10:12–10:22 UTC enter 11:12–11:22 in the picker. Always verify the first line's `timestamp` before analysing.
- **Exports cap at 15,000 lines** and silently truncate the window. To widen coverage, filter out the big line consumers:
  - `app[web]` DEBUG lines (production logs SQL at DEBUG)
  - `app[postgres]` slow-query dumps (huge Metabase SQL logged in full per execution)
  - `sidekiq_mixpanel` boot/shutdown spam (dyno flaps 0↔1 every ~30–150s)
  - `/cable` router lines
- **Heroku "slow request" reports count `/cable` WebSocket lifetimes** (`service=` on status-101 lines) — ">25s requests" are usually this artefact, not real slowness.
- **Genuine >28s requests are impossible**: `rack-timeout` is 28s on web dynos (plus `PSQL_STATEMENT_TIMEOUT=26s` in the Procfile). Look for `Rack::Timeout` 500s instead.
