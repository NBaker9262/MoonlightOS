#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ISO_PATH="$ROOT_DIR/build/output/moonlightos-latest.iso"

if [[ ! -f "$ISO_PATH" ]]; then
  echo "FAIL: expected ISO at $ISO_PATH" >&2
  exit 1
fi

if [[ ! -s "$ISO_PATH" ]]; then
  echo "FAIL: ISO exists but is empty" >&2
  exit 1
fi

echo "PASS: ISO artifact exists and is non-empty"
