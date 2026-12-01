# Runs for ALL zsh shells (interactive, scripts, Neovim, T3 Code, AI agents).
# Keep fast and side-effect-free: pure environment variables + canonical PATH only.

# XDG Base Directories
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_STATE_HOME="$HOME/.local/state"
export XDG_CACHE_HOME="$HOME/.cache"

# App & tool behavior
export HOMEBREW_NO_ENV_HINTS="1"

# Canonical PATH
[[ -r "$XDG_CONFIG_HOME/zsh/path.zsh" ]] && source "$XDG_CONFIG_HOME/zsh/path.zsh"
