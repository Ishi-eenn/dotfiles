# XDG
export XDG_CONFIG_HOME=${HOME}/.config

# zsh
export ZSHDIR=${XDG_CONFIG_HOME}/zsh

# Java
export PATH="/opt/homebrew/opt/openjdk@17/bin:$PATH"

# Python
export PATH="$HOME/Library/Python/3.10/bin:$PATH"

# nodebrew(Node)
export PATH=$HOME/.nodebrew/current/bin:$PATH
. "$HOME/.cargo/env"
