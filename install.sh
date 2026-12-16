#!/bin/bash
# Set up this terminal on a Mac. Safe to run again.
#   ./install.sh          everything
#   ./install.sh --links  only link the config files
# Anything already in the way is moved to ~/.dotfiles-backup/<date>, never deleted.
set -euo pipefail
repo=$(cd "$(dirname "$0")" && pwd)
backup="$HOME/.dotfiles-backup/$(date +%Y-%m-%d-%H%M%S)"

link() { # link <file in repo> <destination>
  local src="$repo/$1" dst="$2"
  [ "$dst" -ef "$src" ] && return
  if [ -e "$dst" ] || [ -L "$dst" ]; then
    mkdir -p "$backup$(dirname "${dst#"$HOME"}")"
    mv "$dst" "$backup${dst#"$HOME"}"
    echo "moved old ${dst/#$HOME/~} to ${backup/#$HOME/~}"
  fi
  mkdir -p "$(dirname "$dst")"
  ln -s "$src" "$dst"
  echo "linked ${dst/#$HOME/~}"
}

clone() { [ -d "$2" ] || git clone -q --depth 1 --recurse-submodules "https://github.com/$1" "$2"; }

if [ "${1:-}" != "--links" ]; then
  if ! command -v brew >/dev/null; then
    echo "Install Homebrew first: https://brew.sh" >&2; exit 1
  fi
  brew bundle --file="$repo/Brewfile" || echo "Some packages did not install (often an app you already installed by hand). Carrying on."

  omz="$HOME/.oh-my-zsh"
  clone ohmyzsh/ohmyzsh "$omz"
  clone zsh-users/zsh-autosuggestions "$omz/custom/plugins/zsh-autosuggestions"
  clone zdharma-continuum/fast-syntax-highlighting "$omz/custom/plugins/fast-syntax-highlighting"
  clone jscutlery/nx-completion "$omz/custom/plugins/nx-completion"

  gh extension install dlvhdr/gh-dash 2>/dev/null || true

  # Theme packages listed in .config/yazi/package.toml
  YAZI_CONFIG_HOME="$repo/.config/yazi" command ya pkg install >/dev/null 2>&1 || true

  # Faster key repeat (takes effect after logging out and back in)
  defaults write -g InitialKeyRepeat -int 15
  defaults write -g KeyRepeat -int 2

  tp="$HOME/.local/share/tmux/plugins"
  clone tmux-plugins/tmux-resurrect "$tp/tmux-resurrect"
  clone tmux-plugins/tmux-continuum "$tp/tmux-continuum"
fi

link .config/.zshrc "$HOME/.zshrc"
for d in nvim tmux ghostty atuin pgcli mise starship.toml git/config git/ignore lazygit lazydocker yazi btop gh-dash; do
  link ".config/$d" "$HOME/.config/$d"
done
link .config/tmux/tmux-sessionizer "$HOME/.local/bin/tmux-sessionizer"
link claude/statusline-command.sh "$HOME/.claude/statusline-command.sh"
link claude/notify.sh "$HOME/.claude/notify.sh"

# Add the status line and notifications to Claude Code, keeping its other settings
settings="$HOME/.claude/settings.json"
[ -f "$settings" ] || echo '{}' > "$settings"
merged=$(jq -s '.[0] * .[1]' "$settings" "$repo/claude/settings.shared.json")
printf '%s\n' "$merged" > "$settings"

echo "Done. Put your name, email and signing key in ~/.gitconfig, then open a new Ghostty window."
