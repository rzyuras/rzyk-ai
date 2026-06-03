---
description: Pause runtime queue/autopilot by writing pause state under .rzyk-ai/ only.
agent: runner
model: opencode-go/kimi-k2.6
---

Use `$ARGUMENTS` as the pause reason.

Run the pause workflow:

!`.opencode/scripts/rzyk pause "$ARGUMENTS"`

Only write ignored runtime state under `.rzyk-ai/`. Do not mutate project repos, branches, PRs, or queue item content beyond pause state unless the user explicitly asks.
