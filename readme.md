## 9mm .dotfiles

### Neovim + Neovide

<img src="screenshots/home.png" width="100%" alt="Neovim + Neovide">

<div>
  <img src="screenshots/mode-n.png" width="49%" alt="lualine.nvim">
  <img src="screenshots/mode-i.png" width="49%" alt="lualine.nvim">
  <!-- <img src="screenshots/mode-r.png" width="49%" alt="lualine.nvim"> -->
</div>
<div>
  <img src="screenshots/ls.png" width="49%" alt="lazy.nvim">
  <img src="screenshots/mm.png" width="49%" alt="mason.nvim">
</div>
<div>
  <img src="screenshots/cmp.png" width="49%" alt="LSP + nvim-cmp">
  <img src="screenshots/undo.png" width="49%" alt="undotree">
</div>
<div>
  <img src="screenshots/cp.png" width="49%" alt="ccc.nvim">
  <img src="screenshots/fe.png" width="49%" alt="mini.files">
</div>
<div>
  <img src="screenshots/iterm.png" width="49%" alt="vim-floaterm + oh-my-zsh">
  <img src="screenshots/iterm2.png" width="49%" alt="vim-floaterm + oh-my-zsh">
</div>
<div>
  <img src="screenshots/lspc.png" width="49%" alt="lsp-config">
  <img src="screenshots/lz.png" width="49%" alt="vim-floaterm + lazygit">
</div>
<div>
  <img src="screenshots/lz2.png" width="49%" alt="vim-floaterm + lazygit">
  <img src="screenshots/gg.png" width="49%" alt="telescope.nvim">
</div>
<div>
  <img src="screenshots/q.png" width="49%" alt="telescope.nvim">
  <img src="screenshots/telescope.png" width="49%" alt="telescope.nvim">
</div>
<div>
  <img src="screenshots/ts.png" width="49%" alt="treesitter playground">
  <img src="screenshots/cmp2.png" width="49%" alt="LSP + nvim-cmp">
</div>
<div>
  <img src="screenshots/wk.png" width="49%" alt="which-key.nvim">
  <img src="screenshots/car.png" width="49%" alt="cellular-automaton.nvim">
</div>

### Cool Features

* A Neovim/Vim config with full LSP support that I have refined for 15+ years
* Fullscreen overlay terminal with `<c-i>`
* ZSH autosuggestions with `<c-e>`
* Zoxide jump to common directories with `j <partial name>`
* Lots of Mac optimizations & supply-chain hardening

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

# core OS/native CLIs only (language runtimes and ecosystem CLIs live in mise)
brew install git git-lfs mise neovim tree-sitter-cli ripgrep fzf fd jq zoxide lazygit tmux curl wget make cmake diff-so-fancy htop nono rlwrap
```

### Oh-My-ZSH

```bash
RUNZSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
git clone https://github.com/zsh-users/zsh-autosuggestions "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-autosuggestions"
```

### Dotfiles & ZSH

Sign into GitHub Desktop and clone this repo to `~/Code/dotfiles`, then symlink:

```bash
mkdir -p ~/.config ~/.local/bin ~/.local/state/q ~/.cache/zsh ~/.bundle ~/.agents ~/.gemini/config ~/.claude/skills ~/.codex ~/Library/LaunchAgents

for f in .hushlogin .zshenv .zprofile .zshrc .npmrc .gemrc .rubocop.yml; do
  ln -sfn "$HOME/Code/dotfiles/$f" "$HOME/$f"
done

for d in agents zsh neovide mise nvim git lazygit pnpm uv ripgrep visidata nono yt-dlp kx postgres hide-ax-icon; do
  ln -sfn "$HOME/Code/dotfiles/.config/$d" "$HOME/.config/$d"
done

ln -sfn "$HOME/Code/dotfiles/.bundle/config" "$HOME/.bundle/config"
ln -sfn "$HOME/Code/dotfiles/.config/agents/AGENTS.md" "$HOME/.gemini/GEMINI.md"
ln -sfn "$HOME/Code/dotfiles/.config/agents/AGENTS.md" "$HOME/.claude/CLAUDE.md"
ln -sfn "$HOME/Code/dotfiles/.config/agents/AGENTS.md" "$HOME/.codex/AGENTS.md"
ln -sfn "$HOME/Code/candyland/skills" "$HOME/.gemini/config/skills"
ln -sfn "$HOME/Code/candyland/skills" "$HOME/.agents/skills"
for d in "$HOME/Code/candyland/skills"/*; do
  ln -sfn "$d" "$HOME/.claude/skills/$(basename "$d")"
done

for s in n build-neovide build-hide-ax-icon agy; do
  ln -sfn "$HOME/Code/dotfiles/.local/bin/$s" "$HOME/.local/bin/$s"
done

# gui app env vars
ln -sfn "$HOME/Code/dotfiles/Library/LaunchAgents/local.env.plist" "$HOME/Library/LaunchAgents/local.env.plist"
launchctl bootstrap "gui/$(id -u)" "$HOME/Library/LaunchAgents/local.env.plist"
```

Open a fresh iTerm2 tab so everything below runs on the clean `PATH`.

### Rust

```bash
# --no-modify-path keeps rustup out of shell dotfiles
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y --no-modify-path
source "$XDG_CONFIG_HOME/zsh/path.zsh"
rustup component add rust-analyzer
rustup toolchain install nightly --allow-downgrade
```

To update:

```bash
rustup update
```

### Runtimes & Global Tools (mise)

```bash
# installs language runtimes and ecosystem CLIs (sfw, mcp-remote, yt-dlp, etc.) from ~/.config/mise/config.toml
mise install
eval "$(mise hook-env -s zsh)"
flutter --disable-analytics
dart --disable-analytics
```

### Android SDK (no Android Studio)

```bash
# bootstrap once with the cask, then remove it once $ANDROID_HOME is self-contained
brew install --cask android-commandlinetools
mkdir -p "$ANDROID_HOME"
android --no-metrics --sdk="$ANDROID_HOME" sdk install cmdline-tools/latest platform-tools emulator platforms/android-36 build-tools/36.1.0
brew uninstall --cask android-commandlinetools

source "$XDG_CONFIG_HOME/zsh/path.zsh"
android --no-metrics emulator create medium_phone
flutter config --android-sdk "$ANDROID_HOME"
flutter doctor --android-licenses
flutter doctor
```

### Agent Sandbox (nono + T3 Code)

```bash
brew install --cask antigravity-cli claude-code codex
cp ~/.config/nono/groups.example ~/.config/nono/groups

# allow xcodebuild SwiftPM resolution inside nono (macOS forbids nested Seatbelt sandboxes; leaves Xcode.app untouched)
defaults write com.apple.dt.xcodebuild IDEPackageSupportDisableManifestSandbox -bool YES
defaults write com.apple.dt.xcodebuild IDEPackageSupportDisablePluginExecutionSandbox -bool YES
```

Edit `~/.config/nono/groups` to list related repos (gitignored), then point T3 Code's sandboxed provider binaries at `~/.config/nono/bin/{agy,claude,codex}` and the unsandboxed Antigravity provider at `~/.local/bin/agy` (shared wrapper that preserves `useG1Credits: true` across T3 launches for both sandboxed and unsandboxed sessions).

### OrbStack

```bash
# hide ~/OrbStack volume from Finder and sidebar
orb config set mount_hide_shared true
orb config set app.start_at_login true

# RAM-backed Postgres 19 test server (wired via TEST_DATABASE_URL in .zshenv)
docker run -d --name pg-test --restart unless-stopped \
  -p 127.0.0.1:5433:5432 \
  --shm-size=1g \
  -e POSTGRES_HOST_AUTH_METHOD=trust \
  --tmpfs /var/lib/postgresql:rw,size=4g \
  postgres:19 \
  -c fsync=off -c synchronous_commit=off -c full_page_writes=off \
  -c wal_level=minimal -c max_wal_senders=0 \
  -c max_connections=500 -c shared_buffers=512MB
```

### Postgres.app

Append the dotfiles override include to Postgres.app's `postgresql.conf` (disables production crash-durability overhead to prevent heavy SSD write amplification during local parallel test DB runs):

```bash
echo "include_if_exists = '$HOME/.config/postgres/local.conf'" >> "$HOME/Library/Application Support/Postgres/var-19/postgresql.conf"
```

### KDB-X (q)

Download `m64.zip` from `portal.dl.kx.com` (`Raw Assets > kdb-x > kdb-x`) and grab your base64 `kc.lic` from the KX Developer Center:

```bash
mkdir -p "$QHOME"/{bin,q,lib,mod/kx}
unzip -p ~/Downloads/m64.zip m64/q > "$QHOME/bin/q"
chmod 755 "$QHOME/bin/q"
xattr -c "$QHOME/bin/q"
printf '%s' '<BASE64_KC_LIC>' | base64 -d > "$QHOME/kc.lic"
chmod 600 "$QHOME/kc.lic"
```

Telemetry is disabled via `~/.config/kx/config` (`QCFG`) and `KX_UPLOAD_TELEMETRY=NO` in `.zshenv`.

### Experimental NS Changes (macOS 27.3+)

`hide-ax-icon` hides the macOS 27.3+ System & App Protection Override fallback menu bar icon (`AXVisualSupportAgent`) without a third-party app. It flips `AXVisualSupportAgent` from `isAllowed = true` to `false` in `~/Library/Group Containers/group.com.apple.controlcenter/Library/Preferences/group.com.apple.controlcenter.plist` (`trackedApplications`), triggering a live `MenuBarAgent` transition that drops the icon.

Build the Swift binary from `~/.config/hide-ax-icon/main.swift` into `~/.local/bin/hide-ax-icon` and enable the LaunchAgent:

```bash
build-hide-ax-icon
ln -sfn "$HOME/Code/dotfiles/Library/LaunchAgents/local.hide-ax-icon.plist" "$HOME/Library/LaunchAgents/local.hide-ax-icon.plist"
launchctl bootstrap "gui/$(id -u)" "$HOME/Library/LaunchAgents/local.hide-ax-icon.plist"
```

Then grant Full Disk Access to `~/.local/bin/hide-ax-icon` in System Settings > Privacy & Security > Full Disk Access (press `Cmd+Shift+G` in the file picker). The LaunchAgent auto-hides the icon at login and whenever macOS recreates it (wake, display change, or app restart). If you edit `main.swift` and rebuild, toggle Full Disk Access off and back on once.

```bash
hide-ax-icon         # hide icon once
hide-ax-icon status  # inspect current state
hide-ax-icon revert  # restore macOS defaults
hide-ax-icon watch   # run event-driven watcher (used by LaunchAgent)
```

### Neovide from source

Clone `https://github.com/neovide/neovide` to `~/Code/neovide`, then build and install `/Applications/Neovide.app` (bakes `~/.config/neovide/Neovide.icns` into the bundle):

```bash
build-neovide
```

Launch with `n` (configured via `~/.config/neovide/config.toml`).

### Fonts

Install the fonts in `Library/Fonts` (plus JetBrainsMono Nerd Font for Neovide).
