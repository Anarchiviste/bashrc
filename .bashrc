# enable color support of ls and also add handy aliases
if [ -x /usr/bin/dircolors ]; then
    test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
    alias ls='ls --color=auto'
    #alias dir='dir --color=auto'
    #alias vdir='vdir --color=auto'

    alias grep='grep --color=auto'
    alias fgrep='fgrep --color=auto'
    alias egrep='egrep --color=auto'
fi

# some more ls aliases
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'
alias nixconfig='sudo nvim ~/../../etc/nixos/configuration.nix'
alias bashrc='nvim ~/.bashrc'
alias nixrebuild='sudo nixos-rebuild switch --upgrade'

#   sleep 10; alert
alias alert='notify-send --urgency=low -i "$([ $? = 0 ] && echo terminal || echo error)" "$(history|tail -n1|sed -e '\''s/^\s*[0-9]\+\s*//;s/[;&|]\s*alert$//'\'')"'

# Mes petites conneries
cat .ascii_art
ls
alias vi='nvim'
alias ccat='highlight -O ansi'
alias python='python3'

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# The prompt in a somewhat Terminal -type independent manner:
cname="$(tput setf 3)"
csgn="$(tput setf 4)"
chost="$(tput setf 2)"
cw="$(tput setf 6)"
crst="$(tput sgr 0)"
PS1="\[${cname}\]\u\[${csgn}\]@\[${chost}\]\h:\[${cw}\]\w\[${csgn}\]\$\[${crst}\] "

git_branch() {
    # Fonction pour récupérer le nom de la branch courante
    if [ -d .git ] || git rev-parse --git-dir > /dev/null 2>&1; then
        local branch_name=$(git branch 2>/dev/null | grep '^*' | colrm 1 2)

        if [ -n "$branch_name" ]; then
            echo "$branch_name"
        fi
    fi
   }

color_echo() {
    # Fonction pour colorer du texte
    Color_Off="\[\033[0m\]"
    Red="\[\033[1;91m\]"
    Green="\[\033[1;92m\]"
    Yellow="\[\033[1;93m\]"
    Blue="\[\033[1;94m\]"
    Purple="\[\033[1;95m\]"
    Cyan="\[\033[1;96m\]"

    case "$1" in
        "green") echo -e "$Green$2$Color_Off";;
        "red") echo -e "$Red$2$Color_Off";;
        "blue") echo -e "$Blue$2$Color_Off";;
        "yellow") echo -e "$Yellow$2$Color_Off";;
        "purple") echo -e "$Purple$2$Color_Off";;
        "cyan") echo -e "$Cyan$2$Color_Off";;
        *) echo "$2";;
    esac
}

# Agent SSH

if [ -z "$SSH_AUTH_SOCK" ]; then
    eval "$(ssh-agent -s)" > /dev/null
    ssh-add ~/.ssh/github 2>/dev/null
fi

pre_prompt() {
    # Fonction pour personnaliser l'invite de commande

    if [ "$(git_branch)" != "$BRANCH" ]; then
        BRANCH=$(git_branch)
    fi

    local git=""
    if [ -n "$BRANCH" ]; then
        git=$(color_echo "purple" "[$BRANCH]")
    fi

    local venv=""
    if [ -n "$VIRTUAL_ENV" ]; then
        venv=$(color_echo "blue" "($(basename $VIRTUAL_ENV))")
    elif [ -n "$CONDA_DEFAULT_ENV" ]; then
        venv=$(color_echo "blue" "($CONDA_DEFAULT_ENV)")
    fi

     local user="$(color_echo "yellow" "\u")"
     local host="$(color_echo "red" "\h")"
     local working_dir="$(color_echo "cyan" "$(pwd)")"

     # utilisateur@hôte:dossier_courant [branche] (environnement virtuel)
     # PS1="$user@$host:$working_dir $git$venv $ "
     # utilisateur:dossier_courant [branche] (environnement virtuel)
     PS1="$user:$working_dir $git$venv $ "
}

# Pour rétablir l'invite de commande par défaut, commenter la ligne suivante (ajouter un # au début)
PROMPT_COMMAND=pre_prompt
# Install Ruby Gems to ~/gems
export GEM_HOME="$HOME/gems"
export PATH="$HOME/gems/bin:$PATH"
