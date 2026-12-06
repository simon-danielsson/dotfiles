if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
fi

source ~/dotfiles/scripts/file_pickers.sh
source ~/.bash_aliases.sh

export LESS='--mouse --wheel-lines=1'

export PATH="$HOME/.local/bin:$PATH"

export PATH="$HOME/.dotnet:$PATH"

export WINEFSYNC=1

export EDITOR="nvim"

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '
. "$HOME/.cargo/env"

eval "$(starship init bash)"
