---
name: trustworthy-rspec-runs
description: Verify that an RSpec run actually completed before trusting its summary, because a timeout-killed run prints a clean "N examples, 0 failures" for the partial run. Use when running slow feature specs (Capybara/:js) or citing an rspec result as evidence that tests pass.
---

# Trustworthy RSpec runs

## The trap

When an rspec run is killed by `timeout` (common with `:js` feature specs at 20–90s per example), rspec handles SIGTERM by printing a **normal-looking summary** ("20 examples, 0 failures", profile, coverage) covering only the examples that completed. Three successive "verification" runs of one file once reported 9, 19 and 20 examples and were mistaken for passing full runs; the file contained 37.

Signals of a truncated run:

- Exit code **124**: the only obvious tell, and piping through `tail` masks it.
- The line `Stopped processing SimpleCov as a previous error not related to SimpleCov has been detected`.

## The procedure

1. **Get the true example count once**, fast and browser-free:
   ```bash
   mise exec -- bundle exec rspec --dry-run <file>
   ```
2. **Run with a generous timeout**: budget ~30–90s per `:js` example plus ~50s boot.
3. **Trust the run only if**:
   - the reported example count matches the dry-run count, and
   - the exit code is rspec's own: never read it from a pipeline ending in `tail`; use `${pipestatus[1]}` in zsh, or capture full output unpiped.
