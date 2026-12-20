-- Monitors — Event Horizon OLED (eDP-1 crisp 1.6x, external 1080p HDMI at native 1.0x)
hl.monitor({
    output = "eDP-1",
    mode = "2880x1800@60.0",
    position = "0x1080",
    scale = 1.6,
    vrr = 0,
})

hl.monitor({
    output = "HDMI-A-1",
    mode = "1920x1080@60.0",
    position = "0x0",
    scale = 1.0,
    vrr = 0,
})

-- Fallback for any USB-C / DisplayPort external monitor plugged in at a desk
hl.monitor({
    output = "",
    mode = "preferred",
    position = "auto-up",
    scale = "auto",
})
