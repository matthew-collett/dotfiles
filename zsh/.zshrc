# oh-my-zsh
export ZSH="$HOME/.oh-my-zsh"
plugins=(
  git
  kubectl
)
source $ZSH/oh-my-zsh.sh

# vi mode
bindkey -v
KEYTIMEOUT=1
bindkey -M viins '^?' backward-delete-char

# ctrl-e edits the command in nvim
bindkey -M viins '^E' edit-command-line
bindkey -M vicmd '^E' edit-command-line

# ctrl-p / ctrl-n cycle history
bindkey -M viins '^P' up-line-or-beginning-search
bindkey -M viins '^N' down-line-or-beginning-search

# atuin
eval "$(atuin init zsh)"

# zoxide
eval "$(zoxide init zsh)"

# starship prompt
# hack until https://github.com/starship/starship/issues/6555 is closed
export STARSHIP_CONFIG="$HOME/.config/starship.generated.toml"
if [[ ! -e $STARSHIP_CONFIG ]] \
  || [[ $HOME/.config/starship.toml -nt $STARSHIP_CONFIG ]] \
  || [[ $HOME/.config/starship.local.toml -nt $STARSHIP_CONFIG ]]; then
  yq -p toml -o toml eval-all '. as $f ireduce ({}; . * $f)' \
    $HOME/.config/starship.toml $HOME/.config/starship.local.toml(N) > $STARSHIP_CONFIG
fi
eval "$(starship init zsh)"

# misc
alias ll="eza --no-filesize --long --color=auto --icons=auto --no-user"
alias lstr="lstr --icons"
alias vim="nvim"

# functions
awsp() {
  local p=${1:-$(aws configure list-profiles | fzf --height=40% --reverse)}
  [[ -n $p ]] || return
  export AWS_PROFILE=$p
  aws sso login --profile "$p"
}
klfd() { kubectl logs -f "deployments/$1" "${@:2}"; }
stern() {
  if [[ $# -eq 1 ]]; then
    command stern "$1" -c "$1"
  else
    command stern "$@"
  fi
}
ctx() {
  starship module kubernetes
  starship module aws
  starship module azure
  starship module gcloud
  echo
}

# zsh plugins (fzf-tab must load before plugins that wrap widgets)
source $HOMEBREW_PREFIX/opt/fzf-tab/share/fzf-tab/fzf-tab.zsh
zstyle ':completion:*' menu no
zstyle ':fzf-tab:*' use-fzf-default-opts yes
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'eza -1 --color=always $realpath'
# source $HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source $HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# machine-specific overrides
[[ -f "$HOME/.zshrc.local" ]] && source "$HOME/.zshrc.local"
