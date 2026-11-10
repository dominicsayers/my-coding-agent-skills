---
name: assess-requests-first
description: When Dominic pastes or forwards a request, spec, or ask written by someone else, give an assessment first and wait for his go-ahead before implementing. Use when most of a message is someone else's text asking for a change, or when meeting the ask would reverse an existing design decision.
---

# Assess requests first

A pasted or forwarded request is new information, not an instruction. Dominic may not have decided to do it, and meeting it can mean undoing a decision someone made on purpose. Assess it, then stop and let him decide.

## What to give him

1. What the request asks for, in a sentence or two.
2. What would have to change: the code, behaviour, and docs involved.
3. Any design decision it reverses, and where that decision is recorded. This is the point most worth surfacing, because it is what makes the request more than a task. For example, a request that needs a deliberately one-way value to become reversible.
4. Options and trade-offs, with a recommendation.
5. How invasive each option is, in terms of complexity and risk, not duration.

Then stop. Do not start implementing, write a design doc, or commit anything.

## When this does not apply

Dominic's own words are a direct instruction ("do that", "go ahead", "make those changes"), especially after a discussion. That is a decision he has made, so carry it out. The question to ask is whether the message records a decision he made, or brings an ask that has not been through that discussion yet.

## Related

This is the same posture as `review-first`: findings first, and action only when he asks.
