---
name: codex-setup-guidance
description: "Set up and troubleshoot Codex plugins, MCP servers, connectors, OAuth, and the standalone CLI for Dominic. Use when configuring a connector, installing a plugin, authenticating, or resolving a post-auth setup failure."
---

# Codex setup guidance

Lead with an executable setup path rather than a generic capability summary.

## Set up Codex integrations

1. Use the vendor's official documentation to identify the exact plugin, connector, MCP URL, commands, and authentication flow.
2. Give ordered, copyable commands, official URLs, and browser-auth steps. Explain the expected verification after each important step.
3. Match command syntax to the shell that is known to be in use. For zsh, include `rehash` after a global install or `PATH` change when it is relevant.
4. Verify what `codex` resolves to with `command -v codex` and then verify the version. Distinguish a standalone CLI installation from a binary bundled with an IDE extension before treating the CLI as installed.
5. Discover the active local configuration path in the current environment and name it in the guidance. Use portable variables or the tool's own discovery commands; do not present an example or a prior-machine path as active.
6. Check the installed plugin or MCP configuration and enabled state after setup. Do not expose credentials, tokens, or private configuration values in output.

## Diagnose post-auth failures

Treat successful browser OAuth as the boundary between browser authentication and local setup. Before asking Dominic to log in again:

1. Inspect local credential persistence, the selected credential-store mode, keyring or secure-storage availability, and client diagnostics.
2. Inspect plugin state, MCP configuration, and the local command or client that is actually being used.
3. Give a safe local recovery path based on the evidence, then retry the smallest failed step.
4. Repeat browser authentication only when the evidence points to expired, revoked, or incorrect browser-side authorization.

Use current official sources for product-specific commands and URLs. Do not present environment-specific paths, versions, or old incidents as universal facts.
