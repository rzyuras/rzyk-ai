# Connectivity

This runtime is provider-agnostic. Configure OpenCode with the accounts available on this machine, then update `opencode.json` model IDs if needed.

This repo should be mounted into the workspace as:

```text
/Users/radoslav/personal/.opencode -> /Users/radoslav/personal/rzyk-ai
```

Run `opencode` from `/Users/radoslav/personal`, not from individual project repos unless you intentionally want a narrower working directory.

## ChatGPT Plus/Pro OAuth

Use this path when you want OpenCode to route through your ChatGPT subscription instead of per-token API billing.

General flow:

```bash
opencode auth login openai
opencode
```

Then verify available models with the OpenCode model/auth commands supported by your installed version. If model IDs differ from this repo, update `opencode.json` and restart OpenCode.

Suggested routing:

- `openai/gpt-5.5` for `planner`, `general-reviewer`, `reviewer-laravel`, `reviewer-ts`, `reviewer-rn`.
- Cheap OpenAI/OpenCode Go model for `analyst`, `general-dev`, `docs-steward`, `laravel-dev`, `ts-dev`, `rn-dev`, `shipper`.

## OpenCode Go

Use OpenCode Go or another bundled low-cost provider as the cheap execution tier when available.

General flow:

```bash
opencode auth login
opencode
```

Then set the cheap agent models in `agent/analyst.md`, `agent/general-dev.md`, `agent/docs-steward.md`, `agent/laravel-dev.md`, `agent/ts-dev.md`, `agent/rn-dev.md`, and `agent/shipper.md` to the provider/model IDs shown by your OpenCode installation.

## Optional API Providers

If using API keys, export them in your shell profile or a local environment manager. Do not commit secrets.

Examples:

```bash
export OPENAI_API_KEY=...
export ANTHROPIC_API_KEY=...
```

Provider IDs are intentionally centralized in `opencode.json` and agent frontmatter so routing can be inspected and changed from the terminal.

## Restart Requirement

OpenCode loads config, agents, skills, and plugins at startup. Restart OpenCode after changing any runtime file.
