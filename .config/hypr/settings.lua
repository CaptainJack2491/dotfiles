-- Hyprland settings — Event Horizon OLED Deep-Space (Hyprland 0.57+ Lua + uwsm + Noctalia)

-- Fallback environment variables (primary source is ~/.config/uwsm/env)
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "wayland")
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("QT_SCALE_FACTOR_ROUNDING_POLICY", "PassThrough")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
hl.env("LIBVA_DRIVER_NAME", "iHD")
hl.env("GTK_THEME", "adw-gtk3-dark")

-- Cursor: 24 logical pixels on Wayland, 38 physical pixels (24 * 1.6) on XWayland
hl.env("HYPRCURSOR_THEME", "Bibata-Modern-Ice")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("XCURSOR_THEME", "Bibata-Modern-Ice")
hl.env("XCURSOR_SIZE", "38")

-- Autostart (Noctalia Shell via systemd user service, guaranteed on both uwsm & plain Hyprland)
hl.on("hyprland.start", function()
    hl.exec_cmd("systemctl --user start noctalia.service")
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")
end)

-- Input
hl.config({
    input = {
        kb_layout    = "gb",
        follow_mouse = 1,
        sensitivity  = 0.0,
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
    sensitivity = -0.8,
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

-- General (OLED minimal: razor-thin 1px frosted hairline borders, clean spacing)
hl.config({
    general = {
        gaps_in          = 5,
        gaps_out         = 10,
        border_size      = 1,
        layout           = "dwindle",
        resize_on_border = true,
        snap = {
            enabled = true,
        },
        col = {
            active_border   = "rgba(ffffff2c)",
            inactive_border = "rgba(ffffff0a)",
        },
    },
})

-- Decoration (OLED-smart: opaque windows skip blur for battery; Noctalia popups get frosted glass blur)
hl.config({
    decoration = {
        rounding         = 8,
        active_opacity   = 1.0,
        inactive_opacity = 1.0,
        dim_inactive     = true,
        dim_strength     = 0.04,
        blur = {
            enabled           = true,
            size              = 6,
            passes            = 2,
            new_optimizations = true,
            xray              = false,
            vibrancy          = 0.16,
        },
        shadow = {
            enabled        = true,
            range          = 18,
            render_power   = 3,
            color          = "rgba(00000099)",
            color_inactive = "rgba(00000044)",
        },
    },
})

-- Animation curves (snappy modern expo-out — smooth without bouncy overshoot)
hl.curve("expoOut",   { type = "bezier", points = { {0.16, 1.0}, {0.3, 1.0} } })
hl.curve("smoothOut", { type = "bezier", points = { {0.22, 1.0}, {0.36, 1.0} } })
hl.curve("linear",    { type = "bezier", points = { {0.0,  0.0}, {1.0,  1.0} } })

-- Animation definitions
hl.animation({ leaf = "windows",       enabled = true, speed = 3.5, bezier = "expoOut",   style = "popin 88%" })
hl.animation({ leaf = "windowsOut",    enabled = true, speed = 3.0, bezier = "smoothOut", style = "popin 90%" })
hl.animation({ leaf = "windowsMove",   enabled = true, speed = 3.5, bezier = "expoOut" })
hl.animation({ leaf = "border",        enabled = true, speed = 6.0, bezier = "smoothOut" })
hl.animation({ leaf = "fade",          enabled = true, speed = 4.0, bezier = "smoothOut" })
hl.animation({ leaf = "fadeDim",       enabled = true, speed = 4.0, bezier = "smoothOut" })
hl.animation({ leaf = "workspaces",    enabled = true, speed = 4.5, bezier = "expoOut",   style = "slide" })
hl.animation({ leaf = "layers",        enabled = true, speed = 3.5, bezier = "expoOut",   style = "fade" })
hl.animation({ leaf = "layersIn",      enabled = true, speed = 3.5, bezier = "expoOut",   style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true, speed = 3.0, bezier = "smoothOut", style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true, speed = 3.5, bezier = "smoothOut" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 3.0, bezier = "smoothOut" })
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

-- XWayland: crisp native rendering on 1.6x OLED
hl.config({
    xwayland = {
        force_zero_scaling = true,
    },
})

-- Misc polish, battery & reliable DPMS wake
hl.config({
    misc = {
        disable_hyprland_logo    = true,
        force_default_wallpaper  = 0,
        vrr                      = 0,
        focus_on_activate        = true,
        key_press_enables_dpms   = true,
        mouse_move_enables_dpms  = true,
    },
})

-- Render: keep AutoHDR off (fixes Intel OLED Chromium fullscreen black frame) + enable direct scanout
hl.config({
    render = {
        cm_auto_hdr    = 0,
        direct_scanout = 1,
    },
})

-- Debug: VFR drops GPU render rate when screen is static (major OLED battery win)
hl.config({
    debug = {
        overlay = false,
        vfr     = true,
    },
})
