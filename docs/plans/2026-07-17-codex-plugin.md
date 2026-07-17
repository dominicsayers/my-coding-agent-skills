# Codex Plugin Implementation Plan

> **For Claude:** REQUIRED SUB-SKILL: Use tussell-powers:executing-plans to implement this plan task-by-task.

**Goal:** Package the repository's existing skills as a Codex plugin distributed from its Codeberg repository.

**Architecture:** Keep the repository root as the plugin root. Add a Codex manifest pointing to `./skills/` and a repository marketplace entry whose Git-backed source is the repository root on `main`.

**Tech Stack:** JSON manifests, Codex plugin CLI and validator, Claude plugin validator

---

### Task 1: Establish the failing validation baseline

**Files:**

- Test: `.codex-plugin/plugin.json`
- Test: `.agents/plugins/marketplace.json`

**Step 1: Run the Codex plugin validator**

Run:

```shell
/usr/bin/python3 /home/build/.codex/skills/.system/plugin-creator/scripts/validate_plugin.py .
```

Expected: FAIL because `.codex-plugin/plugin.json` is missing.

**Step 2: Check the marketplace file**

Run:

```shell
test -f .agents/plugins/marketplace.json
```

Expected: exit status 1 because the file is missing.

### Task 2: Add the Codex plugin package

**Files:**

- Create: `.codex-plugin/plugin.json`
- Create: `.agents/plugins/marketplace.json`

**Step 1: Add the manifest**

Create a strict-semver `0.0.1` manifest named `my-coding-agent-skills`, point `skills` to `./skills/`, and include the required author and interface metadata.

**Step 2: Add the marketplace**

Create marketplace `my-coding-agent-skills` with one available plugin sourced from `https://codeberg.org/dominicsayers/my-coding-agent-skills.git` at ref `main`.

### Task 3: Validate the result

**Files:**

- Test: `.codex-plugin/plugin.json`
- Test: `.agents/plugins/marketplace.json`
- Test: `.claude-plugin/marketplace.json`

**Step 1: Validate JSON syntax**

Run Python's `json.tool` against all four plugin and marketplace JSON files. Expected: PASS.

**Step 2: Validate the Codex plugin**

Run the Codex plugin validator against the repository root. Expected: PASS.

**Step 3: Validate Claude compatibility**

Run `claude plugin validate .`. Expected: PASS.

**Step 4: Inspect the working-tree diff**

Confirm that the existing README and Claude metadata were not changed by this implementation. Do not stage or commit; Dominic performs all Git actions.
