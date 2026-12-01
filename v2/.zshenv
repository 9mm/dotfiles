# XDG Base Directories
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_STATE_HOME="$HOME/.local/state"
export XDG_CACHE_HOME="$HOME/.cache"

export HOMEBREW_NO_ENV_HINTS="1"
export RIPGREP_CONFIG_PATH="$XDG_CONFIG_HOME/ripgrep/config"

source "$XDG_CONFIG_HOME/zsh/path.zsh"
