---
description: Audit .rzyk-ai/queue.md readiness and risk before a long run.
agent: analyst
model: opencode-go/deepseek-v4-flash
---

Use `$ARGUMENTS` as optional queue filters or risk notes.

Start from this read-only workflow prompt:

!`.opencode/scripts/rzyk audit-queue "$ARGUMENTS"`

Do not mutate project repos. Report missing Definition of Ready fields, missing acceptance criteria, missing verification, risk flags, oversized slices, dependency/order issues, likely file conflicts, and high-risk items that should not auto-run.
