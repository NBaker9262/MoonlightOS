#!/usr/bin/env sh
set -eu

MODE=${1:-normal}
CONFIG_FILE=${CONFIG_FILE:-/etc/moonlightos/defaults.env}
STATE_DIR=${STATE_DIR:-/var/lib/moonlightos}
LOG_DIR=${LOG_DIR:-/var/log/moonlightos}

mkdir -p "$STATE_DIR" "$LOG_DIR"

if [ -f "$CONFIG_FILE" ]; then
  # shellcheck disable=SC1090
  . "$CONFIG_FILE"
fi

launch_config_mode() {
  echo "Entering configuration interface" > "$LOG_DIR/config-mode.log"
  exec /usr/bin/moonlightos-config-ui
}

launch_setup_mode() {
  echo "Entering first boot setup wizard" > "$LOG_DIR/setup-mode.log"
  exec /usr/bin/moonlightos-setup-wizard
}

launch_stream_mode() {
  retries=0
  max_retries=${LAUNCH_RETRY_MAX:-3}
  delay=${LAUNCH_RETRY_DELAY_SEC:-2}

  while [ "$retries" -lt "$max_retries" ]; do
    retries=$((retries + 1))
    echo "Moonlight launch attempt ${retries}/${max_retries}" >> "$LOG_DIR/moonlight-launch.log"

    if [ "${GRAPHICS_BACKEND:-gamescope}" = "gamescope" ]; then
      /usr/bin/gamescope --fullscreen -- "$MOONLIGHT_BIN" stream "${MOONLIGHT_HOST:-}"
    else
      "$MOONLIGHT_BIN" stream "${MOONLIGHT_HOST:-}"
    fi

    sleep "$delay"
  done

  echo "Moonlight failed after ${max_retries} attempts, entering recovery" >> "$LOG_DIR/moonlight-launch.log"
  exec /usr/bin/moonlightos-recovery-entry
}

case "$MODE" in
  config)
    launch_config_mode
    ;;
  setup)
    launch_setup_mode
    ;;
  normal)
    launch_stream_mode
    ;;
  *)
    echo "Unknown mode: $MODE" >&2
    exit 1
    ;;
esac
