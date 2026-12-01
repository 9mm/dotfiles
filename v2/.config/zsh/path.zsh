# Canonical PATH — single source of truth, auto-deduplicated.
# Sourced by ~/.zshenv (all shells) and ~/.zprofile (restores order after /etc/zprofile path_helper).
typeset -U path PATH

path=(
  "${XDG_DATA_HOME:-$HOME/.local/share}/mise/shims"(N)
  "$HOME/.local/bin"(N)
  "$HOME/.cargo/bin"(N)
  "$HOME/Library/pnpm/bin"(N)
  "/Applications/Postgres.app/Contents/Versions/latest/bin"(N)
  "/opt/homebrew/bin"(N)
  "/opt/homebrew/sbin"(N)
  $path
  "$HOME/.orbstack/bin"(N)
)

export PATH
