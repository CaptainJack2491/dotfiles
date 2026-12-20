#!/usr/bin/env bash
# toggle_caffeine.sh — "keep the machine awake" toggle.
# Blocks idle lock/dim/suspend (hypridle) and lid-switch suspend via systemd-inhibit.

set -euo pipefail

pidfile="${XDG_RUNTIME_DIR:-/tmp}/caffeine-inhibit.pid"

if [ -f "$pidfile" ] && kill -0 "$(cat "$pidfile" 2>/dev/null)" 2>/dev/null; then
  kill "$(cat "$pidfile")" 2>/dev/null || true
  rm -f "$pidfile"
  systemctl --user start hypridle.service 2>/dev/null || true
  notify-send -u low -t 2000 "Caffeine" "Off — idle dim, lock, and suspend restored"
else
  rm -f "$pidfile"
  systemctl --user stop hypridle.service 2>/dev/null || true
  systemd-inhibit --what=sleep:handle-lid-switch --who=caffeine --mode=block \
    --why="Caffeine toggle" sleep infinity >/dev/null 2>&1 &
  echo "$!" > "$pidfile"
  notify-send -u low -t 2500 "Caffeine" "On — screen stays awake, lid suspend blocked"
fi
