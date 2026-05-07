---
name: session-hygiene
description: Smart zone / dumb zone rules, compact vs clear tradeoffs, doc rot prevention, and sub-agent drip protocol. Pull at the start of any code review session or before documentation cleanup.
---

# Session Hygiene

## Smart Zone / Dumb Zone (Dex Hy, Human Layer)

LLM attention relationships degrade after ~100k tokens. Every token added increases attention pairs quadratically. Beyond ~100k tokens = dumb zone: mistakes, poor decisions, loops. This is why: stop at 80k tokens, commit, clear, start fresh.

Never try to extend the smart zone by going "just a bit further". The degradation is real.

## Why Compact Creates Sediment

Compacting squeezes prior session into a summary. That summary is always imperfect. Repeated compacts compound the imperfection — each summary loses nuance, introduces drift. Sessions built on compacted context produce worse decisions over time.

Clear is always correct. Compact is always a compromise.

## Review Must Happen in a Fresh Context

A reviewer that runs at the end of a long implementation session is in the dumb zone. It will miss things. It will rationalise rather than critique.

Rule: always start a new session for code review. The reviewer in the smart zone is more capable than the implementation agent in the dumb zone.

## Doc Rot Prevention

Old PRDs, old specs, and completed design documents left in the repo become liabilities. Claude will find them, treat them as authoritative, and make decisions based on stale data.

Protocol:
- PRD: close/delete when all derived issues are closed
- Design docs: move to an archived folder or delete after shipping
- Never leave a "TODO: remove this" doc — remove it immediately when done

## Sub-agent Drip (reminder)

Sub-agents get isolated child context only. When a sub-agent completes its task, it drips ONE paragraph back to the parent — never its full output. The parent agent summarises the key finding and continues. This keeps the parent in the smart zone.
