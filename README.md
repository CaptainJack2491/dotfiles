# dotfiles

Personal Arch + Hyprland setup: Hyprland (Lua config), waybar, Neovim, tmux,
zsh, kitty, qutebrowser, mpv and the scripts that glue them together.

## Requirements

- Arch Linux
- `git`, `stow`, `bash`
- An AUR helper (`yay` or `paru`) for the AUR packages
- Network access

## Install

Fresh machine:

```bash
git clone <this repo> ~/dotfiles
cd ~/dotfiles
./bootstrap.sh          # packages + oh-my-zsh + links + tmux plugins
```

Just (re)link the configs on a machine that already has the packages:

```bash
./install.sh --dry-run  # preview
./install.sh            # do it
```

`install.sh` exposes each managed entry under `$HOME` as a symlink, e.g.
`~/.config/hypr -> ~/dotfiles/.config/hypr` and `~/.zshrc -> ~/dotfiles/.zshrc`.
Anything that already exists is moved to `~/.dotfiles-backup/<timestamp>/`
first, so it is safe to run on a working machine. Re-running is a no-op for
entries already linked correctly. Set `DOTFILES_TARGET` to install elsewhere.

After a fresh install, log out and back in (or restart Hyprland).

## Layout

| Path | What |
| --- | --- |
| `.config/hypr/` | Hyprland **Lua** config (`hyprland.lua` + `settings`/`keybinds`/`windowrules`/`monitors` `.lua`) and its scripts |
| `.config/waybar/` | Bar config, styles, and the generated `waybar-colors.css` |
| `.config/nvim/` | Neovim (lazy.nvim); LSP servers are installed by mason on first run |
| `.config/{kitty,tmux,mpv,qutebrowser,fuzzel,wofi,swaync,eww,fastfetch,waypaper}/` | Per-app configs |
| `.local/bin/` | Hand-written scripts (`tms`, `search`, `lyrics`, …) |
| `.zshrc` | zsh + oh-my-zsh |
| `packages.txt`, `packages-aur.txt` | Package lists used by `bootstrap.sh` |

`install.sh`, `bootstrap.sh`, the package lists and the README are repo
plumbing and are **not** linked into `$HOME`.

## What is tracked vs ignored

Only files tracked by git are deployed. `.gitignore` deliberately excludes:

- generated / machine-local state (qutebrowser `autoconfig.yml`, `qsettings/`,
  the token-laden `bookmarks/urls`)
- vendored upstream code and build output (`__pycache__/`, `*.py[cod]`, `*.bak`)
- tmux plugins (restored by TPM)
- tool binaries in `~/.local/bin` — that directory is an allowlist: everything
  is ignored except the hand-written scripts listed in `.gitignore`

`lazy-lock.json` **is** tracked so Neovim plugins can be reproduced exactly
(`:Lazy restore`).

## Notes

- **Hyprland** uses the Lua config provider (Hyprland >= 0.55). If
  `hyprland.lua` is absent it falls back to `hyprland.conf`; this repo ships
  only the Lua config, so do not reintroduce a `hyprland.conf`.
- **waybar font**: expects `MesloLGM Nerd Font` (`ttf-meslo-nerd`, in
  `packages.txt`). Adjust `.config/waybar/style.css` if you prefer another.
- **Wallpaper / colours**: waypaper (backend `hyprpaper`) with `wal` (pywal16)
  as the `post_command`, writing `.config/waybar/waybar-colors.css`.
- **Phone integration / remote input** is a known KDE Connect + Wayland gap;
  see `hypr-kdeconnect-fix` (AUR). Not wired up yet.
