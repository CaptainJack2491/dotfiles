#!/usr/bin/env bash
#
# bootstrap.sh — set up a fresh Arch machine from this repo.
#
#   - installs the official packages in packages.txt
#   - installs the AUR packages in packages-aur.txt (needs yay or paru)
#   - installs oh-my-zsh
#   - links the dotfiles (install.sh)
#   - installs tmux plugins via TPM
#
# Safe to re-run. Requires: Arch Linux, sudo, an AUR helper for the AUR step.
#
set -euo pipefail

REPO_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
cd "$REPO_DIR"

log() { printf '\n\033[1;34m==> %s\033[0m\n' "$*"; }
die() {
  printf '\033[1;31merror:\033[0m %s\n' "$*" >&2
  exit 1
}

[[ -f packages.txt ]] || die "run this from the repo (packages.txt not found)"

# --- 1. Official packages ----------------------------------------------------
log "Installing official packages (pacman)"
mapfile -t PKGS < <(grep -vE '^[[:space:]]*(#|$)' packages.txt)
sudo pacman -S --needed --noconfirm "${PKGS[@]}"

# --- 2. AUR packages ---------------------------------------------------------
if [[ -s packages-aur.txt ]]; then
  log "Installing AUR packages"
  AUR_HELPER="$(command -v yay || command -v paru || true)"
  if [[ -z "$AUR_HELPER" ]]; then
    die "no AUR helper (yay/paru) found.
  Install one first:
    sudo pacman -S --needed base-devel git
    git clone https://aur.archlinux.org/yay.git && (cd yay && makepkg -si)"
  fi
  mapfile -t AUR_PKGS < <(grep -vE '^[[:space:]]*(#|$)' packages-aur.txt)
  "$AUR_HELPER" -S --needed --noconfirm "${AUR_PKGS[@]}"
fi

# --- 3. oh-my-zsh (.zshrc sources it) ---------------------------------------
log "Installing oh-my-zsh"
if [[ ! -d "$HOME/.oh-my-zsh" ]]; then
  RUNZSH=no CHSH=no KEEP_ZSHRC=yes \
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
else
  echo "already installed"
fi

# --- 4. Link the dotfiles ----------------------------------------------------
log "Linking dotfiles"
"$REPO_DIR/install.sh"

# --- 5. tmux plugins via TPM -------------------------------------------------
log "Installing tmux plugins (TPM)"
TPM="$HOME/.config/tmux/plugins/tpm"
if [[ ! -d "$TPM" ]]; then
  git clone --depth 1 https://github.com/tmux-plugins/tpm "$TPM"
fi
"$TPM/bin/install_plugins" || echo "(run 'tmux' then prefix + I if plugins are missing)"

# --- 6. Default shell --------------------------------------------------------
if [[ "$(getent passwd "$USER" | cut -d: -f7)" != "$(command -v zsh)" ]]; then
  log "Setting zsh as the default shell"
  chsh -s "$(command -v zsh)" || echo "(could not chsh; do it manually)"
fi

log "Done."
echo "Log out and back in (or restart Hyprland) to pick everything up."
