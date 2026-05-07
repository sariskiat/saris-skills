---
name: write-prd
description: Convert a completed grill-me session into a destination PRD document. Use after grill-me alignment is reached — not before.
---

# Write PRD

Convert the grill-me session into a destination document (PRD).

The PRD is the destination, not the journey. It describes where you're going, not how.

## Required Sections

1. **Problem statement** — the pain, who experiences it, what breaks today
2. **Solution (high-level)** — what we're building (no implementation detail)
3. **User stories** — testable from user perspective, not "add endpoint" but "user can X"
4. **Implementation decisions** — choices already made; agents must not re-litigate these
5. **Out of scope** — explicit list; without this, agents will keep building
6. **Proposed modules** — name each file/service to create or modify (not the internals)

## Rules

- Do not over-specify internals; leave room for code to shape implementation
- Close the PRD (mark as done) when all derived issues are closed — stale PRDs cause doc rot
- Do not read the PRD deeply after writing it; the grill-me already aligned you; the PRD just checks the model's summarisation quality

After PRD is written: invoke prd-to-issues.
