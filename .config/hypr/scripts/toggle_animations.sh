#!/usr/bin/env bash
# Toggle animations + transparency for gaming.
# Hyprland 0.55+ (Lua config) has no `hyprctl keyword`; runtime changes go
# through `hyprctl eval`, and a plain reload restores the on-disk config.

set -euo pipefail

enabled=$(hyprctl getoption animations:enabled -j | jq -r '.bool')

if [ "$enabled" = "true" ]; then
    hyprctl eval 'hl.config({
        animations = { enabled = false },
        decoration = {
            active_opacity   = 1.0,
            inactive_opacity = 1.0,
            dim_inactive     = false,
            shadow           = { enabled = false },
            blur             = { enabled = false },
        },
    })' >/dev/null

    notify-send -u low -t 1500 "Animations" "Disabled (game mode)"
else
    # Reload the Lua config to restore animations, opacity, dimming, etc.
    hyprctl reload >/dev/null
    notify-send -u low -t 1500 "Animations" "Enabled"
fi
