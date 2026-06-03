---
description: Execute ship workflow - readiness checks, commit, push, and PR creation for RZYK tasks.
agent: shipper
---

Use the `ship` skill when helpful. Treat `$ARGUMENTS` as the task ID or release scope.

Start from this atlas-backed workflow prompt:

!`.opencode/scripts/rzyk ship "$ARGUMENTS"`

When invoked, execute the full ship workflow. Project repos create a feature branch, stage explicit files, commit, push, and create PR. `rzyk-atlas` and `rzyk-ai` push direct-to-main after guarded checks. Manual `/ship` does not merge unless `--merge-on-green` is explicit or the context is queue auto mode. Only skip execution if user explicitly says "draft only" or "do not execute". After product PR merge or successful ship, run janitor cleanup immediately.
