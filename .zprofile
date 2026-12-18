# Homebrew
eval "$(/opt/homebrew/bin/brew shellenv)"

# OrbStack
source "$HOME/.orbstack/shell/init.zsh" 2>/dev/null || :

# 1Password
export SSH_AUTH_SOCK="$HOME/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock"
