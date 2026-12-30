#!/bin/bash
set -e

mkdir -p "$HOME/.claude" "$HOME/.claude/skills"
stow -t "$HOME" claude
