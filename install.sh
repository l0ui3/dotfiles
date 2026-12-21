#!/bin/bash
# Set up a fresh macOS install: Homebrew, the packages in Brewfile,
# and symlinks for the zsh and Starship configs. Safe to re-run.
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [[ "$(uname)" != "Darwin" ]]; then
  echo "This script is for macOS only." >&2
  exit 1
fi

# ── Homebrew ─────────────────────────────────────────────────────────
find_brew() {
  if command -v brew >/dev/null 2>&1; then
    command -v brew
  elif [[ -x /opt/homebrew/bin/brew ]]; then
    echo /opt/homebrew/bin/brew
  elif [[ -x /usr/local/bin/brew ]]; then
    echo /usr/local/bin/brew
  fi
}

BREW="$(find_brew)"
if [[ -z "$BREW" ]]; then
  echo "==> Installing Homebrew"
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  BREW="$(find_brew)"
fi
eval "$("$BREW" shellenv)"

# ── Packages ─────────────────────────────────────────────────────────
echo "==> Installing packages from Brewfile"
brew bundle --file="$DOTFILES/Brewfile"

# ── Symlinks ─────────────────────────────────────────────────────────
# link <file in repo> <destination>; an existing file is moved aside first.
link() {
  local src="$DOTFILES/$1" dst="$2"
  mkdir -p "$(dirname "$dst")"
  if [[ -L "$dst" && "$(readlink "$dst")" == "$src" ]]; then
    echo "    ok      $dst"
    return
  fi
  if [[ -e "$dst" || -L "$dst" ]]; then
    local backup="$dst.backup.$(date +%Y%m%d%H%M%S)"
    mv "$dst" "$backup"
    echo "    backup  $dst -> $backup"
  fi
  ln -s "$src" "$dst"
  echo "    link    $dst -> $src"
}

echo "==> Linking configs"
link zsh/zshrc              "$HOME/.zshrc"
link starship/starship.toml "$HOME/.config/starship.toml"

echo "==> Done. Open a new terminal tab or run: exec zsh"
