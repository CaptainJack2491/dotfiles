-- Keybinds

-- Launcher / app binds
hl.bind("SUPER + O",        hl.dsp.exec_cmd("qutebrowser"),                                    { description = "Open qutebrowser" })
hl.bind("SUPER + Return",   hl.dsp.exec_cmd("kitty"),                                          { description = "Open terminal" })
hl.bind("SUPER + D",        hl.dsp.exec_cmd("fuzzel"),                                         { description = "Open application launcher" })
hl.bind("SUPER + SHIFT + G", hl.dsp.exec_cmd("chromium --app=https://gemini.google.com"),       { description = "Open Gemini" })
hl.bind("SUPER + SHIFT + D", hl.dsp.exec_cmd("nautilus ~/uni/dis/docs/final/"),                 { description = "Open documents folder" })
hl.bind("SUPER + SHIFT + C", hl.dsp.exec_cmd("chromium --app=https://chatgpt.com"),             { description = "Open ChatGPT" })
hl.bind("SUPER + SHIFT + Y", hl.dsp.exec_cmd("chromium --app=https://www.youtube.com"),         { description = "Open YouTube" })
hl.bind("SUPER + SHIFT + W", hl.dsp.exec_cmd("chromium --app=https://web.whatsapp.com"),        { description = "Open WhatsApp" })
hl.bind("SUPER + SHIFT + N", hl.dsp.exec_cmd("~/.config/hypr/scripts/notes_special.sh"),        { description = "Open notes scratchpad" })
hl.bind("SUPER + T",        hl.dsp.exec_cmd("kitty tms"),                                      { description = "Open tmux session manager" })
hl.bind("SUPER + Y",        hl.dsp.exec_cmd("kitty yazi"),                                     { description = "Open Yazi file manager" })

-- Utilities
hl.bind("SUPER + W",        hl.dsp.exec_cmd("~/.config/hypr/scripts/toggle_waybar.sh"),         { description = "Toggle Waybar" })
hl.bind("SUPER + B",        hl.dsp.exec_cmd("~/.config/hypr/scripts/brightness.sh"),            { description = "Set brightness" })
hl.bind("SUPER + R",        hl.dsp.exec_cmd("~/.config/hypr/scripts/tailscale_ip.sh"),          { description = "Show Tailscale IP" })
hl.bind("SUPER + C",        hl.dsp.exec_cmd("waypaper"),                                       { description = "Change wallpaper" })
hl.bind("SUPER + E",        hl.dsp.exec_cmd("nautilus"),                                       { description = "Open file manager" })
hl.bind("SUPER + Escape",   hl.dsp.exec_cmd("hyprlock"),                                       { description = "Lock screen" })
hl.bind("SUPER + V",        hl.dsp.exec_cmd("cliphist list | fuzzel --dmenu --prompt=\"󱘝 \" | cliphist decode | wl-copy"), { description = "Clipboard history" })
hl.bind("SUPER + N",        hl.dsp.exec_cmd("python3 ~/.config/hypr/scripts/main.py > $HOME/.config/eyeQ/logs.log 2>&1"),  { description = "Start eyeQ" })
hl.bind("SUPER + SHIFT + T", hl.dsp.exec_cmd("~/.config/hypr/scripts/toggle_trackpad.sh"),      { description = "Toggle touchpad" })
hl.bind("SUPER + SHIFT + A", hl.dsp.exec_cmd("~/.config/hypr/scripts/toggle_animations.sh"),    { description = "Toggle animations / game mode" })

-- Window management
hl.bind("SUPER + Q",        hl.dsp.window.close(),                                             { description = "Close window" })
hl.bind("SUPER + M",        hl.dsp.window.fullscreen(),                                        { description = "Toggle fullscreen" })
hl.bind("SUPER + Space",    hl.dsp.window.float({ action = "toggle" }),                        { description = "Toggle floating" })
hl.bind("SUPER + P",        hl.dsp.exec_cmd("playerctl play-pause"),                           { description = "Play/pause media" })
hl.bind("SUPER + S",        hl.dsp.layout("togglesplit"),                                      { description = "Toggle split direction" })
hl.bind("SUPER + SHIFT + P", hl.dsp.window.pin(),                                              { description = "Pin window" })
hl.bind("SUPER + SHIFT + Q", hl.dsp.exec_cmd("uwsm stop"),                                     { description = "Exit session" })

-- Screenshots
hl.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd("grim -g \"$(slurp)\" - | tee \"$(xdg-user-dir PICTURES)/Screenshots/screenshot_$(date +'%Y-%m-%d-%H%M%S').png\" | wl-copy"), { description = "Screenshot region to file and clipboard" })
hl.bind("Print",            hl.dsp.exec_cmd("grimblast --notify --cursor copysave output"),    { description = "Screenshot focused monitor" })
hl.bind("ALT + Print",      hl.dsp.exec_cmd("grimblast --notify --cursor copysave screen"),    { description = "Screenshot all monitors" })

-- Color picker
hl.bind("SUPER + SHIFT + X", hl.dsp.exec_cmd("hyprpicker -a -n"),                              { description = "Pick colour from screen" })

-- Focus (vim-style)
hl.bind("SUPER + l",        hl.dsp.focus({ direction = "right" }),                             { description = "Focus window right" })
hl.bind("SUPER + h",        hl.dsp.focus({ direction = "left" }),                              { description = "Focus window left" })
hl.bind("SUPER + k",        hl.dsp.focus({ direction = "up" }),                                { description = "Focus window up" })
hl.bind("SUPER + j",        hl.dsp.focus({ direction = "down" }),                              { description = "Focus window down" })

-- Move windows (crosses to the adjacent monitor at the screen edge)
hl.bind("SUPER + SHIFT + l", hl.dsp.window.move({ direction = "right" }),                      { description = "Move window right" })
hl.bind("SUPER + SHIFT + h", hl.dsp.window.move({ direction = "left" }),                       { description = "Move window left" })
hl.bind("SUPER + SHIFT + k", hl.dsp.window.move({ direction = "up" }),                         { description = "Move window up" })
hl.bind("SUPER + SHIFT + j", hl.dsp.window.move({ direction = "down" }),                       { description = "Move window down" })

-- Resize windows (repeat on hold)
hl.bind("SUPER + CTRL + h", hl.dsp.window.resize({ x = -20, y = 0, relative = true }),         { repeating = true, description = "Shrink window horizontally" })
hl.bind("SUPER + CTRL + l", hl.dsp.window.resize({ x = 20,  y = 0, relative = true }),         { repeating = true, description = "Grow window horizontally" })
hl.bind("SUPER + CTRL + k", hl.dsp.window.resize({ x = 0, y = -20, relative = true }),         { repeating = true, description = "Resize window up" })
hl.bind("SUPER + CTRL + j", hl.dsp.window.resize({ x = 0, y = 20,  relative = true }),         { repeating = true, description = "Resize window down" })

-- Groups
hl.bind("SUPER + g",        hl.dsp.group.toggle(),                                             { description = "Toggle window group" })
hl.bind("SUPER + tab",      hl.dsp.group.next(),                                               { description = "Next window in group" })

-- Special workspaces (scratchpad)
hl.bind("SUPER + grave",    hl.dsp.workspace.toggle_special("special"),                        { description = "Toggle scratchpad" })
hl.bind("SUPER + SHIFT + grave", hl.dsp.window.move({ workspace = "special" }),                { description = "Send window to scratchpad" })

-- Workspaces 1-10
for i = 1, 10 do
    local key = i % 10
    hl.bind("SUPER + " .. key,         hl.dsp.focus({ workspace = i }),                        { description = "Switch to workspace " .. i })
    hl.bind("SUPER + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }),                  { description = "Move window to workspace " .. i })
end

hl.bind("SUPER + right",    hl.dsp.focus({ workspace = "e+1" }),                               { description = "Next workspace" })
hl.bind("SUPER + left",     hl.dsp.focus({ workspace = "e-1" }),                               { description = "Previous workspace" })

-- Mouse bindings
hl.bind("SUPER + mouse:272", hl.dsp.window.drag(),    { mouse = true, description = "Drag window" })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(),  { mouse = true, description = "Resize window with mouse" })
hl.bind("SUPER + mouse_down", hl.dsp.focus({ workspace = "e+1" }),                             { description = "Next workspace (scroll)" })
hl.bind("SUPER + mouse_up",   hl.dsp.focus({ workspace = "e-1" }),                             { description = "Previous workspace (scroll)" })

-- Media keys (work while locked, repeat on hold)
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("pamixer -i 5"),        { locked = true, repeating = true, description = "Volume up" })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("pamixer -d 5"),        { locked = true, repeating = true, description = "Volume down" })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("pamixer -t"),          { locked = true, repeating = true, description = "Mute audio" })
hl.bind("XF86AudioMicmute",     hl.dsp.exec_cmd("~/.config/hypr/scripts/toggle_mic.sh"), { locked = true, description = "Mute microphone" })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 10%-"), { locked = true, repeating = true, description = "Brightness down" })
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl set 10%+"), { locked = true, repeating = true, description = "Brightness up" })
