-- Environment variables
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "wayland")
hl.env("QT_QPA_PLATFORM", "wayland")
hl.env("QT_SCALE_FACTOR_ROUNDING_POLICY", "PassThrough")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")

-- Cursor: the compositor uses the hyprcursor theme in logical pixels (24, same
-- as before), while XWayland apps get the physical size (24 x 1.6) so their
-- cursors match under xwayland:force_zero_scaling.
hl.env("HYPRCURSOR_THEME", "Adwaita-hypr")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("XCURSOR_THEME", "Adwaita")
hl.env("XCURSOR_SIZE", "38")

-- Autostart (exec-once)
hl.on("hyprland.start", function()
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")
    hl.exec_cmd("/usr/lib/polkit-kde-authentication-agent-1")
    hl.exec_cmd("waypaper --restore")
    hl.exec_cmd("nice -n 19 waybar")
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
        gaps_in          = 5,
        gaps_out         = 10,
        border_size      = 2,
        layout           = "dwindle",
        resize_on_border = false,
        snap = {
            enabled = true,
        },
        col = {
            active_border   = "rgba(ffffffdd)",
            inactive_border = "rgba(ffffff1f)",
        },
    },
})

-- Decoration
hl.config({
    decoration = {
        rounding         = 3,
        active_opacity   = 1.0,   -- fully opaque: no per-frame alpha pass while gaming
        inactive_opacity = 0.9,
        dim_inactive     = true,
        dim_strength     = 0.05,
        shadow = {
            enabled = false,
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
hl.animation({ leaf = "layers",        enabled = true,  speed = 5,     bezier = "smoothIn",  style = "fade" })
hl.animation({ leaf = "layersIn",      enabled = true,  speed = 5,     bezier = "smoothOut", style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true,  speed = 4,     bezier = "smoothIn",  style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true,  speed = 5,     bezier = "smoothIn" })
hl.animation({ leaf = "fadeLayersOut", enabled = true,  speed = 4,     bezier = "smoothIn" })
hl.animation({ leaf = "global",        enabled = true,  speed = 0.85,  bezier = "default" })
hl.config({
    animations = {
        enabled = true,
    },
})

-- Dwindle layout
hl.config({
    dwindle = {
        preserve_split = true,
    },
})

-- XWayland: render at native resolution instead of letting the 1.6x
-- fractional monitor scale blur/upscale X11 windows (e.g. Steam).
-- Apps then handle HiDPI with their own scaling.
hl.config({
    xwayland = {
        force_zero_scaling = true,
    },
})

-- Debug
hl.config({
    debug = {
        overlay = false,
        -- Let the compositor idle when nothing changes (default). Drop to a low
        -- render rate on static screens instead of burning GPU at 60 fps.
        vfr = true,
    },
})
