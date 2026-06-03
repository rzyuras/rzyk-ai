# rzyk-ai

OpenCode-native AI development runtime for personal projects.

This repo is intended to be symlinked as `/Users/radoslav/personal/.opencode`. The durable project memory lives next to it in `/Users/radoslav/personal/rzyk-atlas`.

## Purpose

- Plan raw ideas into small `RZYK-XXX` tasks when durability is useful.
- Execute quick-wins without turning personal projects into heavy process.
- Shape ambiguous work before coding.
- Review diffs before shipping meaningful changes.
- Keep durable knowledge in `rzyk-atlas/`, not chat history.

## Layout

```text
/Users/radoslav/personal/
  .opencode -> rzyk-ai/
  .rzyk-ai/                 # ignored runtime state
  rzyk-atlas/                    # durable personal memory
  rzyk-ai/                  # this OpenCode runtime
    opencode.json
    AGENTS.md
    agent/
    commands/
    context/
    hooks/
    scripts/
    skills/
    templates/
    workflows/
```

## Atlas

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

Use `rzyk-atlas/tasks/` for small durable work, `rzyk-atlas/shapings/` for larger ambiguous work, and `rzyk-atlas/INDEX.md` as a lightweight map. Tiny quick-wins can skip atlas docs.

## Quick Start

```bash
cd /Users/radoslav/personal
ln -s rzyk-ai .opencode
.opencode/scripts/rzyk check
opencode
```

If `.opencode` already exists, inspect it before replacing it.

After changing `opencode.json`, agents, skills, commands, or plugins, quit and restart OpenCode. Config is loaded at startup.

## Daily Workflow

```text
/plan RZYK-001 or raw idea
/shape RZYK-001
/execute RZYK-001
/review RZYK-001
/ship RZYK-001
```

Queue/autopilot commands remain available when work is split into slices:

```text
/queue RZYK-001 slices
/audit-queue
/autopilot-dry-run
/run-slice RZYK-001-slice-a
/run-plan RZYK-001
/run-queue
/status
/pause
/resume
/janitor
```

Terminal fallback:

```bash
.opencode/scripts/rzyk plan RZYK-001
.opencode/scripts/rzyk context RZYK-001
.opencode/scripts/rzyk execute RZYK-001
.opencode/scripts/rzyk review RZYK-001
.opencode/scripts/rzyk ship RZYK-001
.opencode/scripts/rzyk gate all
```

## Model Policy

- `planner` and reviewers use `openai/gpt-5.5` by default.
- Bounded implementation and mechanics use cheaper OpenCode Go models.
- Escalate to GPT-5.5 for ambiguous planning, architecture, cross-project contracts, and final judgment.

## Safety

- Stage explicit files only.
- Avoid force-pushes and destructive shell commands.
- Do not write secrets to prompts, docs, commits, logs, or PRs.
- Stop on auth, payments, destructive data, production, CI, conflict, or review blocker risk.
