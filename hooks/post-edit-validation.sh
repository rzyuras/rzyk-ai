#!/usr/bin/env bash
set -euo pipefail

mode="${1:-detect}"
repo="${2:-$(pwd)}"

note() { printf '%s\n' "$*"; }

run_if_available() {
  local dir="$1"
  shift
  if [ -d "$dir" ]; then
    note "==> ($dir) $*"
    (cd "$dir" && "$@")
  fi
}

case "$mode" in
  backend)
    run_if_available "$repo" composer lint
    ;;
  mobile)
    run_if_available "$repo" npm run typecheck
    ;;
  detect|*)
    if [ -f "$repo/composer.json" ]; then
      run_if_available "$repo" composer lint
    elif [ -f "$repo/package.json" ]; then
      run_if_available "$repo" npm run typecheck
    else
      note "No known validation target at $repo"
    fi
    ;;
esac
