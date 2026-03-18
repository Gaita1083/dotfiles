#!/usr/bin/env bash

# -------------------------------
# 	Fastfetch 
# -------------------------------
if [ -f /usr/bin/fastfetch ]; then
    fastfetch
fi

# -------------------------------
# Enable bash programmable completion features in interactive shells
# -------------------------------
if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
fi

# -------------------------------
# Check if the shell is interactive, if not EXIT!!
# -------------------------------
case $- in
    *i*) ;;
      *) return;;
esac

# -------------------------------
#	Environment Variables
# -------------------------------
export EDITOR="nvim"
export VISUAL="nvim"
export TERM=${TERM:-xterm-256color}

# -------------------------------
#	History Behaviour	
# -------------------------------
HISTSIZE=1000
HISTFILESIZE=20000
HISTCONTROL=ignoredups:erasedups:ignorespace
HISTTIMEFORMAT="%F %T"
shopt -s histappend
PROMPT_COMMAND='history -a'

# -------------------------------
#	Shell Features		
# -------------------------------
shopt -s autocd
shopt -s checkwinsize
shopt -s globstar
shopt -s cdspell
shopt -s dirspell

set -o noclobber

# -------------------------------
#	Load Aliases			
# -------------------------------
if [ -f "$HOME/.config/bash/aliases.sh" ]; then 
     source "$HOME/.config/bash/aliases.sh"
fi

# -------------------------------
#	Load Functions		
# -------------------------------
if [ -f "$HOME/.config/bash/functions.sh" ]; then
     source "$HOME/.config/bash/functions.sh"
fi

# -------------------------------
#	Manual Page Colors
# -------------------------------
export LESS_TERMCAP_mb=$'\e[38;5;167m'
export LESS_TERMCAP_md=$'\e[38;5;228m'
export LESS_TERMCAP_me=$'\e[0m'
export LESS_TERMCAP_us=$'\e[38;5;224m'
export LESS_TERMCAP_ue=$'\e[0m'
export LESS_TERMCAP_so=$'\e[38;5;63m'
export LESS_TERMCAP_se=$'\e[0m'

# -------------------------------
#	Bash Configuration
# -------------------------------
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi

# -------------------------------
# Allow ctrl-S for history navigation
# -------------------------------
[[ $- == *i* ]] && stty -ixon

# -------------------------------
# Case-insensitive completion
# -------------------------------
if [[ $iatest -gt 0 ]]; then
    bind "set completion-ignore-case on"
fi

# -------------------------------
# Show completion without double tab
# -------------------------------
if [[ $iatest -gt 0 ]]; then
    bind "set show-all-if-ambiguous On"
fi

# -------------------------------
#    User Specific Environment
# -------------------------------
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
    PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi
export PATH

# Disable bell
bind "set bell-style visible"

# -------------------------------
# 	Node Version Manager	
# -------------------------------
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"

# -------------------------------
# 	Auto Attach Tmux
# -------------------------------
#if command -v tmux >/dev/null 2>&1 && [ -z "$TMUX" ]; then
#    tmux attach -t main || tmux new -s main
#fi

# -------------------------------
#	Prompts								
# -------------------------------
command -v starship >/dev/null && eval "$(starship init bash)"
command -v zoxide >/dev/null && eval "$(zoxide init bash)"
source -- ~/.local/share/blesh/ble.sh
