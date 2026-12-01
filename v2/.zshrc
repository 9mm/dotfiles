# Runs for interactive zsh shells only.

# Ensure XDG zsh cache directory exists before Oh-My-Zsh runs compinit
[[ -d "${XDG_CACHE_HOME:-$HOME/.cache}/zsh" ]] || mkdir -p "${XDG_CACHE_HOME:-$HOME/.cache}/zsh"

# Completion paths (must be added to fpath before oh-my-zsh.sh runs compinit)
typeset -U fpath
fpath=(
  "/opt/homebrew/share/zsh/site-functions"(N)
  "$HOME/.orbstack/shell/completions/zsh"(N)
  $fpath
)

# Oh-My-Zsh (lean)
export ZSH="$HOME/.oh-my-zsh"
export ZSH_THEME="robbyrussell"
export ZSH_COMPDUMP="${XDG_CACHE_HOME:-$HOME/.cache}/zsh/zcompdump-${HOST}-${ZSH_VERSION}"
zstyle ':omz:update' mode auto
zstyle ':omz:update' frequency 14
plugins=(zsh-autosuggestions)

source "$ZSH/oh-my-zsh.sh"

# Interactive shell behavior
setopt CHASE_LINKS
export WORDCHARS="*?[]~&;!$%^<>"
export HISTSIZE=100000
export SAVEHIST=100000
export HISTFILE="$HOME/.zsh_history"

# Tool hooks
(( $+commands[mise] )) && eval "$(mise activate zsh)"
(( $+commands[zoxide] )) && eval "$(zoxide init --cmd j zsh)"
