# ------------------------------
#   Distribution Info	
# ------------------------------
distro() {
    source /etc/os-release
    printf "ID: %s\nVERSION: %s\nVARIANT: %s\n" "$ID" "$VERSION_ID" "$VARIANT"
} 

# ------------------------------
#   Directory Navigation
# ------------------------------
mkcd() {
    mkdir -p "$1" && cd "$1"
}

cd() {
    if [ -n "$1" ]; then
        builtin cd "$@" && ls
    else
        builtin cd ~ && ls
    fi
}

up() {
    local d=""
    limit=$1
    for ((i = 1; i <= limit; i++)); do
        d=$d/..
    done
    d=$(echo $d | sed 's/^\///')
    cd ${d:-..}
}

# ------------------------------
#   Fuzzy Finder Utilities
# ------------------------------
fconfig() {
    local file
    file=$(fd . ~/.config -t f | fzf --preview 'bat --style=numbers --color=always {}')
    [ -n "$file" ] && nvim "$file"
}

fcd() {
    local dir
    dir=$(fd -t d | fzf)
    [ -n "$dir" ] && cd "$dir"
}

fkill() {
    ps -ef | fzf | awk '{print $2}' | xargs kill -9
}

# ------------------------------
#   File Management
# ------------------------------
extract() {
    for archive in "$@"; do
        if [ -f "$archive" ]; then
            case $archive in
                *.tar.bz2) tar xvjf "$archive" ;;
                *.tar.gz) tar xvzf "$archive" ;;
                *.bz2) bunzip2 "$archive" ;;
                *.rar) rar x "$archive" ;;
                *.gz) gunzip "$archive" ;;
                *.tar) tar xvf "$archive" ;;
                *.tbz2) tar xvjf "$archive" ;;
                *.tgz) tar xvzf "$archive" ;;
                *.zip) unzip "$archive" ;;
                *.Z) uncompress "$archive" ;;
                *.7z) 7z x "$archive" ;;
                *) echo "don't know how to extract '$archive'..." ;;
            esac
        else
            echo "'$archive' is not a valid file!"
        fi
    done
}

trim() {
    local var=$*
    var="${var#"${var%%[![:space:]]*}"}"
    var="${var%"${var##*[![:space:]]}"}"
    echo -n "$var"
}

backup() {
    cp "$1" "$1.bak"
}

# ------------------------------
#   Environment Setup
# ------------------------------
install_tools() {

case "$(distribution)" in

fedora|rhel)
sudo dnf install fzf tree zoxide trash-cli
;;

ubuntu|debian|kali)
sudo apt update
sudo apt install -y fzf tree zoxide trash-cli
;;

arch)
sudo pacman -S fzf tree zoxide trash-cli
;;

*)
echo "Unsupported distribution"
;;

esac
}

# ------------------------------
#   Terminal Utilities
# ------------------------------
cls() {
    clear && printf '\e[3J'
}

path() {
    echo "$PATH" | tr ':' '\n'
}

# ------------------------------
#   Network Utilities
# ------------------------------
weather() {
    curl wttr.in/"$1"
}

serve() {
    local port="${1:-8000}"
    python3 -m http.server "$port"
}
