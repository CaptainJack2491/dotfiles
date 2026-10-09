-- Keybinds

-- Launcher / app binds
hl.bind("SUPER + O",                     hl.dsp.exec_cmd("qutebrowser"))
hl.bind("SUPER + Return",                hl.dsp.exec_cmd("kitty"))
hl.bind("SUPER + D",                     hl.dsp.exec_cmd("fuzzel"))
hl.bind("SUPER + SHIFT + G",              hl.dsp.exec_cmd("chromium --app=https://gemini.google.com"))
hl.bind("SUPER + SHIFT + D",              hl.dsp.exec_cmd("nautilus ~/uni/dis/docs/final/"))
hl.bind("SUPER + SHIFT + C",              hl.dsp.exec_cmd("chromium --app=https://chatgpt.com"))
hl.bind("SUPER + SHIFT + Y",              hl.dsp.exec_cmd("chromium --app=https://www.youtube.com"))
hl.bind("SUPER + SHIFT + W",              hl.dsp.exec_cmd("chromium --app=https://web.whatsapp.com"))
hl.bind("SUPER + SHIFT + N",              hl.dsp.exec_cmd("~/.config/hypr/scripts/notes_special.sh"))
hl.bind("SUPER + T",                     hl.dsp.exec_cmd("kitty tms"))
hl.bind("SUPER + Y",                     hl.dsp.exec_cmd("kitty yazi"))

-- Utilities
hl.bind("SUPER + W",                     hl.dsp.exec_cmd("~/.config/hypr/scripts/toggle_waybar.sh"))
hl.bind("SUPER + B",                     hl.dsp.exec_cmd("~/.config/hypr/scripts/brightness.sh"))
hl.bind("SUPER + R",                     hl.dsp.exec_cmd("~/.config/hypr/scripts/tailscale_ip.sh"))
hl.bind("SUPER + C",                     hl.dsp.exec_cmd("waypaper"))
hl.bind("SUPER + E",                     hl.dsp.exec_cmd("nautilus"))
hl.bind("SUPER + Escape",                hl.dsp.exec_cmd("hyprlock"))
hl.bind("SUPER + V",                     hl.dsp.exec_cmd("cliphist list | fuzzel --dmenu --prompt=\"󱘝 \" | cliphist decode | wl-copy"))
hl.bind("SUPER + N",                     hl.dsp.exec_cmd("python3 ~/.config/hypr/scripts/main.py > $HOME/.config/eyeQ/logs.log 2>&1"))
hl.bind("SUPER + SHIFT + T",              hl.dsp.exec_cmd("~/.config/hypr/scripts/toggle_trackpad.sh"))
hl.bind("SUPER + SHIFT + A",              hl.dsp.exec_cmd("~/.config/hypr/scripts/toggle_animations.sh"))

-- Layout toggle (dwindle ↔ scrolling)
hl.bind("SUPER + SHIFT + U", hl.dsp.exec_cmd("~/.config/hypr/scripts/toggle_layout.sh"))

-- Window management
hl.bind("SUPER + Q",                     hl.dsp.window.close())
hl.bind("SUPER + M",                     hl.dsp.window.fullscreen())
hl.bind("SUPER + Space",                 hl.dsp.window.float({ action = "toggle" }))
hl.bind("SUPER + P",                     hl.dsp.exec_cmd("playerctl play-pause"))
hl.bind("SUPER + S",                     hl.dsp.layout("fit active"))
hl.bind("SUPER + SHIFT + P",              hl.dsp.window.pin())
hl.bind("SUPER + SHIFT + Q",              hl.dsp.exec_cmd("uwsm stop"))

-- Screenshots
hl.bind("SUPER + SHIFT + S",              hl.dsp.exec_cmd("grim -g \"$(slurp)\" - | tee \"$(xdg-user-dir PICTURES)/Screenshots/screenshot_$(date +'%Y-%m-%d-%H%M%S').png\" | wl-copy"))
hl.bind("Print",                         hl.dsp.exec_cmd("grimblast --notify --cursor copysave output"))
hl.bind("ALT + Print",                   hl.dsp.exec_cmd("grimblast --notify --cursor copysave screen"))

-- Color picker
hl.bind("SUPER + SHIFT + X",              hl.dsp.exec_cmd("hyprpicker -a -n"))

-- Lock
hl.bind("CTRL + ALT + L",                 hl.dsp.exec_cmd("swaylock"))
hl.bind("SUPER + F1",                    hl.dsp.exec_cmd("swaylock"))

-- Window focus (movefocus works for both dwindle and scrolling layouts)
hl.bind("SUPER + l",                     hl.dsp.focus({ direction = "r" }))
hl.bind("SUPER + h",                     hl.dsp.focus({ direction = "l" }))
hl.bind("SUPER + k",                     hl.dsp.focus({ direction = "up" }))
hl.bind("SUPER + j",                     hl.dsp.focus({ direction = "down" }))

-- Move windows (movewindow works for both dwindle and scrolling layouts)
hl.bind("SUPER + SHIFT + l",              hl.dsp.window.move({ direction = "r" }))
hl.bind("SUPER + SHIFT + h",              hl.dsp.window.move({ direction = "l" }))
hl.bind("SUPER + SHIFT + k",              hl.dsp.window.move({ direction = "up" }))
hl.bind("SUPER + SHIFT + j",              hl.dsp.window.move({ direction = "down" }))

-- Column resize (repeat on hold)
hl.bind("SUPER + CTRL + h",               hl.dsp.layout("colresize -0.05"), { repeating = true })
hl.bind("SUPER + CTRL + l",               hl.dsp.layout("colresize +0.05"), { repeating = true })

-- Groups
hl.bind("SUPER + g",                     hl.dsp.group.toggle())
hl.bind("SUPER + tab",                   hl.dsp.group.next())

-- Special workspaces (scratchpad)
hl.bind("SUPER + grave",                 hl.dsp.workspace.toggle_special("special"))
hl.bind("SUPER + SHIFT + grave",          hl.dsp.window.move({ workspace = "special" }))

-- Workspace switching
hl.bind("SUPER + 1",                     hl.dsp.focus({ workspace = 1 }))
hl.bind("SUPER + 2",                     hl.dsp.focus({ workspace = 2 }))
hl.bind("SUPER + 3",                     hl.dsp.focus({ workspace = 3 }))
hl.bind("SUPER + 4",                     hl.dsp.focus({ workspace = 4 }))
hl.bind("SUPER + 5",                     hl.dsp.focus({ workspace = 5 }))
hl.bind("SUPER + 6",                     hl.dsp.focus({ workspace = 6 }))
hl.bind("SUPER + 7",                     hl.dsp.focus({ workspace = 7 }))
hl.bind("SUPER + 8",                     hl.dsp.focus({ workspace = 8 }))
hl.bind("SUPER + 9",                     hl.dsp.focus({ workspace = 9 }))
hl.bind("SUPER + 0",                     hl.dsp.focus({ workspace = 10 }))
hl.bind("SUPER + right",                 hl.dsp.focus({ workspace = "e+1" }))
hl.bind("SUPER + left",                  hl.dsp.focus({ workspace = "e-1" }))

-- Move windows to workspaces
hl.bind("SUPER + SHIFT + 1",              hl.dsp.window.move({ workspace = 1 }))
hl.bind("SUPER + SHIFT + 2",              hl.dsp.window.move({ workspace = 2 }))
hl.bind("SUPER + SHIFT + 3",              hl.dsp.window.move({ workspace = 3 }))
hl.bind("SUPER + SHIFT + 4",              hl.dsp.window.move({ workspace = 4 }))
hl.bind("SUPER + SHIFT + 5",              hl.dsp.window.move({ workspace = 5 }))
hl.bind("SUPER + SHIFT + 6",              hl.dsp.window.move({ workspace = 6 }))
hl.bind("SUPER + SHIFT + 7",              hl.dsp.window.move({ workspace = 7 }))
hl.bind("SUPER + SHIFT + 8",              hl.dsp.window.move({ workspace = 8 }))
hl.bind("SUPER + SHIFT + 9",              hl.dsp.window.move({ workspace = 9 }))
hl.bind("SUPER + SHIFT + 0",              hl.dsp.window.move({ workspace = 10 }))

-- Mouse bindings
hl.bind("SUPER + mouse:272",             hl.dsp.window.drag(),    { mouse = true })
hl.bind("SUPER + mouse:273",             hl.dsp.window.resize(),  { mouse = true })
hl.bind("SUPER + mouse_down",            hl.dsp.focus({ workspace = "e+1" }))
hl.bind("SUPER + mouse_up",              hl.dsp.focus({ workspace = "e-1" }))

-- Media keys (repeat on hold)
hl.bind("XF86AudioRaiseVolume",          hl.dsp.exec_cmd("pamixer -i 5"),        { repeating = true })
hl.bind("XF86AudioLowerVolume",          hl.dsp.exec_cmd("pamixer -d 5"),        { repeating = true })
hl.bind("XF86AudioMute",                 hl.dsp.exec_cmd("pamixer -t"),          { repeating = true })
hl.bind("XF86AudioMicmute",              hl.dsp.exec_cmd("~/.config/hypr/scripts/toggle_mic.sh"))
hl.bind("XF86MonBrightnessDown",         hl.dsp.exec_cmd("brightnessctl set 10%-"), { repeating = true })
hl.bind("XF86MonBrightnessUp",           hl.dsp.exec_cmd("brightnessctl set 10%+"), { repeating = true })
