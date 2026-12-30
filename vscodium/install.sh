#!/bin/bash
set -e

user="$HOME/Library/Application Support/VSCodium/User"
mkdir -p "$user"
stow -d vscodium -t "$user" user

# no-clown-fiesta is not on Open VSX, so build and install it
cd vscodium/no-clown-fiesta
npx --yes @vscode/vsce package --skip-license -o no-clown-fiesta.vsix
codium --install-extension no-clown-fiesta.vsix --force
