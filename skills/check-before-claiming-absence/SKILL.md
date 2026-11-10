---
name: check-before-claiming-absence
description: Before telling Dominic that a tool, CLI, login, config setting, runtime, or piece of infrastructure is missing, unavailable, unused, or unexplained, or that you cannot run something, run a positive check and say what you ran. Use whenever you are about to write "not installed", "not available", "not configured", "can't run", "no such", or "purpose unknown".
---

# Check before claiming absence

"Not found" describes your last command, not the world. Before you tell Dominic something is missing, unavailable, unused, or unexplained, run the check that would show it is there, and say what you ran.

## Why this exists

Each of these ended in a confident wrong answer:

- A bare `ruby -v` printed "command not found" in a repo whose runtimes come from a version manager. The agent said there was no Ruby and stopped running tests. `mise exec -- ruby -v` worked at once.
- `which mise` printed a shell function body and was read as "mise is not installed".
- A CLI was called unavailable without trying it. It was installed and logged in.
- A `grep` with an unquoted glob printed "no matches found" in zsh and was read as no matches in the code. zsh stopped before grep ran.
- A replica database was called "idle, purpose unknown" after searching for its name only. The code reached it through an environment variable, and the release history and the ticket explained it.

## Before you say something is missing

1. Run the positive check for that thing, not a proxy:
   - Tool or CLI: `command -v` or `type`, then `<tool> --version`. If it needs a login, run a harmless authenticated read (for example `heroku auth:whoami`). Version managers (mise, asdf, nvm, rbenv) and shell functions hide tools from a bare lookup. If `which` prints a function body, the tool is there.
   - Something you could simply run: if it is read-only and safe, run it before saying you can't. Ask first if it has side effects.
   - A setting: look in every place it can be supplied: the config file key, the environment variable (including `<NAME>_URL` forms that merge over a file), the platform's own config, and defaults in code. Check the running environment, not only the repo.
   - A resource that looks unused or unexplained: search for it under every name it has (resource name, env var, config key, role). Then read recent release or deploy history, recent PRs, and the ticket before calling its purpose unknown.
2. Check that the search itself worked. An error is not "no results". Read the output and the exit status together. In zsh an unquoted glob that matches no file (for example `--include=*.rb`) aborts with "no matches found" before the command runs, and the exit status is 1, the same as a search that found nothing. Quote globs, or use `rg`.
3. Say what you checked. "I ran `mise exec -- ruby -v` and it printed 4.0.9", or "I searched for X and Y in A and B". If you could only check part of it, name what you did not check.

## When your shell is not the whole picture

PATH, shell functions, and logins differ between your shell and Dominic's. "Not available in this shell" is not "not available". Say which one you mean, and if it matters ask him to run the check himself.

## When Dominic pushes back

If he questions a claim that something is missing, run the positive check first, then answer. Don't defend the earlier claim.
