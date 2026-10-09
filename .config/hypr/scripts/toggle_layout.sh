#!/usr/bin/env bash
# Toggle between dwindle and scrolling layouts for the CURRENT workspace only

STATE_FILE="/tmp/hypr_layout_state"
touch "$STATE_FILE"

ws=$(hyprctl activeworkspace -j | jq -r '.id')

current=$(grep "^${ws}=" "$STATE_FILE" | cut -d= -f2)
current="${current:-scrolling}"

case "$current" in
    dwindle)   next="scrolling" ;;
    scrolling) next="dwindle"   ;;
    *)         next="dwindle"   ;;
esac

# Update state file
if grep -q "^${ws}=" "$STATE_FILE"; then
    sed -i "s/^${ws}=.*/${ws}=${next}/" "$STATE_FILE"
else
    echo "${ws}=${next}" >> "$STATE_FILE"
fi

# Apply layout for this workspace
hyprctl eval "hl.workspace_rule({ workspace = \"$ws\", layout = \"$next\" })"

# Rebind Super+S based on the new layout
if [ "$next" = "dwindle" ]; then
    hyprctl eval 'hl.bind("SUPER + S", hl.dsp.layout("togglesplit"))'
else
    hyprctl eval 'hl.bind("SUPER + S", hl.dsp.layout("fit active"))'
fi

notify-send "Layout" "Workspace $ws → $next" -t 1500
