#!/usr/bin/env bash
set -euo pipefail

rzyk_dir() {
  local source="${BASH_SOURCE[0]}"
  local dir
  dir="$(cd -- "$(dirname -- "$source")/../.." && pwd -P)"
  printf '%s\n' "$dir"
}

rzyk_workspace() {
  local dir
  dir="$(rzyk_dir)"
  cd "$dir/.." && pwd -P
}

rzyk_project_repos() {
  local workspace path name
  workspace="$(rzyk_workspace)"

  for path in "$workspace"/*; do
    [ -d "$path" ] || continue
    name="$(basename "$path")"
    case "$name" in
      rzyk-atlas|rzyk-ai|Fotos)
        continue
        ;;
    esac

    if git -C "$path" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
      printf '%s\n' "$name"
    fi
  done
}

rzyk_task_id() {
  local input="${1:-}"
  if [[ "$input" =~ (RZYK-[0-9]+) ]]; then
    printf '%s\n' "${BASH_REMATCH[1]}"
  fi
}

rzyk_heading() {
  printf '\n## %s\n\n' "$1"
}

rzyk_require_workspace() {
  local workspace
  workspace="$(rzyk_workspace)"
  for repo in rzyk-atlas rzyk-ai; do
    if [ ! -d "$workspace/$repo" ]; then
      printf 'Missing expected repo: %s\n' "$workspace/$repo" >&2
      exit 1
    fi
  done
}
