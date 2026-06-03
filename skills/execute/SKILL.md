---
name: execute
description: Use via `/execute` only after a RZYK task has a written brief with clear context, acceptance criteria, and verification commands.
---

# Execute

Follow `workflows/execute.md`. The `/execute` slash command injects the matching workflow prompt and atlas context.

Use `analyst` only when small decomposition is needed. Use `general-dev`, `laravel-dev`, `ts-dev`, and `rn-dev` for bounded implementation. Keep execution cheap by default.

Before non-trivial project edits, prefer an isolated worktree registered in `.rzyk-ai/sessions.json` unless the user explicitly says direct mode or the task is a tiny clean quick-win. Never checkout branches in dirty project repo roots. `rzyk-atlas` and `rzyk-ai` direct changes default to guarded direct mode.

If the request is raw intake, ambiguous, product-heavy, or missing acceptance criteria, route to `/plan` or `/shape` instead.
