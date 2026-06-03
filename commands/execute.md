---
description: Execute an already-written RZYK task brief with clear scope, acceptance criteria, and verification.
agent: planner
---

Use the `execute` skill only for already-written tasks. Treat `$ARGUMENTS` as an implementation brief, approved slice, or RZYK task whose context, acceptance criteria, and verification are already clear.

Start from this atlas-backed workflow prompt:

!`.opencode/scripts/rzyk execute "$ARGUMENTS"`

Route bounded implementation to the right agent: `laravel-dev` for Laravel/PHP, `rn-dev` for React Native/Expo, `ts-dev` for TypeScript backend/API, and `general-dev` when no stack-specific agent clearly applies.

Before non-trivial project edits, prefer an isolated worktree session unless the user explicitly says direct mode or the task is a tiny clean quick-win. Never checkout branches in dirty project repo roots.

If the input is raw intake, unclear, product-heavy, or lacks acceptance criteria, stop and send it to `/plan` or `/shape` instead.

Do not stage, commit, push, or create PRs.
