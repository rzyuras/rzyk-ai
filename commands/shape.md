---
description: Shape ambiguous RZYK work with atlas context before coding.
agent: planner
model: openai/gpt-5.5
variant: high
---

Use the `shape` skill when helpful. Treat `$ARGUMENTS` as the task ID or free-form product/architecture brief.

Start from this atlas-backed workflow prompt:

!`.opencode/scripts/rzyk shape "$ARGUMENTS"`

Return a concise shape with requirements, options, selected slice, acceptance criteria, verification, and any atlas updates needed.
