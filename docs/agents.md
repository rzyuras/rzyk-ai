# Agents

OpenCode discovers agent definitions from `agent/` when this repo is symlinked as the workspace `.opencode` directory.

| Agent | File | Model tier | Authority |
|---|---|---|---|
| planner | `agent/planner.md` | `openai/gpt-5.5` high | `/plan`, `/shape`, route selection; no code edits |
| analyst | `agent/analyst.md` | `opencode-go/deepseek-v4-flash` | Explore and decompose; no code edits |
| runner | `agent/runner.md` | `opencode-go/kimi-k2.6` | Queue/autopilot mechanics; delegates product code |
| general-dev | `agent/general-dev.md` | `opencode-go/kimi-k2.6` | Bounded implementation for small or unknown-stack projects |
| docs-steward | `agent/docs-steward.md` | `opencode-go/deepseek-v4-flash` | Atlas updates; no product code |
| laravel-dev | `agent/laravel-dev.md` | `opencode-go/kimi-k2.6` | Bounded Laravel backend implementation |
| ts-dev | `agent/ts-dev.md` | `opencode-go/kimi-k2.6` | Bounded TypeScript backend/API implementation |
| rn-dev | `agent/rn-dev.md` | `opencode-go/kimi-k2.6` | Bounded React Native implementation |
| general-reviewer | `agent/general-reviewer.md` | `openai/gpt-5.5` high | Read-only unknown-stack/cross-cutting review |
| reviewer-laravel | `agent/reviewer-laravel.md` | `openai/gpt-5.5` high | Read-only Laravel backend review |
| reviewer-ts | `agent/reviewer-ts.md` | `openai/gpt-5.5` high | Read-only TypeScript backend/API review |
| reviewer-rn | `agent/reviewer-rn.md` | `openai/gpt-5.5` high | Read-only mobile review |
| shipper | `agent/shipper.md` | `opencode-go/deepseek-v4-flash` | Shipping readiness and PR text; no product code |
