## Tools
eval "$(starship init zsh)"
eval "$(mise activate zsh)"
eval "$(fzf --zsh)"

## Plugins
source $(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source $(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source $(brew --prefix)/share/zsh-history-substring-search/zsh-history-substring-search.zsh
bindkey '^[[A' history-substring-search-up    # up arrow
bindkey '^[[B' history-substring-search-down  # down arrow

## History
export HISTSIZE=10000
export SAVEHIST=10000
setopt SHARE_HISTORY


## Autocomplete
FPATH=$(brew --prefix)/share/zsh-completions:$FPATH
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}=A-Z'        # case insensitive completion
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"  # colored completion list
zstyle ':completion:*' squeeze-slashes true              # strip slashes from path completion
zstyle ':completion::complete:*' gain-privileges 1       # complete sudo commands

## Aliases

# navigation
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

# eza
alias ls="eza --classify=auto --group-directories-first --color-scale all --icons=auto --hyperlink=auto"
alias lh='ls -d .*'
alias ll='ls -l --git'
alias la='ll -a'
alias lt='ls -T'
alias tree=lt

# bat
alias cat='bat'
alias catp='bat --style=plain'         # no line numbers or decorations
alias catn='bat --style=numbers'       # just line numbers

# git
alias lg='lazygit'
alias g='git'

# grep
alias grep='grep --color=auto'
alias rg='rg --smart-case'             # case insensitive unless uppercase used

# misc
alias mkdir='mkdir -pv'
alias cp='cp -iv'                      # interactive + verbose (confirms overwrite)
alias mv='mv -iv'                      # interactive + verbose (confirms overwrite)
alias path='echo $PATH | tr ":" "\n"'  # print PATH one entry per line

# Path
export PATH="$HOME/.local/bin:$PATH"

# Machine-specific config (not in repo)
[ -f ~/.zshrc.local ] && source ~/.zshrc.local

# Secrets (not in repo)
[ -f ~/.secrets ] && source ~/.secrets
