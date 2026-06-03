---
name: atlas
description: Use for creating or updating the personal atlas: INDEX, RZYK tasks, shapings, decisions, notes, and architecture memory.
---

# Atlas

Use `docs-steward` for atlas-only changes.

Atlas layout:

```text
atlas/
  README.md
  INDEX.md
  tasks/
  shapings/
  decisions/
  notes/
  architecture/
```

Rules:

- Use `atlas/tasks/RZYK-XXX-short-slug.md` for small durable work.
- Use `atlas/shapings/RZYK-XXX-short-slug.md` for larger ambiguous work.
- Use `atlas/decisions/ADR-XXX-short-slug.md` for decisions that matter later.
- Keep `atlas/INDEX.md` lightweight: Active, Later, Done.
- Do not turn tiny throwaway quick-wins into docs unless the user wants memory.
- Do not stage, commit, push, or create PRs unless the active workflow explicitly requests shipping.
