---
description: Daily intake for raw ideas or RZYK IDs; classify quick-win, shape, debug, refactor, or execution-ready slices.
agent: planner
model: openai/gpt-5.5
variant: high
---

Use `$ARGUMENTS` as raw intake: a RZYK ID, pasted idea, bug symptom, refactor request, or mixed list.

Start from this atlas-backed workflow prompt:

!`.opencode/scripts/rzyk plan "$ARGUMENTS"`

Return either a quick-win execution brief, a debug/refactor route, a `/shape` recommendation, or small execution-ready slices. For clear quick-wins, hand off to execution immediately unless the user asks for plan-only output. When the intake becomes a durable actionable RZYK task, create/update the atlas task doc and update `INDEX.md`; do not commit or push from `/plan` unless explicitly requested. Do not write product code inside the planning step.
