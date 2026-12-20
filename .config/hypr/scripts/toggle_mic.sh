#!/usr/bin/env bash
set -euo pipefail

pactl set-source-mute @DEFAULT_SOURCE@ toggle

DEVICE="platform::micmute"
if [ -d "/sys/class/leds/$DEVICE" ]; then
  if pactl get-source-mute @DEFAULT_SOURCE@ | grep -q "yes"; then
    brightnessctl -d "$DEVICE" set 1 >/dev/null 2>&1 || true
  else
    brightnessctl -d "$DEVICE" set 0 >/dev/null 2>&1 || true
  fi
fi
