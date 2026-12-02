#!/usr/bin/env bash
set -euo pipefail

# Restore herdr-resurrect programs from the user's manual snapshot (manual-last.json).
# Usage:
#   herdr-auto-restore.sh        # boot mode: wait for herdr server & settle, then rehydrate
#   herdr-auto-restore.sh --now  # immediate mode (for manual prefix+ctrl+r keybinding)
MODE="${1:-boot}"

SOCK="$HOME/.config/herdr/herdr.sock"
STATE_DIR="$HOME/.local/state/herdr/plugins/ntindle.herdr-resurrect"
SESSION_DIR="$STATE_DIR/sessions/default"
MANUAL_SNAP="$SESSION_DIR/manual-last.json"
FALLBACK_SNAP="$SESSION_DIR/last.json"

PLUGIN_CHECKOUT=$(find "$HOME/.config/herdr/plugins/github-installations" \
  -maxdepth 3 -type d -name "checkout" -path "*ntindle.herdr-resurrect*" 2>/dev/null | head -n 1)

[ -n "$PLUGIN_CHECKOUT" ] || exit 0
[ -f "$PLUGIN_CHECKOUT/bin/restore.js" ] || exit 0

NODE_BIN=$(command -v node || true)
if [ -z "$NODE_BIN" ] && [ -d "$HOME/.nvm/versions/node" ]; then
  NODE_BIN=$(find "$HOME/.nvm/versions/node" -maxdepth 3 -type f -name "node" 2>/dev/null | sort -V | tail -n 1 || true)
fi
[ -n "$NODE_BIN" ] || exit 0

if [ "$MODE" != "--now" ]; then
  # Tunggu hingga herdr server benar-benar merespons API (maks 30 detik)
  READY=0
  for _ in $(seq 1 150); do
    if "$HOME/.local/bin/herdr" api snapshot >/dev/null 2>&1; then
      READY=1
      break
    fi
    sleep 0.2
  done
  [ "$READY" -eq 1 ] || exit 0

  # Beri waktu persist.restore & zsh startup di pane selesai sebelum rehydrate
  sleep 3
fi

SNAP_FILE=""
if [ -f "$MANUAL_SNAP" ]; then
  SNAP_FILE="$MANUAL_SNAP"
elif [ -f "$FALLBACK_SNAP" ]; then
  SNAP_FILE="$FALLBACK_SNAP"
else
  exit 0
fi

export HERDR_BIN_PATH="$HOME/.local/bin/herdr"
export HERDR_SOCKET_PATH="$SOCK"
export HERDR_PLUGIN_ROOT="$PLUGIN_CHECKOUT"
export HERDR_PLUGIN_STATE_DIR="$STATE_DIR"
export HERDR_PLUGIN_CONFIG_DIR="$HOME/.config/herdr/plugins/config/ntindle.herdr-resurrect"

"$NODE_BIN" "$PLUGIN_CHECKOUT/bin/restore.js" --rehydrate --file "$SNAP_FILE" >/dev/null 2>&1 || true
