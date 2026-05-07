---
name: improve-codebase-architecture
description: Explore the codebase to find shallow modules and propose deep-module refactors. Use when AI output quality is dropping or the codebase feels hard to navigate. Human reviews output before any consolidation begins.
---

# Improve Codebase Architecture

## Module Design Principles (John Ousterhout — Philosophy of Software Design)

**Deep module:** narrow interface, large functionality inside. Easy to test as a unit.
**Shallow module:** wide interface, little functionality. AI's natural default — avoid.

Signs a module is too shallow:
- Fewer than 3 public functions
- Only imported from one other file
- Exists solely to convert one dict shape to another
- Zero or fewer than 2 tests

**Gray-box pattern:** design the interface (what it accepts, what it returns, what it does) then delegate the internals. You need to understand the shape, not every line.

**One test boundary per module:** wrap a single test boundary around the whole deep module. Do not test each internal function individually.

AI left unsupervised consistently produces shallow modules. Always define the module map (which modules exist, what they own) during PRD and enforce it during implementation.

---

## Scan Protocol

Identify shallow module clusters:
- Files with fewer than 3 public functions
- Files imported from only one other place
- Files that exist solely to convert one dict shape to another
- Files with zero or fewer than 2 tests
- Files where MagicMock is used on a TypedDict (real dicts only)

For each cluster, propose:
- Which files to consolidate into one deep module
- The proposed interface: typed inputs, typed returns, no implementation leaks
- Why they belong together (shared domain, same data, same responsibility)

## Consolidation Rules

- NEVER consolidate without first creating a Kanban issue (type: chore)
- Coverage must not decrease after consolidation
- Always write failing test for the new interface BEFORE deleting old files
- Rule of Three: don't extract a pattern until it appears 3+ times
