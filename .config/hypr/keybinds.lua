-- Keybinds — Unified Noctalia Shell + Kitty + Cosmic Files + Yazi

-- Launcher / core apps
hl.bind("SUPER + Return",         hl.dsp.exec_cmd("kitty"),                                              { description = "Open Kitty terminal" })
hl.bind("SUPER + D",              hl.dsp.exec_cmd("noctalia msg panel-toggle launcher"),                 { description = "Open Noctalia launcher" })
hl.bind("SUPER + A",              hl.dsp.exec_cmd("noctalia msg panel-toggle control-center"),           { description = "Open Control Center" })
hl.bind("SUPER + E",              hl.dsp.exec_cmd("cosmic-files"),                                       { description = "Open COSMIC Files" })
hl.bind("SUPER + SHIFT + D",      hl.dsp.exec_cmd("cosmic-files ~/uni/dis/docs/final/"),                 { description = "Open documents folder" })
hl.bind("SUPER + Y",              hl.dsp.exec_cmd("kitty --class yazi-float yazi"),                        { description = "Open Yazi TUI file manager" })
hl.bind("SUPER + T",              hl.dsp.exec_cmd("kitty tms"),                                          { description = "Open tmux session manager" })
hl.bind("SUPER + O",              hl.dsp.exec_cmd("qutebrowser"),                                        { description = "Open qutebrowser" })
hl.bind("SUPER + SHIFT + Y", function()
    hl.dispatch(hl.dsp.focus({ workspace = 10 }))
    hl.exec_cmd("chromium --app=https://www.youtube.com")
end, { description = "Open YouTube on workspace 10" })
hl.bind("SUPER + SHIFT + W",      hl.dsp.exec_cmd("chromium --app=https://web.whatsapp.com"),            { description = "Open WhatsApp" })

-- Noctalia Shell & system utilities
hl.bind("SUPER + W",              hl.dsp.exec_cmd("noctalia msg bar-toggle"),                            { description = "Toggle top bar" })
hl.bind("SUPER + SHIFT + E",      hl.dsp.exec_cmd("noctalia msg desktop-widgets-toggle-edit"),           { description = "Edit desktop widgets visually" })
hl.bind("SUPER + C",              hl.dsp.exec_cmd("noctalia msg panel-toggle wallpaper"),                { description = "Wallpaper & theme picker" })
hl.bind("SUPER + V",              hl.dsp.exec_cmd("noctalia msg panel-toggle clipboard"),                { description = "Clipboard history" })
hl.bind("SUPER + Escape",         hl.dsp.exec_cmd("noctalia msg session lock"),                          { description = "Lock screen" })
hl.bind("SUPER + SHIFT + X",      hl.dsp.exec_cmd("noctalia msg color-pick"),                            { description = "Pick colour from screen" })
hl.bind("SUPER + SHIFT + I",      hl.dsp.exec_cmd("noctalia msg caffeine-toggle"),                       { description = "Toggle caffeine (block idle)" })
hl.bind("SUPER + SHIFT + M",      hl.dsp.exec_cmd("remote-stream toggle"),                               { description = "Toggle Apollo / Moonlight remote stream" })
hl.bind("SUPER + B",              hl.dsp.exec_cmd("~/.config/hypr/scripts/brightness.sh"),               { description = "Set brightness (exact %)" })
hl.bind("SUPER + R",              hl.dsp.exec_cmd("~/.config/hypr/scripts/tailscale_ip.sh"),             { description = "Copy Tailscale peer IP" })
hl.bind("SUPER + N",              hl.dsp.exec_cmd("python3 ~/.config/hypr/scripts/main.py > $HOME/.config/eyeQ/logs.log 2>&1"), { description = "Start eyeQ" })
hl.bind("SUPER + SHIFT + T",      hl.dsp.exec_cmd("~/.config/hypr/scripts/toggle_trackpad.sh"),          { description = "Toggle touchpad" })
hl.bind("SUPER + SHIFT + A",      hl.dsp.exec_cmd("~/.config/hypr/scripts/toggle_animations.sh"),        { description = "Toggle animations / game mode" })
hl.bind("SUPER + SHIFT + C",      hl.dsp.exec_cmd("~/.config/hypr/scripts/toggle_computer_use.sh"),      { description = "Toggle computer use (agent write access)" })

-- Window management
hl.bind("SUPER + Q",              hl.dsp.window.close(),                                                 { description = "Close window" })
hl.bind("SUPER + M",              hl.dsp.window.fullscreen(),                                            { description = "Toggle fullscreen" })
hl.bind("SUPER + Space",          hl.dsp.window.float({ action = "toggle" }),                            { description = "Toggle floating" })
hl.bind("SUPER + P",              hl.dsp.exec_cmd("playerctl play-pause"),                               { description = "Play/pause media" })
hl.bind("SUPER + S",              hl.dsp.layout("togglesplit"),                                          { description = "Toggle split direction" })
hl.bind("SUPER + SHIFT + P",      hl.dsp.window.pin(),                                                   { description = "Pin window" })
hl.bind("SUPER + SHIFT + Q",      hl.dsp.exec_cmd("uwsm stop"),                                          { description = "Exit session" })

-- Screenshots & annotation (Noctalia native + grimblast monitor captures)
hl.bind("SUPER + SHIFT + S",      hl.dsp.exec_cmd("noctalia msg screenshot-region"),                     { description = "Screenshot region" })
hl.bind("SUPER + CTRL + S",       hl.dsp.exec_cmd("noctalia msg screenshot-annotate"),                   { description = "Screenshot & annotate" })
hl.bind("Print",                  hl.dsp.exec_cmd("noctalia msg screenshot-fullscreen"),                 { description = "Screenshot focused monitor" })
hl.bind("ALT + Print",            hl.dsp.exec_cmd("noctalia msg screenshot-fullscreen all"),             { description = "Screenshot all monitors" })

-- Focus (vim-style)
hl.bind("SUPER + l",              hl.dsp.focus({ direction = "right" }),                                 { description = "Focus window right" })
hl.bind("SUPER + h",              hl.dsp.focus({ direction = "left" }),                                  { description = "Focus window left" })
hl.bind("SUPER + k",              hl.dsp.focus({ direction = "up" }),                                    { description = "Focus window up" })
hl.bind("SUPER + j",              hl.dsp.focus({ direction = "down" }),                                  { description = "Focus window down" })

-- Move windows
hl.bind("SUPER + SHIFT + l",      hl.dsp.window.move({ direction = "right" }),                           { description = "Move window right" })
hl.bind("SUPER + SHIFT + h",      hl.dsp.window.move({ direction = "left" }),                            { description = "Move window left" })
hl.bind("SUPER + SHIFT + k",      hl.dsp.window.move({ direction = "up" }),                              { description = "Move window up" })
hl.bind("SUPER + SHIFT + j",      hl.dsp.window.move({ direction = "down" }),                            { description = "Move window down" })

-- Resize windows
hl.bind("SUPER + CTRL + h",       hl.dsp.window.resize({ x = -20, y = 0, relative = true }),             { repeating = true, description = "Shrink window horizontally" })
hl.bind("SUPER + CTRL + l",       hl.dsp.window.resize({ x = 20,  y = 0, relative = true }),             { repeating = true, description = "Grow window horizontally" })
hl.bind("SUPER + CTRL + k",       hl.dsp.window.resize({ x = 0, y = -20, relative = true }),             { repeating = true, description = "Resize window up" })
hl.bind("SUPER + CTRL + j",       hl.dsp.window.resize({ x = 0, y = 20,  relative = true }),             { repeating = true, description = "Resize window down" })

-- Groups
hl.bind("SUPER + g",              hl.dsp.group.toggle(),                                                 { description = "Toggle window group" })
hl.bind("SUPER + tab",            hl.dsp.group.next(),                                                   { description = "Next window in group" })

-- Special workspaces (scratchpad)
hl.bind("SUPER + grave",          hl.dsp.workspace.toggle_special("special"),                            { description = "Toggle scratchpad" })
hl.bind("SUPER + SHIFT + grave",  hl.dsp.window.move({ workspace = "special" }),                         { description = "Send window to scratchpad" })

-- Workspaces 1-10
for i = 1, 10 do
    local key = i % 10
    hl.bind("SUPER + " .. key,         hl.dsp.focus({ workspace = i }),                                  { description = "Switch to workspace " .. i })
    hl.bind("SUPER + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }),                            { description = "Move window to workspace " .. i })
end

hl.bind("SUPER + right",          hl.dsp.focus({ workspace = "e+1" }),                                   { description = "Next workspace" })
hl.bind("SUPER + left",           hl.dsp.focus({ workspace = "e-1" }),                                   { description = "Previous workspace" })

-- Mouse bindings
hl.bind("SUPER + mouse:272",      hl.dsp.window.drag(),                                                  { mouse = true, description = "Drag window" })
hl.bind("SUPER + mouse:273",      hl.dsp.window.resize(),                                                { mouse = true, description = "Resize window with mouse" })
hl.bind("SUPER + mouse_down",     hl.dsp.focus({ workspace = "e+1" }),                                   { description = "Next workspace (scroll)" })
hl.bind("SUPER + mouse_up",       hl.dsp.focus({ workspace = "e-1" }),                                   { description = "Previous workspace (scroll)" })

-- Hardware media & brightness keys (with native Noctalia OLED OSD!)
hl.bind("XF86AudioRaiseVolume",   hl.dsp.exec_cmd("noctalia msg volume-up"),                             { locked = true, repeating = true, description = "Volume up" })
hl.bind("XF86AudioLowerVolume",   hl.dsp.exec_cmd("noctalia msg volume-down"),                           { locked = true, repeating = true, description = "Volume down" })
hl.bind("XF86AudioMute",          hl.dsp.exec_cmd("noctalia msg volume-mute"),                           { locked = true, repeating = true, description = "Mute audio" })
hl.bind("XF86AudioMicmute",       hl.dsp.exec_cmd("noctalia msg mic-mute"),                              { locked = true, description = "Mute microphone" })
hl.bind("XF86MonBrightnessDown",  hl.dsp.exec_cmd("noctalia msg brightness-down"),                       { locked = true, repeating = true, description = "Brightness down" })
hl.bind("XF86MonBrightnessUp",    hl.dsp.exec_cmd("noctalia msg brightness-up"),                         { locked = true, repeating = true, description = "Brightness up" })

-- Hex voice dictation (global shortcuts registered by Hex)
-- Avoid Alt chords: Hyprland lets Alt through to Electron apps and held modifiers can corrupt Hex's paste chord.
hl.bind("CTRL + Space",           hl.dsp.global("anomaly.hex:dictation"),                                { description = "Hex: hold or double-tap to dictate" })
hl.bind("CTRL + SHIFT + Space",   hl.dsp.global("anomaly.hex:terminal-paste"),                           { description = "Hex: dictate into terminal (Ctrl+Shift+V)" })
hl.bind("F10",                    hl.dsp.global("anomaly.hex:paste-last"),                               { description = "Hex: paste last dictation" })
hl.bind("F9",                     hl.dsp.global("anomaly.hex:capture"),                                  { description = "Hex: Annotate screen capture" })
