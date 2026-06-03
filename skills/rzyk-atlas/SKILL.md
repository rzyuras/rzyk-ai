---
name: rzyk-atlas
description: Use for creating or updating rzyk-atlas: INDEX, RZYK tasks, shapings, decisions, notes, and architecture memory.
---

# RZYK Atlas

Use `docs-steward` for atlas-only changes.

Atlas layout:

```text
rzyk-atlas/
  README.md
  INDEX.md
  tasks/
  shapings/
  decisions/
  notes/
  architecture/
```

Rules:

- Use `rzyk-atlas/tasks/RZYK-XXX-short-slug.md` for small durable work.
- Use `rzyk-atlas/shapings/RZYK-XXX-short-slug.md` for larger ambiguous work.
- Use `rzyk-atlas/decisions/ADR-XXX-short-slug.md` for decisions that matter later.
- Keep `rzyk-atlas/INDEX.md` lightweight: Active, Later, Done.
- Do not turn tiny throwaway quick-wins into docs unless the user wants memory.
- Do not stage, commit, push, or create PRs unless the active workflow explicitly requests shipping.
