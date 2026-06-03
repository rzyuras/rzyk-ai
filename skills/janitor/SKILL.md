---
name: janitor
description: Use via `/janitor` or automatically after product PR merge/successful ship to clean worktrees, queue entries, sessions, and runtime state.
---

# Janitor

Follow `workflows/janitor.md`. Use the `janitor` agent.

This cleanup is a required post-merge/post-ship gate for product work, not an optional suggestion. It must remove only verified safe worktrees/runtime state and must block with evidence if cleanup is unsafe.
