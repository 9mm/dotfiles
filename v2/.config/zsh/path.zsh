typeset -U path

path=(
  "$XDG_DATA_HOME/mise/shims"(N)
  "$HOME/.local/bin"(N)
  "$HOME/.cargo/bin"(N)
  "$XDG_DATA_HOME/pnpm/bin"(N)
  "/Applications/Postgres.app/Contents/Versions/latest/bin"(N)
  "/opt/homebrew/bin"(N)
  "/opt/homebrew/sbin"(N)
  $path
)
