---
name: ruby-prefer-classes-over-modules
description: When writing new Ruby code, use an instantiable class for an object that does work or holds state, and a module for something that is never instantiated (constants with a lookup, pure helper functions). Use when designing a new Ruby object, service, or utility, or when a class has only class methods or a `class << self` block.
---

# Instantiable classes for objects, modules for what is never instantiated

Decide by what the code is:

- **An object that does work** (takes inputs, has collaborators, may grow state, may need a test double): write an instantiable class and call it through `new`.
- **A lookup or a set of pure helpers** (constants plus accessors, functions with no inputs worth holding): write a module.

Never write a class that is never instantiated. It is a module in disguise: RuboCop's `Style/StaticClass` flags it and reviewers do too.

## Prefer an instantiable class for behavior

When the code does work on inputs, has collaborators, or may grow state, default to an instantiable class, even if it only needs one method today. A module of class methods (or `module_function`) can't hold instance state, can't be subclassed, and is harder to stub or double in tests because there's no instance to substitute.

```ruby
# Avoid: behavior that wants an object, held in a module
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

Reach for a class whenever the code is going to do something on its own behalf, even if it's only ever instantiated once per call site. A class-level entry point that builds and runs an instance (`def self.call(...) = new(...).call`) still counts as instantiated.

## Use a module when nothing is ever instantiated

If every call goes through the class itself and an instance would add nothing, make it a module. Typical cases are constants with a lookup method, and pure helper functions that need no state, subclass or test double.

```ruby
# Avoid: a class that is never instantiated
class RetrySchedule
  SCHEDULES = { worker: [1].freeze, web: [0.25, 1].freeze }.freeze

  class << self
    def for(role)
      SCHEDULES.fetch(role)
    end
  end
end

# Prefer
module RetrySchedule
  module_function

  SCHEDULES = { worker: [1].freeze, web: [0.25, 1].freeze }.freeze

  def for(role)
    SCHEDULES.fetch(role)
  end
end
```

Default to `module_function` for a module of functions. Follow the repo's enforced RuboCop style if it differs: `extend self` where `Style/ModuleFunction` is enabled with `extend_self`, or a `class << self` block where `Style/ClassMethodsDefinitions` rejects `def self.`.

If you later want state, a subclass or a test double for it, that is the signal to turn it into an instantiable class.

## Other uses of a module

Modules also remain correct for:

- **Namespacing** (`module Billing; class Invoice; end; end`), which has no behavior of its own.
- **Mixins** meant to be `include`d or `extend`ed into other classes, where sharing the same method across unrelated classes is the point.
- **Constants-only** containers.
