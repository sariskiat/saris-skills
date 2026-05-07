---
name: implementation-philosophy
description: Pull this before implementing any feature. Covers boundary testing, reading specs for behaviors not structures, Rule of Three for abstraction, and over-engineering signals.
---

# Implementation Philosophy

These rules prevent two failure modes: test-induced over-abstraction and spec-literal over-engineering. They override default TDD and spec-following behavior when they conflict.

---

## Test at the boundary, not the seam

Write tests against user-visible behavior only — HTTP endpoints, public function return values, observable side effects. Never reach into internal implementation details (internal classes, private methods, collaborator mocks).

- **Integration tests over unit tests** for any code that touches a framework (HTTP, database, cache). One boundary test catches more bugs than five unit tests inside.
- **Unit tests only for**: complex pure business logic, edge cases with many branches, algorithms. Not for: data mapping, simple wrappers, or anything a reader could verify at a glance.
- If writing a test requires mocking an internal collaborator you just created, the test is too fine-grained — move it up one level.

## Read specs for behaviors, not structures

Named nouns in a spec (model, service, repository, manager) are concept labels, not blueprints. Extract required **inputs, outputs, and side effects**. Let implementation shape emerge from the code.

- Spec says `ProductSuggestion model` → return `{"id": ..., "name": ...}`. Use a dict, TypedDict, or dataclass only if validation or reuse demands it. Do not create a class.
- Spec says `autocomplete service` → write a function. Extract a class only if it needs to hold state or has multiple related methods.
- Spec says `repository` → query the database directly. Abstract only when the same query appears in three or more places.

## Defer abstraction — Rule of Three

| Occurrences of a pattern | Action |
|---|---|
| 1 | Inline it |
| 2 | Note the duplication, leave it |
| 3 | Extract the abstraction |

Never extract a helper, class, or module to handle a case that exists exactly once. Anticipated reuse is not reuse.

## Over-engineering signals — stop and simplify

If any of these are true, delete the abstraction and inline it:

- A class has exactly one method
- A function exists solely to convert one dict shape to another
- A module has more files than distinct user-visible behaviors
- A test imports a class that is only used in one other file
- There are more layers (router → service → repository → model) than meaningful transformations between them

## The rule in one sentence

**Test the behavior the user cares about. Implement the simplest code that produces it. Add structure only when complexity genuinely demands it, not when the spec names it.**
