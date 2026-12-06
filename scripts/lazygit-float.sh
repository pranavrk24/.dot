#!/usr/bin/env bash
set -euo pipefail

# Get the PID of the focused window
pid=$(niri msg -j focused-window | jq -r '.pid // empty')

# Try to get its cwd
if [[ -n "$pid" && -d "/proc/$pid/cwd" ]]; then
  cwd=$(readlink "/proc/$pid/cwd")
else
  cwd="$HOME"
fi

# Launch your terminal floating with lazygit
# Change "ghostty" to whatever terminal you use
exec ghostty --working-directory="$cwd" -e lazygit
