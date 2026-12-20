#!/usr/bin/env bash
set -euo pipefail

devices=$(tailscale status --json 2>/dev/null | jq -r '
  [(.Self | "\(.HostName) (self) \(.TailscaleIPs[0])")] +
  [.Peer[]? | "\(.HostName) (\(if .Online then "online" else "offline" end)) \(.TailscaleIPs[0])"]
  | .[]
')

[ -z "$devices" ] && { notify-send "Tailscale" "Not connected or no peers found" -t 2000; exit 1; }

choice=$(printf '%s\n' "$devices" | fuzzel --dmenu --prompt "Tailscale 󰖂 ") || exit 0
ip=$(awk '{print $NF}' <<< "$choice")

if [ -n "$ip" ]; then
  printf '%s' "$ip" | wl-copy
  notify-send "Tailscale" "Copied $ip" -t 2000
fi
