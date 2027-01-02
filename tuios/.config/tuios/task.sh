#!/usr/bin/env bash
set -eE
trap 'read -rp "Failed, press Enter"' ERR
root=~/.local/share/tuios/worktrees

pick() { find "$1" -mindepth 2 -maxdepth 2 -name .git -exec dirname {} \; | fzf -d / --with-nth -1; }

add_worktree() {
  wt=$root/$2/$(basename "$1")
  git -C "$1" fetch -q origin
  git -C "$1" worktree add -q --no-track -b "feat-$2" "$wt" origin/HEAD
}

case $1 in
  new)
    read -rp "Jira key: " key
    read -rp "Name: " name
    repo=$(git rev-parse --show-toplevel 2> /dev/null || pick .)
    add_worktree "$repo" "$key"
    tuios switch-session -s "$TUIOS_SESSION" --create --cwd "$wt" "$key"
    tuios set-session-name -s "$key" "$name"
    ;;
  add)
    main=$(dirname "$(git rev-parse --path-format=absolute --git-common-dir)")
    repo=$(pick "$(dirname "$main")")
    add_worktree "$repo" "$TUIOS_SESSION"
    ws=$(tuios new-window --workspace new --cwd "$wt" --json | jq -r .workspace)
    tuios select-workspace "$ws"
    ;;
  close)
    read -rp "Close $TUIOS_SESSION? [y/N] " answer
    [ "$answer" = y ] || exit 0
    for wt in "$root/$TUIOS_SESSION"/*; do
      [ -d "$wt" ] || continue
      repo=$(git -C "$wt" rev-parse --path-format=absolute --git-common-dir)
      git -C "$wt" worktree remove --force "$wt"
      git --git-dir="$repo" branch -D "feat-$TUIOS_SESSION"
    done
    rmdir "$root/$TUIOS_SESSION" 2> /dev/null || true
    other=$(tuios ls --json | jq -r --arg s "$TUIOS_SESSION" 'map(select(.name != $s)) | max_by(.last_active) | .name // empty')
    [ -z "$other" ] || tuios switch-session -s "$TUIOS_SESSION" "$other"
    tuios kill-session "$TUIOS_SESSION"
    ;;
esac
