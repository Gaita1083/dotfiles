# ----------------------------------
#	GENERAL ALIASES
# ----------------------------------

alias ebrc='edit ~/.bashrc'
alias help='less ~/.bashrc_help'
alias date='date "+%Y-%m-%d %A %T %Z"'

alias cp='cp -i'
alias mv='mv -i'
alias rm='trash -v'
alias mkdir='mkdir -p'

alias vi='nvim'
alias svi='sudo vi'

alias mktar='tar -cvf'
alias mkbz2='tar -cvjf'
alias mkgz='tar -cvzf'
alias untar='tar -xvf'
alias unbz2='tar -xvjf'
alias ungz='tar -xvzf'

# -------------------------------
# Packages
# -------------------------------
alias install='sudo dnf install'
alias remove='sudo dnf remove'
alias update='sudo dnf update'
alias searchpkg='dnf search'

# -------------------------------
#     Config editing
# -------------------------------
alias bashrc='nvim ~/.bashrc'
alias aliases='nvim ~/.config/bash/aliases.sh'
alias funcs='nvim ~/.config/bash/functions.sh'

# -------------------------------
# 	Navigation
# -------------------------------
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'
alias ......='cd ../../../../..'
alias ~='cd ~'
alias c='clear'

# -------------------------------
# 	Searching
# -------------------------------
if command -v rg >/dev/null; then
    alias grep='rg'
    alias search='rg'
fi

# -------------------------------
# 	Directory listing
# -------------------------------
if command -v eza >/dev/null; then
    alias ls='eza --icons'
    alias ll='eza -lh --icons'
    alias la='eza -lha --icons'
    alias lt='eza --tree --level=2 --icons'
else
    alias ls='ls --color=auto'
    alias ll='ls -lh'
    alias la='ls -lha'
fi

# -------------------------------
#     Smart directory jumping
# -------------------------------
if command -v zoxide >/dev/null; then
    alias cd='z'
fi

# -------------------------------
#	Git
# -------------------------------
alias g='git'
alias gs='git status'
alias ga='git add'
alias gaa='git add .'
alias gc='git commit'
alias gcm='git commit -m'
alias gp='git push'
alias gl='git pull'
alias gco='git checkout'
alias gb='git branch'

# -------------------------------
# 	System
# -------------------------------
alias df='df -h'
alias du='du -h'
alias free='free -h'
alias psa='ps auxf'

# -------------------------------
# Networking
# -------------------------------
alias ports='ss -tulnp'
alias myip='curl ifconfig.me'

# -------------------------------
# Docker
# -------------------------------
alias dc='docker container'
alias di='docker image'
alias dv='docker volume'
alias dn='docker network'

alias dps='docker ps'
alias dpa='docker ps -a'
alias dstop='docker stop'
alias drm='docker rm'
alias drmf='docker rm -f'

alias dimg='docker images'
alias drmi='docker rmi'
alias dprune='docker system prune'
alias dprunea='docker system prune -a'

alias dbuild='docker build -t'
alias drun='docker run -it'
alias drund='docker run -d'

alias dlog='docker logs'
alias dlogf='docker logs -f'
alias dinspect='docker inspect'

alias dcud='docker compose up -d'
alias dcd='docker compose down'
alias dclf='docker compose logs -f'
alias dcb='docker compose build'


# -----------------------------
# 	   CHMOD
# -----------------------------

alias mx='chmod a+x'
alias 000='chmod -R 000'
alias 644='chmod -R 644'
alias 666='chmod -R 666'
alias 755='chmod -R 755'
alias 777='chmod -R 777'

# -------------------------------
#        SEARCHING
# -------------------------------

alias h="history | grep "
alias p="ps aux | grep "
alias f="find . | grep "

# -------------------------------
# Reload config
# -------------------------------
alias reload='source ~/.bashrc'
