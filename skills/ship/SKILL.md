---
name: ship
description: Use via `/ship` or automatically after implementation and review to prepare readiness evidence, PR text, quality evidence, and atlas updates.
---

# Ship

Follow `workflows/ship.md`. The `/ship` slash command injects the matching workflow prompt and atlas context.

Use `shipper` for readiness and PR text. When `/ship` is invoked or auto-triggered after implementation+review, execute the full workflow. Project repos create a feature branch, stage explicit files only, commit with conventional message, push, and create PR. Manual `/ship` does not merge unless `--merge-on-green` is explicit; `/run-queue` auto mode does merge-on-green by default. Skip execution only if user explicitly says "do not ship" or "draft only". Use scripts for deterministic checks. `rzyk-atlas` and `rzyk-ai` ship default to direct `main` with status/diff checks, safe pull or rebase if needed, and explicit file staging. After product PR merge or successful product ship, immediately run the janitor cleanup gate for clean merged sessions; cleanup is mandatory housekeeping, not optional.
