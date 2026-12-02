# Completions (before oh-my-zsh runs compinit)
typeset -U fpath
fpath=(
  "$HOME/.orbstack/shell/completions/zsh"(N)
  "/opt/homebrew/share/zsh/site-functions"(N)
  $fpath
)

# Oh-My-Zsh
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"
ZSH_COMPDUMP="$XDG_CACHE_HOME/zsh/zcompdump-${HOST}-${ZSH_VERSION}"
zstyle ':omz:update' mode reminder
zstyle ':omz:update' frequency 30
plugins=(zsh-autosuggestions)

source "$ZSH/oh-my-zsh.sh"

# Shell behavior
setopt CHASE_LINKS
WORDCHARS="*?[]~&;!$%^<>"
HISTSIZE=100000
SAVEHIST=100000

source "$XDG_CONFIG_HOME/zsh/aliases.zsh"

# Tools
eval "$(mise activate zsh)"
eval "$(zoxide init --cmd j zsh)"
