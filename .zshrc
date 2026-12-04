setopt COMBINING_CHARS

if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  . "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Env
ZSH="${HOME}/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"
ZSH_COMPDUMP="${HOME}/.cache/.zcompdump-${ZSH_VERSION}"
ZSH_AUTOSUGGEST_STRATEGY=("history" "completion")
ZOXIDE_CMD_OVERRIDE="cd"
FZF_DEFAULT_OPTS="${FZF_DEFAULT_OPTS} --color=fg:-1,fg+:#cfc9c2,bg:-1,bg+:#515C7E --color=hl:#9ece6a,hl+:#73DACA,info:#C0CAF5,marker:#7dcfff --color=prompt:#BB9AF7,spinner:#ff9e64,pointer:#e0af68,header:#C0CAF5 --color=gutter:#515C7E,border:#414868,separator:#414868,label:#C0CAF5 --color=query:#cfc9c2 --border='sharp' --border-label='' --preview-window='border-sharp' --padding='1' --prompt=' ' --marker=' ' --pointer=' ' --separator='-' --scrollbar='│' --info=right"

plugins=(fzf eza zoxide fzf-tab docker mise command-not-found colored-man-pages ohmyzsh-full-autoupdate zsh-autosuggestions fast-syntax-highlighting) 

zstyle ':fzf-tab:*' use-fzf-default-opts yes

zstyle ':completion:*:*:docker:*' option-stacking yes
zstyle ':completion:*:*:docker-*:*' option-stacking yes

zstyle ':omz:plugins:eza' 'git-status' yes
zstyle ':omz:plugins:eza' 'header' yes
zstyle ':omz:plugins:eza' 'icons' yes
zstyle ':omz:plugins:eza' 'show-group' yes
zstyle ':omz:plugins:eza' 'size-prefix' binary

zstyle ':omz:update' mode auto
zstyle ':omz:update' frequency 7
zstyle ':omz:update' verbose default

fpath+=${ZSH_CUSTOM:-${ZSH:-${HOME}/.oh-my-zsh}/custom}/plugins/zsh-completions/src

export ZSH FZF_DEFAULT_OPTS

source "${ZSH}/oh-my-zsh.sh"
[[ ! -f "${HOME}/.p10k.zsh" ]] || source "${HOME}/.p10k.zsh"

source <(usage g completion-init zsh)

compinit -d "$ZSH_COMPDUMP"
zrecompile -q -p "$ZSH_COMPDUMP"

# if [[ "$ZSH_SUBSHELL" -ge 1 ]]; then
#   :
# fi

## Yazi
y() {
  local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
  command yazi "$@" --cwd-file="$tmp"
  read -r cwd < "$tmp"
  if [ -d "$cwd" ] && [ "$cwd" != "$PWD" ]; then
    cd -- "$cwd"
  fi
  command rm -f -- "$tmp"
}

yadm() {
  export PYTHONWARNINGS="ignore"
  command yadm "$@"
  unset PYTHONWARNINGS
}

yay() {
  (mise deactivate; command yay "$@")
}

# Aliases
alias up="yay;yay -Yc --noconfirm"
alias cat="bat"
alias find="fd"
alias grep="rg"
alias du="dust"
alias df="duf"
alias rm="trash"

