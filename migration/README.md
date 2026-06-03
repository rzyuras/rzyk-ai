# Migration Notes

This repo is a clean OpenCode-native successor, not an in-place Claude migration.

It is structured as the symlink target for the workspace `.opencode` directory:

```text
../.opencode -> ../rzyk-ai/
```

Reference inputs:

- `../MIGRATION_PHASE_1_REVERSE_ENGINEERING.md`
- `../MIGRATION_PHASE_2_OPENCODE_ARCHITECTURE.md`
- `../MIGRATION_PHASE_3_INCREMENTAL_ROADMAP.md`
- the old project-specific setup as reference only
- `../rzyk-atlas/` as source of truth

What was intentionally preserved:

- Shape -> execute -> review -> ship.
- Atlas as durable knowledge.
- Narrow role-specific agents.
- Worktree/session discipline as future script mechanics.
- Review findings with `BLOCKER`, `WARNING`, `NIT`.
- Explicit model routing and cost awareness.

What was intentionally not copied:

- Claude-specific settings, tool names, slash-command assumptions, symlink discovery, and hook payloads.
- Long procedural prompts where a script or small workflow prompt is clearer.
- Old path assumptions such as `/Users/radoslav/personal`.
- Secrets, runtime metrics, and global Claude config.
