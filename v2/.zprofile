# Runs for login shells, right after macOS /etc/zprofile (path_helper).

# Homebrew environment (HOMEBREW_PREFIX, HOMEBREW_CELLAR, HOMEBREW_REPOSITORY, INFOPATH)
[[ -x /opt/homebrew/bin/brew ]] && eval "$(/opt/homebrew/bin/brew shellenv zsh)"

# Re-apply canonical PATH order after path_helper pushes /usr/bin to the front
[[ -r "${XDG_CONFIG_HOME:-$HOME/.config}/zsh/path.zsh" ]] && source "${XDG_CONFIG_HOME:-$HOME/.config}/zsh/path.zsh"
