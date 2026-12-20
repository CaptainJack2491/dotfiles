# ~/.config/qutebrowser/config.py — Event Horizon OLED Deep-Space
config.load_autoconfig()

# OLED dark web rendering
c.colors.webpage.darkmode.enabled = True
c.colors.webpage.darkmode.policy.images = "never"
c.colors.webpage.bg = "#05070c"

# Fonts
c.fonts.default_family = ["JetBrainsMono Nerd Font", "Inter"]
c.fonts.default_size = "11pt"

# Statusbar
c.colors.statusbar.normal.bg = "#05070c"
c.colors.statusbar.normal.fg = "#e6edf7"
c.colors.statusbar.insert.bg = "#0d121d"
c.colors.statusbar.insert.fg = "#73daca"
c.colors.statusbar.command.bg = "#0d121d"
c.colors.statusbar.command.fg = "#e6edf7"
c.colors.statusbar.url.fg = "#e6edf7"
c.colors.statusbar.url.success.https.fg = "#73daca"
c.colors.statusbar.url.success.http.fg = "#e0af68"
c.colors.statusbar.url.error.fg = "#f7768e"
c.colors.statusbar.url.hover.fg = "#7dcfff"

# Tabs
c.colors.tabs.bar.bg = "#05070c"
c.colors.tabs.even.bg = "#080c14"
c.colors.tabs.odd.bg = "#080c14"
c.colors.tabs.even.fg = "#8a9bb8"
c.colors.tabs.odd.fg = "#8a9bb8"
c.colors.tabs.selected.even.bg = "#172033"
c.colors.tabs.selected.odd.bg = "#172033"
c.colors.tabs.selected.even.fg = "#7dcfff"
c.colors.tabs.selected.odd.fg = "#7dcfff"

# Completion menu
c.colors.completion.even.bg = "#05070c"
c.colors.completion.odd.bg = "#080c14"
c.colors.completion.fg = "#e6edf7"
c.colors.completion.category.bg = "#0d121d"
c.colors.completion.category.fg = "#7dcfff"
c.colors.completion.item.selected.bg = "#172033"
c.colors.completion.item.selected.fg = "#ffffff"
c.colors.completion.item.selected.border.top = "#7dcfff"
c.colors.completion.item.selected.border.bottom = "#7dcfff"
c.colors.completion.match.fg = "#bb9af7"

# Hints
c.colors.hints.bg = "#05070c"
c.colors.hints.fg = "#7dcfff"
c.colors.hints.match.fg = "#bb9af7"
c.hints.border = "1px solid #7dcfff"
