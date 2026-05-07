#!/bin/bash
# ralph/review.sh — parallel Opus review (fresh session, two independent agents)
# Usage: bash ralph/review.sh
# Run in a NEW terminal session after ralph completes — never at the end of an AFK run.

set -eo pipefail

diff=$(git diff main...HEAD 2>/dev/null || git diff HEAD~5...HEAD)

echo "=== Spawning two Opus reviewers in parallel ==="

# Agent 1: review-protocol (tests, integration, structure)
claude --agent ralph-reviewer \
  --print \
  "Review the following diff for review-protocol compliance — tests first, then integration, then structure:

$diff" &

PID1=$!

# Agent 2: code-standards (types, naming, modules, docstrings)
claude --agent ralph-reviewer \
  --print \
  "Review the following diff for code-standards compliance — types, error handling, naming, module design, enums, immutability, docstrings:

$diff" &

PID2=$!

wait $PID1 $PID2
echo "=== Review complete ==="
