#!/bin/bash
set -e

cd "$(dirname "$0")"

# install homebrew and the brew file
if [ ! -x /opt/homebrew/bin/brew ]; then
  bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
eval "$(/opt/homebrew/bin/brew shellenv)"
brew bundle

# stow and run install scripts
mkdir -p "$HOME/.config"
for pkg in */; do
  if [ -f "$pkg/install.sh" ]; then
    bash "$pkg/install.sh" "$@"
  else
    stow -t "$HOME" "$pkg"
  fi
done

pre-commit install
