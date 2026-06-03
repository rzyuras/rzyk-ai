---
description: Show queue/run status and the next safe OpenCode action.
agent: runner
model: opencode-go/kimi-k2.6
---

Use `$ARGUMENTS` as an optional queue, task, or run filter.

Start from this deterministic status prompt:

!`.opencode/scripts/rzyk status "$ARGUMENTS"`

Summarize current queue state, latest runs, blockers, and the next safe command.
