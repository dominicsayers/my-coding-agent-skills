---
name: shared-partial-blast-radius
description: Checklist before changing a shared Rails view partial's interface — enumerate every view that renders it and verify each context provides what the partial now needs. Use when editing a partial rendered from more than one view (especially in barbican).
---

# Shared partial blast radius

## The rule

Before changing what a shared view partial depends on — e.g. switching it to call a new `@presenter.foo` or helper method — enumerate **every** view that renders it and confirm each one's context (presenter, ivars) provides that method. Otherwise some consumers 500 at render time, and only a feature test (or production) catches it.

## The checklist

1. List all renderers:
   ```bash
   rg -l "partial_name" app/views
   ```
2. Trace each view to its presenter (in barbican, via `app/models/data_view.rb`) and verify the new method exists on every one.
3. If the accessor applies to every consumer, prefer defining it on the shared base (`Presenter::Base` in barbican) rather than on individual presenters.

## Why this bites in barbican

The codebase pairs one presenter per data view but **reuses partials across views**, so a partial's interface is an implicit contract across several presenters. Adding a method to one presenter fixes one page and leaves the siblings broken — e.g. a `_row_data` partial rendered by the contract-awards, frameworks and invoices supplier-group views, backed by three different presenter classes.
