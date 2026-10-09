#!/usr/bin/env bash
# Debug: dump everything so we can see the real state
ws_json=$(hyprctl activeworkspace -j)
option=$(hyprctl getoption general:layout -j)
state_file=$(cat /tmp/hypr_layout_state 2>/dev/null)

echo "activeworkspace: $ws_json | option: $option | state_file: $state_file" | wl-copy
