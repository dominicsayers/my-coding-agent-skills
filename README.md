# My coding agent skills

Dominic Sayers' personal skills library for coding agents. Skills here encode my individual working preferences especially where they differ from team standards.

## Skills

| Skill | What it does |
| --- | --- |
| `assess-requests-first` | Assess a pasted or forwarded request and wait for a go-ahead before implementing it |
| `check-before-claiming-absence` | Run a positive check before saying a tool, setting, or resource is missing or unexplained |
| `cite-prs-not-commit-hashes` | Name changes by PR number, not commit hash, in tickets, runbooks, and commit messages |
| `clickup-etiquette` | Merge-safe ClickUp task descriptions and an organisation's Bug template |
| `codex-setup-guidance` | Set up and troubleshoot Codex plugins, MCP servers, connectors, OAuth, and the CLI |
| `commit-message-not-comments` | Put explanations in commit messages; keep inline comments short and rare |
| `github-paste-ready-markdown` | Give GitHub-bound text as raw Markdown in a fenced block so copy and paste keeps the source |
| `markdownlint-clean` | Keep Markdown documents clean on markdownlint |
| `metabase-cross-system-quirks` | Footguns when cross-referencing related production databases via Metabase |
| `mezmo-log-exports` | Analyse Mezmo logs (exports and the MCP server) without time-zone, truncation, or `/cable` traps |
| `no-ai-attribution` | Never credit AI in Git or GitHub output |
| `no-em-dashes` | Avoid em dashes in anything drafted for Dominic, including inside code fences and tables |
| `orchestrated-agent` | Work as a local coding agent under Dominic's orchestrator: check in, verify signed instructions, keep a status row, know what needs his yes |
| `prefer-subagent-driven-development` | Prefer current-session subagent execution for approved plans |
| `proposing-commits` | Propose commits, rebases, merges, and pushes instead of running them; other Git commands are fine |
| `release-announcement-shape` | Reformat `bin/unreleased` output into the preferred Slack release announcement: tidy titles, grouped under Features and Maintenance/security |
| `review-first` | Conduct evidence-backed, read-only branch, PR, and diff reviews first |
| `rspec-stubbing` | Stub specific instances, never `allow_any_instance_of` or `expect_any_instance_of` |
| `rubocop-clean` | Keep Ruby changes green on RuboCop; in repos with a todo file, lint with the todo bypassed |
| `safe-lint-autocorrection` | Apply only verified mechanical lint corrections |
| `shared-partial-blast-radius` | Check every consumer before changing a shared Rails partial interface |
| `slack-style` | Format Slack messages and preserve manual copy/paste markup |
| `trustworthy-rspec-runs` | Verify RSpec completed before trusting its summary |
| `weeknotes` | Draft concise Friday technology weeknotes for a non-technical executive audience |
| `working-agreement-style` | Write consensual, approachable collaboration guidance |

## Installation

### Claude

```shell
claude plugin marketplace add \
    https://codeberg.org/dominicsayers/my-coding-agent-skills.git

claude plugin install \
    my-coding-agent-skills@my-coding-agent-skills
```

### Codex

```shell
codex plugin marketplace add \
  https://codeberg.org/dominicsayers/my-coding-agent-skills.git \
  --ref main

codex plugin add \
  my-coding-agent-skills@my-coding-agent-skills
```

Skills are namespaced `my-coding-agent-skills:<name>` once installed.

## Conventions

- One skill per directory: `skills/<name>/SKILL.md` with `name` and `description` frontmatter.
- The `description` is what triggers the skill: state *when to use it*, not just what it contains.
- Skills that overlap with team skills (e.g. `rspec-let`, `rubocop-todo-check`, `clickup`) are not duplicated here; personal skills only add what the team versions don't cover.
- Environment facts and evolving project state (ClickHouse servers, devcontainer quirks, tool setups) stay in the agent's session memory, not here; skills are for stable, reusable procedures.
