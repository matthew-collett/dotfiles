# homebrew
eval "$(/opt/homebrew/bin/brew shellenv)"

# environment & path
typeset -U PATH
PATH="$HOME/.local/bin:$PATH"
export XDG_CONFIG_HOME="$HOME/.config"

# editors
export EDITOR=nvim
export VISUAL=nvim

# ripgrep
export RIPGREP_CONFIG_PATH="$XDG_CONFIG_HOME/ripgrep/config"

# fzf colours
export FZF_DEFAULT_OPTS="--color=16"

# opt out
export DO_NOT_TRACK=1

# better man
export MANPAGER="sh -c 'col -bx | bat -l man -p'"

# machine-specific overrides
[[ -f "$HOME/.zprofile.local" ]] && source "$HOME/.zprofile.local"
