#!/bin/bash
set -e

mkdir -p "$HOME/.config/tuios"
stow -t "$HOME" tuios
