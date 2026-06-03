#!/usr/bin/env bash
set -euo pipefail

task_id="${1:-}"
script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
workspace="$(cd "$script_dir/../.." && pwd)"
atlas="$workspace/rzyk-atlas"

if [ ! -d "$atlas" ]; then
  printf 'Atlas repo not found at %s\n' "$atlas" >&2
  exit 1
fi

printf 'Atlas: %s\n' "$atlas"
if git -C "$atlas" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  git -C "$atlas" status --short
else
  printf 'Atlas is not a git repo; skipping git status.\n'
fi

if [ -n "$task_id" ]; then
  printf '\nTask references for %s:\n' "$task_id"
  if command -v rg >/dev/null 2>&1; then
    (cd "$atlas" && rg -n "$task_id" README.md INDEX.md tasks shapings decisions notes architecture 2>/dev/null || true)
  else
    (cd "$atlas" && grep -R -n "$task_id" README.md INDEX.md tasks shapings decisions notes architecture 2>/dev/null || true)
  fi
fi
