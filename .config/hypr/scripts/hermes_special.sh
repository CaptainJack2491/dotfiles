#!/usr/bin/env bash

# Toggle Hermes Agent scratchpad on special:hermes
# If no window exists there yet, launches one first

if hyprctl clients -j | jq -e 'map(select(.workspace.name == "special:hermes")) | length > 0' > /dev/null 2>&1; then
    hyprctl dispatch togglespecialworkspace hermes
else
    kitty --title hermes-agent -e tmux new-session -A -s hermes /home/jayrup/dotfiles/.local/bin/hermes chat --tui &
    # Wait for the window to appear then toggle
    sleep 0.3
    hyprctl dispatch togglespecialworkspace hermes
fi