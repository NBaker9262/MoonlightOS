#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ISO_PATH="$ROOT_DIR/build/output/moonlightos-latest.iso"

if [[ ! -f "$ISO_PATH" ]]; then
  echo "ISO not found at $ISO_PATH. Run ./scripts/build.sh first." >&2
  exit 1
fi

if ! command -v qemu-system-x86_64 >/dev/null 2>&1; then
  echo "qemu-system-x86_64 is required" >&2
  exit 1
fi

qemu-system-x86_64 \
  -m 2048 \
  -enable-kvm \
  -cpu host \
  -cdrom "$ISO_PATH" \
  -boot d \
  -serial stdio
