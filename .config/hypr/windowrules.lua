-- Window rules

-- Don't let apps force themselves maximized (the old hyprlang default).
hl.window_rule({
    name           = "suppress-maximize",
    match          = { class = ".*" },
    suppress_event = "maximize",
})

-- XWayland windows that don't set a class/title yet; stops drag weirdness.
hl.window_rule({
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },
    no_focus = true,
})

-- Basic floating dialogs (title based)
hl.window_rule({
    name   = "float-dialogs",
    match  = { title = "^(file_progress|confirm|dialog|download|notification|error|splash|btop|confirmreset|Lxappearance|zenity|viewnior|Open File|branchdialog)$" },
    float  = true,
})

-- GTK/Chromium file pickers
hl.window_rule({
    name   = "float-file-pickers",
    match  = { class = "^(xdg-desktop-portal-gtk)$" },
    float  = true,
    center = true,
    size   = "900 600",
})

-- File managers: float centered (COSMIC Files keeps native size to avoid iced resize gutter)
hl.window_rule({
    name   = "float-cosmic-files",
    match  = { class = "^(com\\.system76\\.CosmicFiles)$" },
    float  = true,
    center = true,
})

hl.window_rule({
    name   = "float-yazi",
    match  = { class = "^(yazi-float)$" },
    float  = true,
    size   = "(monitor_w*0.68) (monitor_h*0.72)",
    center = true,
})

-- Picture-in-Picture: float and keep the video's aspect ratio
hl.window_rule({
    name              = "pip-aspect",
    match             = { title = "^(Picture-in-Picture)$" },
    float             = true,
    keep_aspect_ratio = true,
})

-- Floating utility apps
hl.window_rule({
    name   = "float-apps-class",
    match  = { class = "^(waypaper|Gvim|pavucontrol|pavucontrol-qt|qt6ct|dev\\.noctalia\\.Noctalia.*)$" },
    float  = true,
    center = true,
})

-- Volume control
hl.window_rule({
    name   = "volume-control-geometry",
    match  = { title = "^(Volume Control)$" },
    float  = true,
    size   = "800 600",
    center = true,
})

-- Quick note
hl.window_rule({
    name      = "quick-note-geometry",
    match     = { title = "^(quick_note)$" },
    float     = true,
    size      = "550 80",
    move      = "35% 50%",
    animation = "popin",
})

-- Typst preview opacity
hl.window_rule({
    name    = "typst-preview-opacity",
    match   = { title = "^(Typst Preview - qutebrowser)$" },
    opacity = 0.85,
})

-- Idle inhibitors
hl.window_rule({
    name         = "media-idle-inhibit",
    match        = { class = "^(mpv)$" },
    idle_inhibit = "fullscreen",
})

hl.window_rule({
    name         = "browser-idle-inhibit",
    match        = { class = "^(chromium|qutebrowser|librewolf|chrome-.*)$" },
    idle_inhibit = "fullscreen",
})

-- Workspace assignments
hl.window_rule({
    name      = "qutebrowser-ws",
    match     = { class = "^(qutebrowser)$" },
    workspace = 2,
})

hl.window_rule({
    name      = "youtube-ws",
    match     = { class = "^(chrome-www\\.youtube\\.com)" },
    workspace = 10,
})

hl.window_rule({
    name      = "hermes-ws",
    match     = { title = "^(hermes-agent)$" },
    workspace = "special:hermes",
})

-- Layer rules: frosted glass blur + subtle dim behind Noctalia popups (zero cost when closed)
hl.layer_rule({
    name       = "noctalia-popups-glass",
    match      = { namespace = "^(noctalia-attached-panel|noctalia-floating-panel|noctalia-panel.*|noctalia-launcher.*)$" },
    blur       = true,
    dim_around = true,
})

hl.layer_rule({
    name         = "noctalia-bar-osd-blur",
    match        = { namespace = "^(noctalia-bar-.*|noctalia-osd|noctalia-notifications.*|noctalia-desktop-widget-.*)$" },
    blur         = true,
    ignore_alpha = 0.15,
})

hl.layer_rule({
    name       = "fuzzel-launcher",
    match      = { namespace = "^(fuzzel)$" },
    blur       = true,
    dim_around = true,
})

hl.layer_rule({
    name            = "notifications-private",
    match           = { namespace = "^(swaync.*|noctalia-notifications.*)$" },
    no_screen_share = true,
})
