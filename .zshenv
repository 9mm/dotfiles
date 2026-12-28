# XDG Base Directories
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_STATE_HOME="$HOME/.local/state"
export XDG_CACHE_HOME="$HOME/.cache"

export HOMEBREW_NO_ENV_HINTS="1"
export RIPGREP_CONFIG_PATH="$XDG_CONFIG_HOME/ripgrep/config"
export ANDROID_HOME="$HOME/Library/Android/sdk"
export QHOME="$XDG_DATA_HOME/kx"
export QCFG="$XDG_CONFIG_HOME/kx/config"
export KX_UPLOAD_TELEMETRY="NO"
export TEST_DATABASE_URL="postgres://postgres@127.0.0.1:5433/postgres"

source "$XDG_CONFIG_HOME/zsh/path.zsh"
