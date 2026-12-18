typeset -U path

path=(
  "$XDG_DATA_HOME/mise/shims"(N)
  "$HOME/.local/bin"(N)
  "$HOME/.cargo/bin"(N)
  "$XDG_DATA_HOME/pnpm/bin"(N)
  "$QHOME/bin"(N)
  "$ANDROID_HOME/cmdline-tools/latest/bin"(N)
  "$ANDROID_HOME/platform-tools"(N)
  "$ANDROID_HOME/emulator"(N)
  "/Applications/Postgres.app/Contents/Versions/latest/bin"(N)
  "/opt/homebrew/bin"(N)
  "/opt/homebrew/sbin"(N)
  $path
)
