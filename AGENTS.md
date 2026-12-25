# AGENTS.md — `archbook` Dotfiles & System Architecture Guide

Read this before modifying desktop, power, shell, or system configs on `archbook`.

## 1. Machine Profile & Hardware Constraints
- **Laptop**: ASUS Zenbook S 13 OLED (`UX5304MA`), Intel Core Ultra 7 155U (Meteor Lake-U, 2P+8E+2LPE, `hwp_epp`).
- **Display**: Samsung 2880×1800@60Hz OLED (`eDP-1`) scaled at `1.6×` (`1800×1125` logical). External 1080p HDMI (`HDMI-A-1`) must stay `1.0×`.
- **Storage**: Micron 2400 DRAM-less 1 TB NVMe (`nvme0n1`) behind Intel VMD, LUKS2 + Btrfs (`@`, `@home`, `@snapshots`, `@cache`, `@pkg`, `@log`, `@swap`) mounted `noatime,compress=zstd:3,ssd,space_cache=v2`.
  - **NVMe APST gotcha**: Micron 2400 PS3 draws `0.025 W` (`8000 µs` total latency), while PS4 (`43000 µs`) can cause freezes. Keep `nvme_core.default_ps_max_latency_us=10000` in `/etc/default/grub` — do **not** drop it to `0` (kills battery) or unlimited (risks PS4 freeze).
  - **LUKS TRIM**: `/etc/default/grub` uses `cryptdevice=...:root:allow-discards` + `fstrim.timer`. Keep `:allow-discards`.
  - **Btrfs + Snapper + Hibernation**: **NEVER** create a swapfile inside `/` (`@`) — Btrfs returns `ETXTBSY` and silently breaks `snapper-timeline.service` for `root`. Normal swapping uses full-RAM `zstd` zram (`/etc/systemd/zram-generator.conf`, 15.1 GiB, `pri=100`) + `earlyoom`; hibernation uses a dedicated top-level `@swap` subvolume mounted at `/swap` with an 18 GiB NOCOW `/swap/swapfile` (`pri=-1`, untouched during normal use) + `resume` hook in `/etc/mkinitcpio.conf` + `resume=UUID=... resume_offset=...` in `/etc/default/grub`.
- **Power, Sleep & Thermals**:
  - **Sleep / Deep Sleep**: UX5304MA is Modern Standby (`s2idle`, S0i2.2 ~0.21 W) — do **not** force legacy S3 `deep`. Configured for `suspend-then-hibernate` (`/etc/systemd/sleep.conf.d/10-suspend-then-hibernate.conf` + `/etc/systemd/logind.conf.d/10-sleep.conf`): instant-wake `s2idle` for `2h` on battery, then 0.00 W hibernate (`HibernateOnACPower=no` keeps AC plugged-in sleeps in instant `s2idle`). **Hibernation gotcha**: ALWAYS keep `HibernateMode=shutdown` (NOT `platform`) — ASUS UX5304MA's ACPI S4 `platform` power-off hangs with the frozen display on after writing `/swap/swapfile`, whereas `shutdown` powers off cleanly via S5 and resumes identically. Spurious USB/USB4/TB ACPI wakeups (`XHCI`/`TXHC`/`TDM0`/`TRP0`/`TRP1`) are disabled via `/etc/udev/rules.d/90-disable-usb-wakeup.rules` while keeping `AWAC` (RTC timer), lid, and power button enabled.
  - **TLP 1.11 + `tlp-pd`** (`/etc/tlp.d/01-zenbook.conf`): uses the TLP 1.11 3-profile schema (`_ON_PRF` / `_ON_BAL` / `_ON_SAV`), pins `MEM_SLEEP_ON_*=s2idle`, and extends battery dirty writeback (`MAX_LOST_WORK_SECS_ON_BAL/SAV=60`). Do **not** set `INTEL_GPU_MIN_FREQ_ON_*=800` (Meteor Lake `i915` has dual tiles `gt0=800` & `gt1=100` — clamping min to `800` would raise `gt1` media engine min freq).
  - **ACPI gotcha**: `asus_wmi` ONLY accepts `quiet`, `balanced`, `performance` (NEVER `low-power`, which silently fails and leaves ACPI stuck on `performance`!).
  - **`tlp-pd.service`** provides `org.freedesktop.UPower.PowerProfiles` on D-Bus so Noctalia's Power tile switches TLP profiles live. Do **not** install `power-profiles-daemon` alongside TLP.
  - Active tuning daemons: `tlp`, `tlp-pd`, `thermald`, `earlyoom`, `ananicy-cpp` (`cachyos-ananicy-rules-git`), `paccache.timer`, `fstrim.timer`.
  - Disabled by choice (start manually when needed): `docker`/`containerd`, `i2pd`, `proton.VPN`.
  - Required services: `tailscaled`, `cups`, `sshd`, `bluetooth` (`ReconnectAttempts=3` in `/etc/bluetooth/main.conf`), `Nextcloud`, `hermes-gateway`, `opencode-server`, `t3code`, `ydotoold`.

## 2. Desktop Stack (GNOME-Free)
GNOME (`gdm`, `gnome-shell`, `mutter`, `nautilus`, `localsearch`, `geoclue`) has been removed (`gnome-keyring`, `gtk3`/`gtk4`, `adw-gtk3-dark`, `xdg-desktop-portal-gtk` remain for app compatibility).

- **Compositor**: Hyprland `0.57+` using the **Lua config API** (`~/.config/hypr/hyprland.lua` → `settings.lua`, `keybinds.lua`, `windowrules.lua`, `monitors.lua`).
  - **Hyprland 0.57 Lua gotchas**:
    - Use `hyprctl eval 'hl.dispatch(...)'`, NOT legacy `hyprctl dispatch ...` strings.
    - `general.col.active_border` takes a single color string (not old hyprlang gradient strings).
    - `render.cm_auto_hdr = 0` is mandatory to prevent the Intel OLED Chromium fullscreen black-frame bug.
    - **DPMS / sleep wake gotcha**: Never call `noctalia msg dpms-off`/`dpms-on` in `hypridle.conf` (Noctalia's DPMS IPC can time out and leave `eDP-1` black). Always call `hyprctl eval 'hl.dispatch(hl.dsp.dpms("off"|"on"))'` directly AND keep `misc.key_press_enables_dpms = true` + `misc.mouse_move_enables_dpms = true` in `settings.lua`.
    - Keep regular windows `1.0` opaque (`active_opacity = 1.0`, `inactive_opacity = 1.0`) so Hyprland `blur` costs **0% GPU** during normal use and only runs on translucent Noctalia layers.
- **Unified Shell**: **Noctalia v5** (native C++/OpenGL ES) replaces Waybar, SwayNC, Fuzzel, Hyprpaper, Waypaper, Hyprlock, Blueman, and Polkit-KDE.
  - Started via `~/.config/systemd/user/noctalia.service` (`WantedBy=graphical-session.target`) **and** guaranteed via `hl.exec_cmd("systemctl --user start noctalia.service")` in `settings.lua`.
  - **Config vs State split (CRITICAL!)**: Declarative config lives in `~/dotfiles/.config/noctalia/config.toml`, **but** runtime GUI/drag/wallpaper edits write overrides to `~/.local/state/noctalia/settings.toml` which take precedence over `config.toml`! Always check both when changing desktop widgets, bar, or theme settings.
  - Validate with `noctalia config validate` and reload with `noctalia msg config-reload`.
  - Valid `wallpaper_scheme` values: `m3-tonal-spot`, `m3-content`, `m3-fruit-salad`, `m3-rainbow`, `m3-monochrome`, `vibrant`, `faithful`, `soft`, `dysfunctional`, `muted` (NOT `m3-vibrant`).
  - **Design conventions**:
    - Window borders: `1px` subtle frosted hairline (`rgba(ffffff2c)` active, `rgba(ffffff0a)` inactive), `8px` rounding, soft smoky drop-shadow. No thick neon borders.
    - Bar: transparent outer bar (`background_opacity = 0.0`) with floating capsule groups (`opacity = 0.86`).
    - Desktop widgets (`clock`, `weather`, `media`): keep **all** desktop widgets consistent (`background_color = "surface_container"`, `background_opacity = 0.45`, `background_radius = 16.0`) with Hyprland layer blur (`^noctalia-desktop-widget-.*`).
    - Navigation: Vim keybinds (`h/j/k/l` + `Ctrl+h/j/k/l/n/p`) configured under `[keybinds]` in `config.toml`.
    - Active plugins: `davemhammer/tailscale` (`:status`), `icefish/phone-connect` (`:bar`). (`weinguyen/opencode-companion` is disabled because it hardcodes port `4096`.)
- **Login Greeter**: `greetd` + `noctalia-greeter` (`/etc/greetd/config.toml` pins `--session "Hyprland (uwsm-managed)" --user jayrup`; declarative styling in `/var/lib/noctalia-greeter/greeter.toml`; passwordless appearance sync enabled for `jayrup`).
- **File Managers**: `cosmic-files` (`SUPER+E`, native Rust Wayland GUI, floating centered) + `yazi` (`SUPER+Y`, TUI, floating centered `68%×72%`).
  - **Dynamic theming**: Noctalia community templates `cosmic` + `papirus-icons` keep COSMIC Files colors and Papirus folder colors synced with the wallpaper. `~/.local/share/icons/Papirus-Noctalia` symlinks into `~/.local/share/icons/Papirus-Dark` with a unique `Name=Papirus-Noctalia` so `cosmic-freedesktop-icons` does not collide with `/usr/share/icons/Papirus-Dark`.
  - **Hyprland sizing gotcha**: Do **not** set a forced `size` rule on `com.system76.CosmicFiles` (its `iced` surface stays at native `1024×768` and leaves a blank gutter inside a larger forced box). Keep `float = true, center = true` only.
- **Terminal**: `kitty` (`SUPER+Return`, sole terminal — ~12 MB RAM, ~317 ms cold start, zero idle daemon). Do **not** switch back to Ghostty (1.4 GTK4+EGL needed a ~265 MB idle daemon to avoid ~2.35s cold starts and bugged fractional opacity on Intel Mesa).
- **Shell**: Lean native Zsh (~36 ms startup, no Oh My Zsh) with 24h cached `compinit -C`, `starship`, `zsh-autosuggestions`, `zsh-syntax-highlighting`, `eza`, `bat`, `git-delta`, `fzf`, `zoxide`. Session Wayland/Qt/VA-API/cursor env vars live in `~/.config/uwsm/env`.

## 3. Dotfiles & Testing Workflow
- **Repo deployment (`./install.sh`)**: Symlinks `.config/<entry>`, top-level dotfiles, and **individual** tracked scripts inside `.local/bin/<script>` — never symlink `~/.local/bin` as a whole directory (keeps large third-party binaries like `agy`/`uv`/`claude`/`codex` out of git).
- **Git remotes**: `origin` = `https://github.com/CaptainJack2491/dotfiles.git`; `meru` = `meru:/home/jayrup/projects/dotfiles.git` (bare repo on the Meru server, managed under `~/projects/*.git`; archbook's SSH key is already authorized on Meru). Push both with `git push origin main && git push meru main`. Meru's cgit (`git.jayrup.me`, port 15800) is read-only; repos are only listed there if symlinked into `~/projects/public/`.
- **Custom CLI helpers**:
  - `agent-status [--json|--short]`: zero-polling snapshot of T3/Hermes/OpenCode, Tailscale, KDE Connect phone, and power draw.
  - `phone {status|refresh|ping|ring|send|url|clip}`: KDE Connect CLI wrapper.
  - `phone-cmd {stream-toggle|agent-status|screenshot|caffeine|power-cycle|display-toggle|lock|suspend|restart-agents}`: dispatcher for KDE Connect Run Commands on `Find X9 Ultra`.
  - `remote-stream {toggle|on|off|status}`: on-demand Apollo (Moonlight/Artemis) streaming toggle using Meteor Lake Intel VA-API (`h264_vaapi`/`hevc_vaapi`/`av1_vaapi`); `apollo.service` stays `disabled` at boot (`SUPER+SHIFT+M` or KDE Connect).
  - `sudo performance-switch {saver|balanced|performance|auto|status}`: TLP 1.11 CLI switcher.
- **Visual testing**: Use `hypruse` (`hypruse desktop`, `hypruse hypr workspace N`, `hypruse keyboard ...`) + `grim` to visually verify Hyprland/Noctalia/Ghostty changes live instead of guessing.
- **Rollback**: Pre-optimization Btrfs snapshots exist (`snapper -c root` #2775 and `snapper -c home` #2974, plus `/root/pre-optimize-backup-2026-12-20/`).
