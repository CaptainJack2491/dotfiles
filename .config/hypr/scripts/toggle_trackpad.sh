#!/bin/sh

# Detect touchpad devices from hyprctl or fallback to default
TOUCHPAD_DEVICES=$(hyprctl devices -j 2>/dev/null | jq -r '.mice[] | select(.name | test("touchpad"; "i")) | .name' 2>/dev/null)
if [ -z "$TOUCHPAD_DEVICES" ]; then
  TOUCHPAD_DEVICES="asue1214:00-04f3:328b-touchpad"
fi

if [ -z "$XDG_RUNTIME_DIR" ]; then
  export XDG_RUNTIME_DIR="/run/user/$(id -u)"
fi

export STATUS_FILE="$XDG_RUNTIME_DIR/touchpad.status"

set_touchpad_state() {
  state="$1" # "true" or "false"
  for dev in $TOUCHPAD_DEVICES; do
    hyprctl eval "hl.device({ name = '$dev', enabled = $state })" 2>/dev/null || \
      hyprctl keyword "device[$dev]:enabled" "$state" -r 2>/dev/null
  done
}

enable_touchpad() {
  printf "true" >"$STATUS_FILE"
  notify-send -u low -t 2000 -i input-touchpad "Touchpad" "Enabled"
  set_touchpad_state "true"
}

disable_touchpad() {
  printf "false" >"$STATUS_FILE"
  notify-send -u low -t 2000 -i input-touchpad "Touchpad" "Disabled"
  set_touchpad_state "false"
}

if [ ! -f "$STATUS_FILE" ]; then
  # Touchpad is enabled by default on boot; first toggle disables it
  disable_touchpad
else
  if [ "$(cat "$STATUS_FILE")" = "true" ]; then
    disable_touchpad
  else
    enable_touchpad
  fi
fi

