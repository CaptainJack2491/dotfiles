-- Environment variables
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "wayland")
hl.env("QT_QPA_PLATFORM", "wayland")
hl.env("QT_SCALE_FACTOR_ROUNDING_POLICY", "PassThrough")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")

-- Autostart (exec-once)
hl.on("hyprland.start", function()
    hl.exec_cmd("wl-clipboard-history -t")
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")
    hl.exec_cmd("/usr/lib/polkit-kde-authentication-agent-1")
    hl.exec_cmd("waypaper --restore")
    hl.exec_cmd("nice -n 19 waybar")
    hl.exec_cmd("qutebrowser --no-window")
    hl.exec_cmd("blueman-applet")
    hl.exec_cmd("swaync")
end)

-- Input
hl.config({
    input = {
        kb_layout  = "gb",
        follow_mouse = 1,
        sensitivity = 0.0,
        touchpad = {
            disable_while_typing = true,
            natural_scroll = true,
        },
        kb_options = "ctrl:nocaps",
    },
})

-- Device-specific settings
hl.device({
    name = "lenovo-pro-bluetooth-mouse",
    sensitivity = -0.8, -- Change this value between -1.0 and 1.0 to adjust your mouse sensitivity
})

-- Gestures
hl.gesture({
    fingers   = 3,
    direction = "horizontal",
    action    = "workspace",
})
hl.gesture({
    fingers   = 3,
    direction = "down",
    action    = "special",
    mod       = "SUPER",
    scale     = 1.5,
})
hl.gesture({
    fingers   = 3,
    direction = "up",
    action    = "fullscreen",
    mod       = "SUPER",
    scale     = 1.5,
})

-- General
hl.config({
    general = {
        gaps_in        = 5,
        gaps_out       = 10,
        border_size    = 0,
        layout         = "scrolling",
    },
})

-- Decoration
hl.config({
    decoration = {
        rounding       = 3,
        active_opacity = 0.99,
        inactive_opacity = 0.95,
        shadow = {
            enabled = false,
        },
        blur = {
            enabled          = false,
            size             = 6,
            passes           = 2,
            new_optimizations = true,
            xray             = false,
        },
    },
})

-- Animation curves (beziers)
hl.curve("overshot",  { type = "bezier", points = { {0.25, 1.25}, {0.5, 1.0} } })
hl.curve("smoothIn",  { type = "bezier", points = { {0.42, 0},    {0.58, 1} } })
hl.curve("smoothOut", { type = "bezier", points = { {0.33, 1},    {0.68, 1} } })
hl.curve("soft",      { type = "bezier", points = { {0.25, 0.1},  {0.25, 1} } })

-- Animation definitions
hl.animation({ leaf = "windows",       enabled = true,  speed = 5,     bezier = "overshot",  style = "slideleft" })
hl.animation({ leaf = "windowsOut",    enabled = true,  speed = 4,     bezier = "smoothOut", style = "slideright" })
hl.animation({ leaf = "windowsMove",   enabled = true,  speed = 4,     bezier = "smoothIn" })
hl.animation({ leaf = "border",        enabled = true,  speed = 8,     bezier = "smoothIn" })
hl.animation({ leaf = "fade",          enabled = true,  speed = 8,     bezier = "soft" })
hl.animation({ leaf = "fadeDim",       enabled = true,  speed = 8,     bezier = "soft" })
hl.animation({ leaf = "workspaces",    enabled = true,  speed = 6,     bezier = "smoothOut", style = "slide" })
hl.animation({ leaf = "global",        enabled = true,  speed = 0.85,  bezier = "default" })
hl.config({
    animations = {
        enabled = true,
    },
})

-- Dwindle (preserved for compat with some dispatchers)
hl.config({
    dwindle = {
        preserve_split = true,
    },
})

-- Scrolling layout
hl.config({
    scrolling = {
        column_width            = 0.75,
        fullscreen_on_one_column = true,
        focus_fit_method        = 0,
        direction               = "left",
    },
})

-- Debug
hl.config({
    debug = {
        overlay = false,
    },
})
