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
- **Phone integration** is wired up via `hypr-kdeconnect-fix`; see the
  "Phone / KDE Connect" section below.

## Phone / KDE Connect

Phone: paired Vivo V27 over LAN. Remote input (phone as touchpad/keyboard for
the laptop) needs a RemoteDesktop portal backend, which none of the installed
portals provide on Hyprland — that is what
[`hypr-kdeconnect-fix`](https://github.com/gfhdhytghd/hypr-kdeconnect-fix) is
for. Setup on this machine:

- **Bridge binary**: built from source and installed into `~/.local`
  (`hypr-kdeconnect-portal` + portal metadata + unit). No sudo needed. To
  update: rebuild the repo and `cmake --install`, or use the
  `hypr-kdeconnect-fix-git` AUR package instead — never both.
- **Portal routing** (tracked): `.config/xdg-desktop-portal/portals.conf`
  routes *only* `RemoteDesktop` to `hypr-kdeconnect`; every other portal keeps
  its automatic backend (hyprland for screencast/screenshot/shortcuts, gtk for
  file chooser, …).
- **Startup** (machine-local, not tracked): a drop-in at
  `~/.config/systemd/user/hypr-kdeconnect-portal.service.d/` adds
  `WantedBy=graphical-session.target` to the upstream unit. The upstream unit
  is D-Bus activated, but dbus-broker on this system never picks up service
  files from `~/.local/share/dbus-1/`, so the unit is enabled at login instead.

Verify after changes: `busctl --user introspect org.freedesktop.portal.Desktop
/org/freedesktop/portal/desktop | grep RemoteDesktop` and
`hypr-kdeconnect-portal --self-test-motion 120 0` (moves the pointer).

### Remote commands (Run command plugin)

Curated one-tap actions for the phone. The tracked source of truth is
`.config/kdeconnect-runcommand/config` (a QSettings INI holding one JSON blob),
deployed by `install.sh` to `~/.config/kdeconnect-runcommand`. KDE Connect
reads it per device from
`~/.config/kdeconnect/<device-id>/kdeconnect_runcommand/`, so that directory is
a symlink to `~/.config/kdeconnect-runcommand` — created once per machine
(device ids differ):

```bash
ln -s ~/.config/kdeconnect-runcommand \
  ~/.config/kdeconnect/<device-id>/kdeconnect_runcommand
```

Commands run through `/bin/sh -c` inside kdeconnectd's session, so Wayland and
D-Bus are available. Every entry below has been tested on this machine
(suspend deliberately not triggered). The phone sorts the list alphabetically.

| Command | What it does | Runs |
| --- | --- | --- |
| Caffeine toggle | Keep awake while presenting: pauses hypridle (auto-lock/dpms/suspend) and blocks sleep + lid-switch; toggling again restores | `scripts/toggle_caffeine.sh` |
| Do Not Disturb toggle | Silences desktop notification popups (they still land in swaync history); confirms both directions with a Hyprland on-screen toast that bypasses DND | `swaync-client -d` + `hyprctl notify` |
| Find my laptop | Four loud 988 Hz beeps at full volume | `mpv` (lavfi tone) |
| Lock screen | Locks immediately (works even with hypridle paused); output discarded so the lockscreen can't wedge on a dead log pipe | `pidof hyprlock \|\| hyprlock` |
| Media: Play/Pause · Next · Previous | Control the active MPRIS player | `playerctl` |
| Mic: Mute toggle | Toggles default input + the mic-mute LED | `scripts/toggle_mic.sh` |
| Screenshot to clipboard | Whole-desktop PNG to the clipboard, with notification | `grimblast --notify copy screen` |
| Suspend laptop (locks first) | Starts hyprlock, waits 1 s until it holds the lock, then suspends | `systemctl suspend` |
| Volume: Up / Down / Mute toggle | ±5%, mute toggle, capped at 100% | `pamixer` |
| Wi-Fi toggle | Flips `nmcli radio wifi`, confirms via notification | `nmcli` |

Editing commands: `git`-tracked file, so `./install.sh` links it like every
other config. If you edit through the KDE Connect KCM (or the phone's
"Add command", which opens it), the write lands in the repo file through the
symlink — commit or revert it like any other config change.

Note: `hyprlock.conf`'s `general { grace = 1 }` is ignored by hyprlock ≥ 0.9
(the option moved to the `--grace` CLI flag); the lock commands above lock
immediately regardless.

### Presentation remote (upstream bug, known)

The red-dot laser overlay in the presentation remote is broken upstream in
kdeconnect 26.08.2: the overlay window is created opaque (the translucency
fix is `#ifdef` Windows-only) and its QML root is sized to 0x0 so the dot
never draws. A local patched build was tried and **reverted** — it broke the
remote's slide buttons too. Stock kdeconnect is in use; slide changing from
the phone works, the laser dot does not appear. Revisit when upstream fixes
it (the two bugs are in `plugins/presenter/presenterplugin.cpp`:
`QSurfaceFormat` alpha + `QQuickView::SizeRootObjectToView`).

Known upstream gaps (kdeconnect 26.08.2 / current Android app):

- **Clipboard, phone → laptop**: `kdeconnect.clipboard.connect` packets with an
  unknown/older timestamp are dropped by design (`Ignoring clipboard without
  timestamp` in the journal). On Android 10+ the app often cannot read the
  clipboard timestamp in the background. Workaround on the phone: enable
  "Sync automatically" in the KDE Connect clipboard plugin and exempt the app
  from battery optimisation.
- **Desktop notifications on the phone**: the phone asks for the notification
  backlog on every connect (`kdeconnect.notification.request`); the desktop
  drops it — `SendNotificationsPlugin … doesn't implement receivePacket`
  warnings are this. Live forwarding still works. Not fixed upstream yet.
- **`Invalid sftp packet received`** on connect is just the phone's
  `serverRunning` announcement, which 26.08.2 mis-parses. Fixed upstream
  (`effb2a78`, after 26.08.2); file browsing itself works.
- **Link flapping**: Android doze drops the link (see `BUG: 507578`; desktop
  side reconnect fix also landed upstream). Exempt KDE Connect from battery
  optimisation on the phone.
- **Share input devices** (laptop keyboard/mouse → phone) stays **disabled**:
  it crashes Hyprland via a libei assertion — see
  `.config/hypr/kde-hypr-crash-report.md`. The bridge does not implement
  InputCapture either.
