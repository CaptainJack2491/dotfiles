#!/usr/bin/env bash
#
# install.sh — deploy this repo into $HOME.
#
# It reproduces the author's layout: each managed top-level entry is exposed
# under $HOME as a symlink (e.g. ~/.config/hypr -> repo/.config/hypr,
# ~/.zshrc -> repo/.zshrc). Only git-tracked entries are managed, so
# machine-local junk and vendored files are never linked.
#
# Existing files are moved to ~/.dotfiles-backup/<timestamp>/ before being
# replaced, so this is safe to run on an existing machine. Idempotent.
#
#   ./install.sh              install
#   ./install.sh --dry-run    show what would happen, change nothing
#   DOTFILES_TARGET=/tmp/x ./install.sh   install somewhere else
#
set -euo pipefail

REPO_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
TARGET="${DOTFILES_TARGET:-$HOME}"
BACKUP_DIR="$TARGET/.dotfiles-backup"
DRY_RUN=0

usage() {
  cat <<'EOF'
Usage: ./install.sh [--dry-run]

Symlinks the tracked dotfiles in this repo into $HOME.
Existing files are moved to ~/.dotfiles-backup/<timestamp>/ first.
Set DOTFILES_TARGET to install somewhere other than $HOME.
EOF
}

for arg in "$@"; do
  case "$arg" in
    -n | --dry-run) DRY_RUN=1 ;;
    -h | --help)
      usage
      exit 0
      ;;
    *)
      echo "install.sh: unknown option '$arg'" >&2
      usage >&2
      exit 2
      ;;
  esac
done

# Repo-root files that must never be linked into $HOME.
is_meta() {
  case "$1" in
    .gitignore | .stow-local-ignore | README.md | AGENTS.md | CLAUDE.md | install.sh | bootstrap.sh | packages.txt | packages-aur.txt)
      return 0
      ;;
  esac
  return 1
}

# Derived install "units":
#   - ~/.config/<dir-or-file>
#   - ~/.local/bin/<script> (individual scripts, so third-party binaries stay local)
#   - top-level dotfiles such as ~/.zshrc
mapfile -t UNITS < <(
  git -C "$REPO_DIR" ls-files | awk -F/ '
    $1 == ".config" && NF > 1 { print ".config/" $2; next }
    $1 == ".local" && $2 == "bin" && NF > 2 { print ".local/bin/" $3; next }
    $1 == ".local" && NF > 1 { print ".local/" $2; next }
    $1 ~ /^\./ && NF == 1    { print $1 }
  ' | sort -u
)

timestamp="$(date +%Y%m%d-%H%M%S)"
linked=0
skipped=0
backed=0

for unit in "${UNITS[@]}"; do
  is_meta "$unit" && continue

  src="$REPO_DIR/$unit"
  dest="$TARGET/$unit"

  # Already linked to the right place?
  if [ -L "$dest" ] && [ "$(readlink -f -- "$dest" 2>/dev/null || true)" = "$(readlink -f -- "$src")" ]; then
    echo "  ok       $unit"
    skipped=$((skipped + 1))
    continue
  fi

  if [ "$DRY_RUN" -eq 1 ]; then
    if [ -e "$dest" ] || [ -L "$dest" ]; then
      echo "  BACKUP+link  $unit"
    else
      echo "  link         $unit"
    fi
    continue
  fi

  if [ -e "$dest" ] || [ -L "$dest" ]; then
    mkdir -p "$BACKUP_DIR/$timestamp/$(dirname -- "$unit")"
    mv -- "$dest" "$BACKUP_DIR/$timestamp/$unit"
    backed=$((backed + 1))
  fi
  mkdir -p "$(dirname -- "$dest")"
  ln -s -- "$src" "$dest"
  echo "  linked   $unit"
  linked=$((linked + 1))
done

echo
if [ "$DRY_RUN" -eq 1 ]; then
  echo "Dry run — nothing changed."
else
  echo "Done: $linked linked, $skipped already ok, $backed backed up."
  if [ "$backed" -gt 0 ]; then
    echo "Backups: $BACKUP_DIR/$timestamp"
  fi
fi
