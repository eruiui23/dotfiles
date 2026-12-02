#!/usr/bin/env bash
set -euo pipefail

# Save a manual herdr-resurrect snapshot that autosave (on-event.js) will never overwrite.
SOCK="$HOME/.config/herdr/herdr.sock"
STATE_DIR="$HOME/.local/state/herdr/plugins/ntindle.herdr-resurrect"
SESSION_DIR="$STATE_DIR/sessions/default"
MANUAL_SNAP="$SESSION_DIR/manual-last.json"

PLUGIN_CHECKOUT=$(find "$HOME/.config/herdr/plugins/github-installations" \
  -maxdepth 3 -type d -name "checkout" -path "*ntindle.herdr-resurrect*" 2>/dev/null | head -n 1)

[ -n "$PLUGIN_CHECKOUT" ] || exit 1
[ -f "$PLUGIN_CHECKOUT/bin/save.js" ] || exit 1

NODE_BIN=$(command -v node || true)
if [ -z "$NODE_BIN" ] && [ -d "$HOME/.nvm/versions/node" ]; then
  NODE_BIN=$(find "$HOME/.nvm/versions/node" -maxdepth 3 -type f -name "node" 2>/dev/null | sort -V | tail -n 1 || true)
fi
[ -n "$NODE_BIN" ] || exit 1

export HERDR_BIN_PATH="$HOME/.local/bin/herdr"
export HERDR_SOCKET_PATH="$SOCK"
export HERDR_PLUGIN_ROOT="$PLUGIN_CHECKOUT"
export HERDR_PLUGIN_STATE_DIR="$STATE_DIR"
export HERDR_PLUGIN_CONFIG_DIR="$HOME/.config/herdr/plugins/config/ntindle.herdr-resurrect"

"$NODE_BIN" "$PLUGIN_CHECKOUT/bin/save.js"

if [ -f "$SESSION_DIR/last.json" ]; then
  cp -f "$SESSION_DIR/last.json" "$MANUAL_SNAP"
fi
