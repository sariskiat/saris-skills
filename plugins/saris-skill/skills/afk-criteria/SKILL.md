---
name: afk-criteria
description: Classification rules for AFK-safe vs human-in-loop tasks, parallelisation rules, and team workflow. Pull when deciding how to classify new tasks or divide upcoming work.
---

# AFK Criteria

## Two Task Types

**Human-in-loop** (must have human present):
- Alignment / grill-me sessions
- PRD review and approval
- Kanban issue review (are these really vertical slices?)
- Prototype selection (front-end options, architecture variants)
- QA / manual testing — this is how you impose taste; never automate it
- Code review — fresh context, human judgement on quality
- Any decision that requires understanding business intent

**AFK-safe** (agent can run unsupervised):
- Implementation of a well-scoped vertical-slice issue
- Automated test suite execution
- Linting / formatting / type checking
- Database migration execution (not design)
- Dependency updates with test gate

**Decision rule:**
If the task requires taste, business judgement, or creative input → human-in-loop.
If the task is deterministic, has a clear acceptance criterion, and can be verified by a quality gate → AFK-safe.

## Parallelisation Rules

Parallelise only when:
- Issues have no blocking relationship between them
- Each issue has its own test boundary (no shared mutable state)
- Each agent can work in an isolated git branch (worktree or Docker sandbox)

Never parallelise:
- Issues that both modify the same schema
- Issues where one produces a module the other imports
- Issues with incomplete or missing blocking relationships

## Team Workflow

**Planning** (idea → grill-me → PRD → Kanban): team-level activity. Arguments, RFC comments, alignment — all happens before code.

**Implementation** (Kanban → ralph): can be delegated to agents. One agent per unblocked issue, running in parallel.

**QA** (output of implementation): team-level activity. Bugs found become new Kanban issues and feed back to implementation.
