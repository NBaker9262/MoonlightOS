#!/usr/bin/env sh
set -eu

ROOT_DIR=${ROOT_DIR:-/}
STATE_DIR=${STATE_DIR:-/var/lib/moonlightos}
CONFIG_FILE=${CONFIG_FILE:-/etc/moonlightos/defaults.env}
FIRSTBOOT_FLAG="$STATE_DIR/.firstboot-complete"
CONFIG_HOTKEY_FLAG=${CONFIG_HOTKEY_FLAG:-/run/moonlightos-config-mode}

mkdir -p "$STATE_DIR" /run

if [ -f "$CONFIG_FILE" ]; then
  # shellcheck disable=SC1090
  . "$CONFIG_FILE"
fi

if [ -f "$CONFIG_HOTKEY_FLAG" ]; then
  exec "$ROOT_DIR/init/launch-moonlight.sh" config
fi

if [ ! -f "$FIRSTBOOT_FLAG" ]; then
  exec "$ROOT_DIR/init/launch-moonlight.sh" setup
fi

exec "$ROOT_DIR/init/launch-moonlight.sh" normal
