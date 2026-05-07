---
name: prd-to-issues
description: Break a PRD into independently grabbable Kanban issues using vertical slices (tracer bullets). Use after write-prd produces a PRD — human reviews issues before handing off to AFK.
---

# PRD to Issues

Break the PRD into independently grabbable Kanban issues using vertical slices (tracer bullets).

## Vertical Slice Rule (mandatory)

Every issue must cross ALL layers end-to-end: data → logic → API → UI.
Never produce horizontal slices (all DB work, then all API work, then all UI work).

**Tracer bullet:** the first issue must be the thinnest complete vertical slice through the entire system that produces something visible/testable. Think anti-aircraft tracer bullets — you need to see the line in the sky immediately to confirm you're aimed correctly.

## Each Issue Must Include

- **Title** (imperative, specific)
- **Type:** AFK or human-in-loop
- **Priority:** bug | infra | tracer-bullet | polish | quick-win
- **Blocked by:** list of other issue titles that must be done first (DAG, not sequential)
- **Acceptance criteria:** user-visible behaviour, must include TDD gate
- **Files to create/modify:** from module map in PRD

## Blocking Relationship Quiz (run before finalising)

1. Is issue 1 a true vertical slice? (If not, it's horizontal — rework it)
2. Does every issue have "Blocked by" filled (or explicitly "nothing")?
3. Can issues with no blocking be worked in parallel by independent agents?
4. Does any issue require reading another in-progress issue? (If yes, add a block)

**Result:** a directed acyclic graph (DAG) where multiple agents can work in parallel on unblocked issues, then pick up newly unblocked issues in phase 2, etc.

After review and approval: hand off to ralph.
