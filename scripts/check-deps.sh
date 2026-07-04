#!/usr/bin/env bash
set -euo pipefail

missing=0

need_cmd() {
  local cmd="$1"
  if ! command -v "$cmd" >/dev/null 2>&1; then
    echo "MISSING: $cmd"
    missing=1
  else
    echo "OK: $cmd"
  fi
}

need_cmd bash
need_cmd xorriso
need_cmd qemu-system-x86_64

if [[ "$missing" -ne 0 ]]; then
  echo "One or more dependencies are missing."
  exit 1
fi

echo "All checked dependencies are installed."
