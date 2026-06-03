---
description: Preflight the RZYK OpenCode runtime before long runs.
agent: analyst
model: opencode-go/deepseek-v4-flash
---

Run the runtime doctor from the workspace root:

!`.opencode/scripts/rzyk doctor "$ARGUMENTS"`

Report required failures, warnings, and whether it is safe to start a long `/run-plan` or `/run-queue` session.
