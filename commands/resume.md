---
description: Resume queue/autopilot from the first pending, running, or resumable item after blocker checks.
agent: runner
model: opencode-go/kimi-k2.6
---

Use `$ARGUMENTS` as optional resume filters or user override notes.

Start from this workflow prompt:

!`.opencode/scripts/rzyk resume "$ARGUMENTS"`

Check status, pause state, blockers, and Definition of Ready before selecting the first pending, running, or resumable queue item. Do not resume high-risk or blocked work without explicit confirmation.
