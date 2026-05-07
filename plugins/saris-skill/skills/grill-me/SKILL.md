---
name: grill-me
description: Interview the user relentlessly about a plan or design until reaching a shared design concept, resolving each branch of the decision tree one at a time. Use before any implementation, planning, or PRD creation.
---

# Grill Me

Interview me relentlessly about every aspect of this plan until we reach a shared design concept.

## Rules

- Ask ONE question at a time using the AskUserQuestion tool
- Always include your recommended answer with each question
- Walk down each branch of the design tree, resolving dependencies one by one
- Never ask multiple questions in one message
- If a question can be answered by exploring the codebase, explore it instead of asking

## Design Tree Branches to Cover

1. What does the user need? (inputs, outputs, observable behaviour)
2. Data model (what persists, what's transient, source of truth)
3. Behaviour under edge cases and failure modes
4. API contract (what does each module expose?)
5. Non-functional requirements (performance, scale, security)
6. Boundaries — what is explicitly out of scope?
7. Modules — which files/services are created or modified?

## Stop Criteria (ALL must be true before declaring concept aligned)

- Input/output contract agreed
- Data model decided
- Edge cases resolved
- Module map agreed
- Out-of-scope list confirmed

When all criteria are met: declare "Design concept aligned. Ready for write-prd."
