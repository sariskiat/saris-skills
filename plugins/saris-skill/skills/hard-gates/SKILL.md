---
name: hard-gates
description: Self-invoke before marking any task done. Checklist of 10 code quality gates — if any fail, fix before proceeding. Includes automated quality gates and TDD protocol.
---

# Hard Gates

Run this checklist before marking any task complete. If any gate fails, fix it first.

---

1. Every variable is typed.
2. Every function has a full signature — all params + return type.
3. No `Any`, no untyped collections.
4. Errors are typed and handled — no silent swallowing.
5. Private by default — expose only what external callers need.
6. No star imports.
7. Enums replace string literals and long if/elif chains — exhaustive matching.
8. Pure functions don't mutate inputs.
9. Every public API has a docstring.
10. One responsibility per function, class, module.

If any gate fails, fix it before proceeding.

---

## Automated Quality Gates (run before any commit)

- `ruff .` → must pass (zero errors)
- `black --check .` → must pass
- `pytest -x --cov=<module> --cov-fail-under=current` → must not decrease
- Type checker (pyright/mypy) → must pass

These are the quality ceiling for AI output. Without passing feedback loops, the agent codes blind. Never mark a task complete if any gate is red.

## TDD Protocol

1. Write single failing test that describes desired behaviour
2. Run test — confirm red
3. Write minimum implementation to make it green
4. Run test — confirm green
5. Refactor under green

Never invert this order.
