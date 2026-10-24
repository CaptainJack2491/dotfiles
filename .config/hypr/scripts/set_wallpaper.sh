#!/usr/bin/env bash
# Set the wallpaper through hyprpaper's IPC.
#
# hyprpaper 0.8 dropped preload/unload/listloaded — only `wallpaper` and
# `listactive` remain. Nothing here writes to a tracked config file.

set -euo pipefail

if [ $# -lt 1 ]; then
    echo "usage: $(basename "$0") /path/to/wallpaper" >&2
    exit 1
fi

if [ ! -f "$1" ]; then
    echo "not a file: $1" >&2
    exit 1
fi

wallpaper=$(realpath "$1")

if ! hyprctl hyprpaper listactive >/dev/null 2>&1; then
    if ! systemctl --user start hyprpaper >/dev/null 2>&1; then
        hyprpaper >/dev/null 2>&1 &
    fi
    for _ in $(seq 30); do
        hyprctl hyprpaper listactive >/dev/null 2>&1 && break
        sleep 0.1
    done
fi

hyprctl hyprpaper wallpaper ",$wallpaper,fill" >/dev/null
