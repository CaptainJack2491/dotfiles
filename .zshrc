# ~/.zshrc — Lean, fast Zsh (~20–30ms startup, no Oh My Zsh overhead)

# --- History ---
HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000
setopt HIST_IGNORE_ALL_DUPS HIST_FIND_NO_DUPS HIST_REDUCE_BLANKS SHARE_HISTORY APPEND_HISTORY
setopt AUTO_CD INTERACTIVE_COMMENTS

# --- Keybindings (emacs-style + history substring search on arrows) ---
bindkey -e
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey '^[[A' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search
bindkey '^[[1;5C' forward-word
bindkey '^[[1;5D' backward-word

# --- PATH (deduplicated via typeset -U) ---
export XDG_CONFIG_HOME="$HOME/.config"
export EDITOR=nvim
export VISUAL=nvim
export GOPATH="$HOME/go"
export GOROOT="/usr/lib/go"
export BAT_THEME="TwoDark"

typeset -U path PATH
path=(
  "$HOME/.local/bin"
  "$HOME/.opencode/bin"
  "$HOME/.cargo/bin"
  "$HOME/.lmstudio/bin"
  "$GOPATH/bin"
  "/usr/lib/jvm/java-21-openjdk/bin"
  $path
)
[ -f "$HOME/.config/vite-plus/env" ] && . "$HOME/.config/vite-plus/env"

# --- Fast cached completions (rebuild dump at most once per 24h) ---
autoload -Uz compinit
zcompdump="${XDG_CACHE_HOME:-$HOME/.cache}/zsh/zcompdump-${ZSH_VERSION}"
mkdir -p "${zcompdump:h}"
if [[ -f "$zcompdump" && $(find "$zcompdump" -mtime -1 2>/dev/null) ]]; then
  compinit -C -d "$zcompdump"
else
  compinit -i -d "$zcompdump"
  { zcompile "$zcompdump" } &!
fi
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|=*' 'l:|=* r:|=*'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

# --- Plugins (Arch extra packages — instant, zero framework bloat) ---
ZSH_AUTOSUGGEST_MANUAL_REBIND=1
ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE=30
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#565f89'
[ -f /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh ] && \
  source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
[ -f /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ] && \
  source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# --- FZF (Event Horizon OLED palette) ---
export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
export FZF_DEFAULT_OPTS="--height 45% --layout=reverse --border=rounded \
  --color=bg+:#172033,bg:#05070c,spinner:#7dcfff,hl:#bb9af7 \
  --color=fg:#e6edf7,header:#bb9af7,info:#7aa2f7,pointer:#7dcfff \
  --color=marker:#73daca,fg+:#ffffff,prompt:#7dcfff,hl+:#7dcfff,border:#23304a"

# --- Tools ---
command -v zoxide >/dev/null 2>&1 && eval "$(zoxide init zsh)"
command -v starship >/dev/null 2>&1 && eval "$(starship init zsh)"

# --- Functions ---
fcd() {
  local dir
  dir=$(fd --full-path "$(pwd)" -t d | fzf) && z "$dir"
}

wcp() {
  {
    for file in "$@"; do
      if [[ -f "$file" ]]; then
        echo "$file"
        cat "$file"
        echo "======"
      else
        echo "Warning: '$file' is not a valid file. Skipping." >&2
      fi
    done
  } | wl-copy
  echo "Copied contents of ${#@} file(s) to the clipboard."
}

# --- Aliases ---
alias vi="nvim"
alias vim="nvim"
alias cd="z"
alias ls="eza --icons=auto --group-directories-first"
alias ll="eza -la --icons=auto --group-directories-first --git"
alias lt="eza --tree --level=2 --icons=auto"
alias cat="bat --paging=never"
alias up="tailscale up"
alias down="tailscale down"
alias vpnexit="sudo tailscale up --exit-node=spain-vps --exit-node-allow-lan-access"
alias vpnreset="sudo tailscale up --reset"
alias S="sudo pacman -S"
alias F="sudo pacman -Fy"
alias pdf="zathura"
alias hconf="cd ~/dotfiles/.config/hypr && nvim hyprland.lua"
alias music_reset="systemctl --user restart pipewire-pulse pipewire wireplumber"
alias mkt='cd "$(mktemp -d)"'
alias sv="source .venv/bin/activate"
alias status="agent-status"
alias pwr="sudo performance-switch"

# --- Fastfetch on fresh login shells only (not every nested tmux/subshell) ---
if [[ -o login && -t 1 && -z "${TMUX:-}" ]] && command -v fastfetch >/dev/null 2>&1; then
  fastfetch
fi
