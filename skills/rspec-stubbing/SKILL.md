---
name: rspec-stubbing
description: "Stubbing rules for RSpec specs: never use allow_any_instance_of or expect_any_instance_of; how to stub an object constructed inside the code under test. Use when writing or editing specs that need stubs."
---

# RSpec stubbing rules

## Prefer no stubs at all

Only stub when something is genuinely slow or hits an external dependency (third-party API, mailer). Prefer real objects and database records.

## Never `allow_any_instance_of` / `expect_any_instance_of`

It's a global, blunt stub that applies to every instance of the class, hides which object is actually under test, and RSpec itself discourages it. Stub the **specific instance** instead.

## When the object is built inside the code under test

Intercept its constructor and stub the resulting instance:

```ruby
allow(Klass).to receive(:new).and_wrap_original do |orig, *args, **kwargs|
  orig.call(*args, **kwargs).tap do |obj|
    allow(obj).to receive(:foo).and_return(...)
  end
end
```

Or better: inject/expose the collaborator so the test can hold a direct reference to it.
