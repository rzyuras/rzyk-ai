---
description: Diagnose pasted errors, failing tests, broken screens, API failures, or production symptoms.
agent: planner
---

Use the `debug` skill when helpful. Treat `$ARGUMENTS` as the symptom, failing command, task ID, or affected path.

Start from this atlas-backed workflow prompt:

!`.opencode/scripts/rzyk debug "$ARGUMENTS"`

Reproduce when feasible, isolate root cause, apply the smallest fix if requested by the task, and verify with the narrowest reliable check.
