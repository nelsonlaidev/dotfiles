# PATH
typeset -U path PATH

# Homebrew
if [[ -z "$HOMEBREW_PREFIX" ]]; then
	eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# Bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# OpenCode
export PATH="$HOME/.opencode/bin:$PATH"

# Go
export PATH="${GOPATH:-$HOME/go}/bin:$PATH"

# Flutter
export PATH="$HOME/Developer/flutter/bin:$PATH"

# Android
export ANDROID_HOME="$HOME/Library/Android/sdk"
export PATH="$ANDROID_HOME/emulator:$PATH"
export PATH="$ANDROID_HOME/platform-tools:$PATH"
export PATH="$ANDROID_HOME/cmdline-tools/latest/bin:$PATH"

# libpq
export PATH="$HOMEBREW_PREFIX/opt/libpq/bin:$PATH"

# uv
export PATH="$HOME/.local/bin:$PATH"

# History
HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=10000

setopt HIST_IGNORE_SPACE
setopt HIST_IGNORE_DUPS
setopt SHARE_HISTORY

# Word navigation
autoload -Uz select-word-style
select-word-style normal

# History prefix search
autoload -Uz up-line-or-beginning-search
autoload -Uz down-line-or-beginning-search

zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search

bindkey '^[[A' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search

# Completions
autoload -Uz compinit
compinit

zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list \
	'm:{[:lower:][:upper:]}={[:upper:][:lower:]}' \
	'r:|=*' \
	'l:|=* r:|=*'

# Bun completions
[[ -s "$BUN_INSTALL/_bun" ]] && source "$BUN_INSTALL/_bun"

# mise
if (($+commands[mise])); then
	eval "$(mise activate zsh)"
fi

# zoxide
if (($+commands[zoxide])); then
	eval "$(zoxide init zsh --cmd cd)"
fi

# Aliases
alias cz='czg'
alias bdump='brew bundle dump --brews --casks --taps --cargo --force'

# Git aliases
alias g='git'
alias ga='git add'
alias gaa='git add --all'
alias gc='git commit --verbose'
alias gcmsg='git commit --message'
alias gp='git push'
alias gl='git pull'
alias gst='git status'
alias gd='git diff'
alias gf='git fetch'
alias gb='git branch'
alias gco='git checkout'
alias gsw='git switch'

# eza
if (($+commands[eza])); then
	alias ls='eza --icons=auto --group-directories-first'
	alias ll='ls -l --git'
	alias la='ls -la --git'
	alias lt='ls --tree --level=2'
	alias tree='ls --tree'
fi

# Starship
if (($+commands[starship])); then
	eval "$(starship init zsh)"
fi

# Zsh autosuggestions
source "$HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh"

# Zsh syntax highlighting
source "$HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
