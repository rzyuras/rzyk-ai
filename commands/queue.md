---
description: Convert a plan or RZYK task list into an explicit task queue under ignored runtime state.
agent: runner
model: openai/gpt-5.5
variant: high
---

Use `$ARGUMENTS` as a plan, slice list, RZYK IDs, or queue operation request.

Start from this atlas-backed workflow prompt:

!`.opencode/scripts/rzyk queue "$ARGUMENTS"`

`/queue` may create or update `.rzyk-ai/queue.md` when invoked with task IDs, approved plans, or explicit queue operations. Before queueing meaningful work that lacks atlas context, create/update the atlas task doc and `INDEX.md`; do not commit or push from `/queue` unless explicitly requested. It must not touch project repos. Each entry must include scope, repo target, atlas doc path when present, acceptance criteria, verification, blockers, and whether PR automation is allowed.
