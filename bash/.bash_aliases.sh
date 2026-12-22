
alias newp="~/dev/bash/newp/newp"
alias cam="~/dotfiles/scripts/camera.sh"
alias img="~/dotfiles/scripts/img.sh"
alias gssh="~/dotfiles/scripts/ssh.sh"
alias open="xdg-open"

alias gvim="nvim --listen \"$(pwd)/server.pipe\""

# new note
n() {
    local name="$*"
    local today
    today=$(date +"%Y-%m-%d")
    local dir="$HOME/notes"
    # if no arg given, default to "note"
    if [ -z "$name" ]; then
        name="note"
    fi
    # format arg
    name=$(echo "$name" | xargs | tr -s ' ' '-' | sed 's/-$//' | tr '[:upper:]' '[:lower:]')
    local file="$dir/${name}_${today}.md"
    mkdir -p "$dir"
    # create empty file if it doesn't exist
    [ -f "$file" ] || touch "$file"
    nvim "$file"
}

gunzip() {
    if [[ "$1" == *".tar.gz" ]]; then
        tar -xf "$1"
    elif [[ "$1" == *".tar.xz" ]]; then
        tar -xf "$1"
    elif [[ "$1" == *".tar.bz2" ]]; then
        tar -xf "$1"
    elif [[ "$1" == *".tar.zst" ]]; then
        tar --zstd -xvf "$1"
    elif [[ "$1" == *".tgz" ]]; then
        tar -xf "$1"
    elif [[ "$1" == *".zip" ]]; then
        command unzip "$1"
    fi
}

prj() {
    cp $HOME/.prj.storage $HOME/notes
    command prj "$@"
}

dgit() {
    cp $HOME/.dgit.storage $HOME/notes
    command dgit "$@"
}

mupdf() {
    command mupdf -I "$@"
}

short() {
    curl -F url=$@ https://shorta.link
}

define() {
    curl dict.org/d:$@
}

size() {
    dir_size=$(du -sh . | awk '{print $1}')
    echo "Current directory size: $dir_size"
}

alias license="~/dotfiles/scripts/init_license.sh"

# i can't type "nvim" properly
NVIM="/usr/sbin/nvim"
alias nvim=$NVIM
alias nv=$NVIM
alias nvm=$NVIM
alias nvi=$NVIM
alias nimv=$NVIM
alias vim=$NVIM
alias nim=$NVIM
alias vnim=$NVIM
alias nivm=$NVIM

# source .bashrc
SBASH="source ~/.bashrc"
alias sbash=$SBASH
alias sb=$SBASH
alias sba=$SBASH

# safe mv command
alias mv="mv -i"

# i can't type "exit" properly
alias exti="exit"
alias ext="exit"
alias xeit="exit"
alias xeti="exit"
alias ex="exit"
alias eixt="exit"
alias exi="exit"
alias xti="exit"

alias ff="clear && fastfetch"

# ls defaults
alias ta='exa --color=never --icons'
alias ls='exa --color=never --icons -l --git'

# fzf pickers -----------------------------------------------------------------

# emoji picker
EM_PICKER="/Users/simondanielsson/dotfiles/scripts/emoji-picker.sh"
alias emoji=$EM_PICKER
alias em=$EM_PICKER

# devicon picker
DEV_PICKER="/Users/simondanielsson/dotfiles/scripts/devicon-picker.sh"
alias devicon=$DEV_PICKER
alias dev=$DEV_PICKER


