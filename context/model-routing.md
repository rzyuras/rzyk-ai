# Model Routing

## Default Policy

- Planning/review: `openai/gpt-5.5` with high variant.
- Bounded execution: OpenCode Go models.
- Runner/autopilot mechanics: OpenCode Go, not GPT.
- Broad implementation: split into tighter scopes, not premium sprawl.
- Escalation: record the reason in session notes or ignored runtime state under `.rzyk-ai/`.

## Agent Defaults

| Agent | Default | Reason |
|---|---|---|
| planner | `openai/gpt-5.5` high | daily intake, route selection, shaping judgment |
| analyst | `opencode-go/deepseek-v4-flash` | bounded read/search/decomposition |
| runner | `opencode-go/kimi-k2.6` | queue/autopilot mechanics without GPT spend |
| general-dev | `opencode-go/kimi-k2.6` | bounded implementation in small or unknown-stack projects |
| docs-steward | `opencode-go/deepseek-v4-flash` | atlas updates, index maintenance, notes, decisions |
| laravel-dev | `opencode-go/kimi-k2.6` | Laravel backend execution |
| ts-dev | `opencode-go/kimi-k2.6` | TypeScript backend/API execution |
| rn-dev | `opencode-go/kimi-k2.6` | mobile execution |
| reviewer-laravel | `openai/gpt-5.5` high | final Laravel backend judgment |
| reviewer-ts | `openai/gpt-5.5` high | final TypeScript backend/API judgment |
| reviewer-rn | `openai/gpt-5.5` high | final mobile judgment |
| general-reviewer | `openai/gpt-5.5` high | final judgment for unknown-stack or cross-cutting diffs |
| shipper | `opencode-go/deepseek-v4-flash` | readiness checks and PR text |

## Global Defaults

`opencode.json` uses `openai/gpt-5.5` as the global default because `/plan` is the daily intake command. `small_model` is `opencode-go/deepseek-v4-flash`; command and agent frontmatter route execution and runner mechanics explicitly.

## Escalate When

- Auth, payments, destructive data changes, security, or production deploy risk is involved.
- Cross-project contracts change.
- Atlas docs conflict or the product decision is unclear.
- A cheap reviewer finds a blocker but the correct fix is uncertain.

## Do Not Escalate For

- Mechanical renames.
- Formatting.
- One-file bounded fixes with good tests.
- PR body drafting.
- Routine atlas search.
