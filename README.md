# My coding agent skills

Dominic Sayers' personal skills library for coding agents. Skills here encode my individual working preferences especially where they differ from team standards.

## Skills

| Skill | What it does |
|-------|--------------|
| `proposing-commits` | Dominic makes all commits himself — propose a commit message, never run `git commit` |
| `slack-style` | Slack-bound text: links as `[title](url)`, never bare URLs; deliver paste-ready drafts |
| `weeknotes` | Draft Friday technology weeknotes — half-length, non-technical executive audience |
| `clickup-etiquette` | Merge-safe ClickUp description edits and the bug template |
| `trustworthy-rspec-runs` | Don't trust a timeout-killed rspec summary — verify example counts against `--dry-run` |
| `rspec-stubbing` | Never `allow_any_instance_of`; stub the specific instance instead |
| `shared-partial-blast-radius` | Before changing a shared partial's interface, verify every consumer view/presenter |
| `mezmo-log-exports` | Time-zone, truncation and `/cable` quirks in Mezmo exports of production Heroku logs |
| `no-em-dashes` | Never use em dashes in prose; use a semi-colon, colon, parentheses or hyphen-minus instead |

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
- The `description` is what triggers the skill — state *when to use it*, not just what it contains.
- Skills that overlap with team skills (e.g. `rspec-let`, `rubocop-todo-check`, `clickup`) are not duplicated here; personal skills only add what the team versions don't cover.
- Environment facts and evolving project state (ClickHouse servers, devcontainer quirks, tool setups) stay in the agent's session memory, not here — skills are for stable, reusable procedures.
