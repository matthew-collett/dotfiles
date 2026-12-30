#!/bin/bash
set -e

mkdir -p "$HOME/.config/omniwm" "$HOME/.config/omniwm/shell" "$HOME/.config/omniwm/shell/fonts"
# manually copy fonts - omni rejects linked fonts
cp "$HOME/Library/Fonts/JetBrainsMonoNLNerdFont-"{Regular,Medium,SemiBold}.ttf "$HOME/.config/omniwm/shell/fonts/"
stow -t "$HOME" omniwm
