## 9mm .dotfiles

### Basic Setup

In System Settings: enable FileVault, enable Firewall, and remap `Caps Lock` to `Control`.

```bash
# fast key repeat
defaults write NSGlobalDomain KeyRepeat -int 1
defaults write NSGlobalDomain InitialKeyRepeat -int 15

# touch id for sudo
sed "s/^#auth/auth/" /etc/pam.d/sudo_local.template | sudo tee /etc/pam.d/sudo_local

# wait for installer to finish before installing homebrew
xcode-select --install
```

Install core apps: 1Password (enable SSH Agent in `Settings > Developer`), Little Snitch, iTerm2, GitHub Desktop, OrbStack, Postgres.app.

### Homebrew

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
eval "$(/opt/homebrew/bin/brew shellenv zsh)"
brew analytics off

# core CLIs only (no node, pnpm, python, ruby, rustup, or version managers)
brew install git git-lfs mise neovim tree-sitter-cli ripgrep fzf fd jq zoxide lazygit tmux curl wget make cmake diff-so-fancy htop nono
```

### Oh-My-ZSH

```bash
RUNZSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
git clone https://github.com/zsh-users/zsh-autosuggestions "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-autosuggestions"
```

### Dotfiles & ZSH

Sign into GitHub Desktop and clone this repo to `~/Code/dotfiles`, then symlink:

```bash
mkdir -p ~/.config ~/.local/bin ~/.cache/zsh ~/.bundle ~/.gemini ~/.claude ~/.codex ~/Library/LaunchAgents

for f in .hushlogin .zshenv .zprofile .zshrc .npmrc .gemrc .rubocop.yml; do
  ln -sfn "$HOME/Code/dotfiles/$f" "$HOME/$f"
done

for d in zsh neovide mise nvim git lazygit pnpm uv ripgrep visidata; do
  ln -sfn "$HOME/Code/dotfiles/.config/$d" "$HOME/.config/$d"
done

ln -sfn "$HOME/Code/dotfiles/.bundle/config" "$HOME/.bundle/config"
ln -sfn "$HOME/Code/dotfiles/.config/agents/AGENTS.md" "$HOME/.gemini/GEMINI.md"
ln -sfn "$HOME/Code/dotfiles/.config/agents/AGENTS.md" "$HOME/.claude/CLAUDE.md"
ln -sfn "$HOME/Code/dotfiles/.config/agents/AGENTS.md" "$HOME/.codex/AGENTS.md"

for s in n build-neovide; do
  ln -sfn "$HOME/Code/dotfiles/.local/bin/$s" "$HOME/.local/bin/$s"
done

# gui app env vars
ln -sfn "$HOME/Code/dotfiles/Library/LaunchAgents/local.env.plist" "$HOME/Library/LaunchAgents/local.env.plist"
launchctl bootstrap "gui/$(id -u)" "$HOME/Library/LaunchAgents/local.env.plist"
```

Open a fresh iTerm2 tab so everything below runs on the clean `PATH`.

### Socket Firewall (sfw)

```bash
curl -fsSL -o ~/.local/bin/sfw https://github.com/SocketDev/sfw-free/releases/latest/download/sfw-free-macos-arm64
chmod +x ~/.local/bin/sfw
xattr -dr com.apple.quarantine ~/.local/bin/sfw
```

### Rust

```bash
# --no-modify-path keeps rustup out of shell dotfiles
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y --no-modify-path
rustup component add rust-analyzer
rustup toolchain install nightly --allow-downgrade
```

To update:

```bash
rustup update
```

### Runtimes (mise)

```bash
# installs node, pnpm, ruby, uv, java, flutter from ~/.config/mise/config.toml
mise install
flutter --disable-analytics
dart --disable-analytics
```

### Android SDK (no Android Studio)

```bash
# bootstrap once with the cask, then remove it once $ANDROID_HOME is self-contained
brew install --cask android-commandlinetools
mkdir -p "$ANDROID_HOME"
android --no-metrics --sdk="$ANDROID_HOME" sdk install cmdline-tools platform-tools emulator platforms/android-36 build-tools/36.1.0
brew uninstall --cask android-commandlinetools

android --no-metrics emulator create medium_phone
flutter config --android-sdk "$ANDROID_HOME"
flutter doctor --android-licenses
flutter doctor
```

### OrbStack

```bash
# hide ~/OrbStack volume from Finder and sidebar
orb config set mount_hide_shared true
```

### Neovide from source

Clone `https://github.com/neovide/neovide` to `~/Code/neovide`, then build and install `/Applications/Neovide.app` (bakes `~/.config/neovide/Neovide.icns` into the bundle):

```bash
build-neovide
```

Launch with `n` (configured via `~/.config/neovide/config.toml`).
