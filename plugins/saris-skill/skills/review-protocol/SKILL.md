---
name: review-protocol
description: Code review protocol covering model selection, context rules, push vs pull standards, review order, and what to push back on. Pushed to any review agent alongside a diff.
---

# Review Protocol

## Model Selection

- **Reviewer:** `claude-opus-4-7` — reviewing requires more intelligence than implementing. Always specify this model explicitly when spawning a review agent.
- **Implementer (Sonnet supervisor):** `claude-sonnet-4-6`
- **Implementer (Haiku worker):** `claude-haiku-4-5-20251001`

When invoking review from a script or Agent tool call, pass `--model claude-opus-4-7` explicitly. Do not let it default.

## Context Rule

Always start a new session for code review. Never review at the end of an implementation session. The reviewer must be in the smart zone to catch real issues.

## Standards Push vs Pull

**Implementer phase:** coding standards available via pull (skills in repo). Agent may invoke `/code-standards` if it has a question about a pattern.

**Reviewer phase:** coding standards pushed (included in the review prompt). Reviewer has both the diff and the full code-standards skill in context. This ensures the reviewer checks against the actual rules, not its priors.

## Review Order

1. **Tests first:** are tests testing user-visible behaviour? Are they boundary tests, not seam tests?
2. **Code:** does it follow code-standards? Are modules deep, not shallow?
3. **Integration:** does the full vertical slice actually work end-to-end?
4. **Ratio check:** are there more unit tests on internals than boundary tests? (Anti-pattern — fix it)

## What to Push Back On

- Tests that mock internal collaborators (testing seams, not boundaries)
- Classes with one method (over-abstraction signal)
- More layers than meaningful transformations
- String literals where enums should be
- Any gate (ruff / black / pytest) that didn't pass before commit
