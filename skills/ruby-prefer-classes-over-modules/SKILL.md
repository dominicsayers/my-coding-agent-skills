---
name: ruby-prefer-classes-over-modules
description: When writing new Ruby code, prefer an instantiable class over a module for anything that holds behavior. Use when designing a new Ruby object, service, or utility, or when tempted to reach for `module_function` or a module of class methods.
---

# Prefer instantiable classes over modules

When writing new Ruby code, default to an instantiable class rather than a module for anything that carries behavior, not just data.

A module of class methods (or `module_function`) can't hold instance state, can't be subclassed, and is harder to stub or double in tests because there's no instance to substitute. A plain class avoids all three problems for free, even for something that today only needs one method.

```ruby
# Avoid
module InvoiceCalculator
  module_function

  def total(line_items)
    line_items.sum(&:amount)
  end
end

# Prefer
class InvoiceCalculator
  def initialize(line_items)
    @line_items = line_items
  end

  def total
    @line_items.sum(&:amount)
  end
end
```

## When a module is still the right tool

This preference is about objects that hold behavior, not every use of `module`. Modules remain correct for:

- **Namespacing** (`module Billing; class Invoice; end; end`) — no behavior of its own.
- **Mixins** meant to be `include`d or `extend`ed into other classes, where sharing the same method across unrelated classes is the point.
- **Constants-only** containers.

Reach for a class whenever the code is going to do something on its own behalf, even if it's only ever instantiated once per call site.
