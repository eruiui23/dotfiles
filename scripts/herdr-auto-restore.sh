#!/usr/bin/env bash
set -euo pipefail

# Trigger herdr-resurrect's boot auto-restore once the herdr server socket is ready.
SOCK="$HOME/.config/herdr/herdr.sock"

PLUGIN_CHECKOUT=$(find "$HOME/.config/herdr/plugins/github-installations" \
  -maxdepth 3 -type d -name "checkout" -path "*ntindle.herdr-resurrect*" 2>/dev/null | head -n 1)

[ -n "$PLUGIN_CHECKOUT" ] || exit 0
[ -f "$PLUGIN_CHECKOUT/bin/on-event.js" ] || exit 0

NODE_BIN=$(command -v node || true)
if [ -z "$NODE_BIN" ] && [ -d "$HOME/.nvm/versions/node" ]; then
  NODE_BIN=$(find "$HOME/.nvm/versions/node" -maxdepth 3 -type f -name "node" 2>/dev/null | sort -V | tail -n 1 || true)
fi
[ -n "$NODE_BIN" ] || exit 0

# Tunggu socket herdr siap menerima koneksi (maks ~5 detik)
for _ in $(seq 1 50); do
  if [ -S "$SOCK" ] && "$HOME/.local/bin/herdr" api snapshot >/dev/null 2>&1; then
    break
  fi
  sleep 0.1
done

[ -S "$SOCK" ] || exit 0

export HERDR_BIN_PATH="$HOME/.local/bin/herdr"
export HERDR_SOCKET_PATH="$SOCK"
export HERDR_PLUGIN_ROOT="$PLUGIN_CHECKOUT"
export HERDR_PLUGIN_STATE_DIR="$HOME/.local/state/herdr/plugins/ntindle.herdr-resurrect"
export HERDR_PLUGIN_CONFIG_DIR="$HOME/.config/herdr/plugins/config/ntindle.herdr-resurrect"

"$NODE_BIN" "$PLUGIN_CHECKOUT/bin/on-event.js" >/dev/null 2>&1 || true
