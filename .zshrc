# Shell
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export EDITOR=nvim
export VISUAL=nvim
export PNPM_HOME="$HOME/Library/pnpm"

typeset -U path fpath
path=("$PNPM_HOME" "$HOME/go/bin" "$HOME/.local/bin" $path)
export PATH

autoload -Uz compinit
compinit

autoload -Uz edit-command-line
zle -N edit-command-line
bindkey '^X^E' edit-command-line
bindkey -M viins '^P' up-history
bindkey -M viins '^N' down-history
bindkey -M viins '^R' history-incremental-search-backward

# Aliases
alias ls='ls --color=auto'
alias ll='ls -laF'
alias mk='function _mk(){ mkdir "$1" && cd "$1"; };_mk'
alias rmds='find ~ -name .DS_Store -delete'
alias python='python3'
alias pip='pip3'

alias gam='git add . && git commit -m'
alias gf='git fetch --prune --all'
alias gg='lazygit'
alias gl='git log --oneline -n 10'

# Java
if [[ -z "$JAVA_HOME" || ! -x "$JAVA_HOME/bin/java" ]] && java_home=$(/usr/libexec/java_home 2>/dev/null); then
  export JAVA_HOME="$java_home"
fi

# Lazy-load nvm; use Homebrew Node by default.
export NVM_DIR="$HOME/.nvm"
if [[ -s /opt/homebrew/opt/nvm/nvm.sh ]]; then
  nvm() {
    unfunction nvm
    source /opt/homebrew/opt/nvm/nvm.sh --no-use || return
    [[ ! -s /opt/homebrew/opt/nvm/etc/bash_completion.d/nvm ]] || source /opt/homebrew/opt/nvm/etc/bash_completion.d/nvm
    nvm "$@"
  }

  _nvm_lazy_completion() {
    nvm --version >/dev/null || return
    _bash_complete -o default -F __nvm "$@"
  }

  compdef _nvm_lazy_completion nvm
fi

# Prompt and navigation
command -v starship >/dev/null && eval "$(starship init zsh)"

if command -v zoxide >/dev/null; then
  eval "$(zoxide init zsh)"
  alias cd='z'
fi

# Private overrides
local_sh="$HOME/.dotfiles/.local.sh"
[[ ! -s "$local_sh" ]] || source "$local_sh"

# Syntax highlighting must load last.
(( ${+ZSH_HIGHLIGHT_STYLES} )) || typeset -A ZSH_HIGHLIGHT_STYLES
ZSH_HIGHLIGHT_STYLES[path]=none
ZSH_HIGHLIGHT_STYLES[path_prefix]=none

if command -v brew >/dev/null; then
  src="${HOMEBREW_PREFIX:-$(brew --prefix)}/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
  [[ ! -s "$src" ]] || source "$src"
fi
