#!/usr/bin/env bash
# Toggle computer use (agent write access) for the OpenCode hypruse MCP server.
#
# Flips HYPRUSE_READONLY in opencode.json. OpenCode watches its config and
# reconnects the MCP server on save, so the change takes effect within a second
# or two -- no restart needed.
#
#   HYPRUSE_READONLY=1  ->  agent can look, not touch
#   HYPRUSE_READONLY=0  ->  agent gets the real pointer and keyboard
#
# Bound to SUPER + SHIFT + C in ~/.config/hypr/keybinds.lua.

set -euo pipefail

CONFIG="${XDG_CONFIG_HOME:-$HOME/.config}/opencode/opencode.json"

if [[ ! -f "$CONFIG" ]]; then
  notify-send -u critical -a "computer use" "Computer use" "No config at $CONFIG"
  exit 1
fi

if grep -q '"HYPRUSE_READONLY": "1"' "$CONFIG"; then
  sed -i 's/"HYPRUSE_READONLY": "1"/"HYPRUSE_READONLY": "0"/' "$CONFIG"
  state="WRITE"
  detail="click, type and launch enabled"
elif grep -q '"HYPRUSE_READONLY": "0"' "$CONFIG"; then
  sed -i 's/"HYPRUSE_READONLY": "0"/"HYPRUSE_READONLY": "1"/' "$CONFIG"
  state="READ-ONLY"
  detail="observation only"
else
  notify-send -u critical -a "computer use" "Computer use" \
    "HYPRUSE_READONLY not found in opencode.json"
  exit 1
fi

# The swap above cannot break the JSON, but fail loudly if it ever does.
if ! jq empty "$CONFIG" 2>/dev/null; then
  notify-send -u critical -a "computer use" "Computer use" "$CONFIG is not valid JSON"
  exit 1
fi

notify-send -a "computer use" "Computer use: $state" "$detail · SUPER+SHIFT+C to toggle"
echo "computer use: $state"
