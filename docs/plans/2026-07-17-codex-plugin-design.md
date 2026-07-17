# Codex Plugin Design

## Goal

Make the existing skills library installable as a Codex plugin without changing its Claude plugin support.

## Design

The repository root remains the plugin root. A Codex manifest at `.codex-plugin/plugin.json` describes the existing `skills/` directory and supplies the metadata required by Codex. A repository marketplace at `.agents/plugins/marketplace.json` exposes that plugin from the Codeberg repository's `main` branch.

The existing `.claude-plugin/` files and skill contents remain unchanged. Validation covers the Codex manifest, JSON syntax, skill metadata, and the existing Claude marketplace.
