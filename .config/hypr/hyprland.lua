-- Hyprland Lua config
local conf_dir = os.getenv("HOME") .. "/.config/hypr"

dofile(conf_dir .. "/settings.lua")
dofile(conf_dir .. "/keybinds.lua")
dofile(conf_dir .. "/windowrules.lua")
dofile(conf_dir .. "/monitors.lua")