#!/usr/bin/env bash
set -euo pipefail

TERM_CMD="ghostty"
command -v ghostty >/dev/null 2>&1 || TERM_CMD="kitty"

if ! tmux has-session -t notes 2>/dev/null; then
  tmux new-session -d -s notes -c "$HOME/vimwiki"
  tmux send-keys -t notes 'nvim' Enter
fi

# Check if a Hyprland window titled "notes" already exists
if hyprctl clients -j | jq -e '.[] | select(.title == "notes")' >/dev/null 2>&1; then
  hyprctl eval 'hl.dispatch(hl.dsp.workspace.toggle_special("special"))' >/dev/null
else
  if [ "$TERM_CMD" = "ghostty" ]; then
    ghostty --title=notes -e tmux attach-session -t notes &
  else
    kitty --title=notes -e tmux attach-session -t notes &
  fi
fi
