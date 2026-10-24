-- Window rules

-- Basic floating dialogs (title based)
hl.window_rule({
    name   = "float-dialogs",
    match  = { title = "^(file_progress|confirm|dialog|download|notification|error|splash|btop|confirmreset|Lxappearance|wofi|zenity|viewnior|Open File|branchdialog|Picture-in-Picture)$" },
    float  = true,
})

-- Floating apps (class based)
hl.window_rule({
    name   = "float-apps-class",
    match  = { class = "^(org.gnome.Nautilus|waypaper|Gvim|pavucontrol|pavucontrol-qt)$" },
    float  = true,
})

-- Volume control
hl.window_rule({
    name   = "volume-control-geometry",
    match  = { title = "^(Volume Control)$" },
    float  = true,
    size   = "800 600",
    move   = "39% 420",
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
    opacity = 0.8,
})

-- Logout behavior
hl.window_rule({
    name       = "logout-behavior",
    match      = { title = "^(wlogout)$" },
    float      = true,
    fullscreen = true,
})

-- Idle inhibitors
hl.window_rule({
    name         = "media-idle-inhibit",
    match        = { class = "^(mpv)$" },
    idle_inhibit = "focus",
})

hl.window_rule({
    name         = "browser-idle-inhibit",
    match        = { class = "^(Vivaldi-stable|vivaldi)$" },
    idle_inhibit = "fullscreen",
})

-- Workspace assignments
hl.window_rule({
    name      = "qutebrowser-ws",
    match     = { class = "^(qutebrowser)$" },
    workspace = 2,
})

-- Chromium app-mode window for youtube.com (class is per profile, e.g.
-- chrome-www.youtube.com__-Default); keep it on its own workspace.
hl.window_rule({
    name      = "youtube-ws",
    match     = { class = "^(chrome-www\\.youtube\\.com)" },
    workspace = 10,
})

hl.window_rule({
    name      = "notes-ws",
    match     = { title = "^(notes)$" },
    workspace = "special",
})

hl.window_rule({
    name      = "hermes-ws",
    match     = { title = "^(hermes-agent)$" },
    workspace = "special:hermes",
})

-- Layer rules: same treatment as windows (no blur — dark theme + GPU cost)
hl.layer_rule({
    name       = "fuzzel-launcher",
    match      = { namespace = "^(fuzzel)$" },
    dim_around = true,
})

hl.layer_rule({
    name            = "swaync-private",
    match           = { namespace = "^(swaync.*)$" },
    no_screen_share = true,
})
