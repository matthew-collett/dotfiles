#!/bin/bash
set -e

if [ "$1" = "--vault" ]; then
  vault="$2"
fi
if [ ! -d "$vault" ]; then
  echo "skipping obsidian: no vault at '$vault'"
  exit 0
fi

mkdir -p "$vault/.obsidian" "$vault/plans"
stow -t "$vault" obsidian
