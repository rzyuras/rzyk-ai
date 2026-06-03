#!/usr/bin/env bash
set -euo pipefail

payload="${1:-}"
if [ -z "$payload" ] && [ ! -t 0 ]; then
  payload="$(cat || true)"
fi

command_text="$payload"
if command -v jq >/dev/null 2>&1 && printf '%s' "$payload" | jq -e . >/dev/null 2>&1; then
  command_text="$(printf '%s' "$payload" | jq -r '.command // .tool_input.command // .args.command // empty')"
fi

[ -z "${command_text:-}" ] && exit 0

block() {
  printf 'BLOCKED by rzyk-ai destructive-action-guard: %s\nCommand: %s\n' "$1" "$command_text" >&2
  exit 2
}

if [[ "$command_text" =~ git[[:space:]]+reset[[:space:]]+--hard ]]; then
  block "git reset --hard requires explicit human approval outside the agent runtime"
fi

if [[ "$command_text" =~ git[[:space:]]+push.*--force ]] && [[ "$command_text" =~ (main|master) ]]; then
  block "force-push to protected branch"
fi

if [[ "$command_text" =~ rm[[:space:]].*-rf[[:space:]]+(/|~/?|\$HOME/?|/Users/radoslav/?|/Users/radoslav/personal/?)([[:space:]]|$) ]]; then
  block "dangerous rm -rf target"
fi

if [[ "${RZYK_ALLOW_BROAD_STAGE:-0}" != "1" ]] && [[ "$command_text" =~ git[[:space:]]+add[[:space:]]+(-A|--all|\.) ]]; then
  block "broad staging is disabled; stage explicit files"
fi

# Branch switching is allowed per updated AGENTS.md policy.
# if [[ "$command_text" =~ git[[:space:]]+(checkout|switch)[[:space:]]+(main|master) ]]; then
#   block "branch switching to protected branch inside an AI session"
# fi

if [[ "$command_text" =~ (eas[[:space:]]+submit|deploy[[:space:]]+prod|docker[[:space:]]+compose[[:space:]]+down) ]]; then
  block "destructive runtime command requires explicit human approval"
fi

exit 0
