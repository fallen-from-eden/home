# .bashrc

# Source global definitions
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi

# User specific environment
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
    PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi
export PATH

# Uncomment the following line if you don't like systemctl's auto-paging feature:
# export SYSTEMD_PAGER=

# User specific aliases and functions
if [ -d ~/.bashrc.d ]; then
    for rc in ~/.bashrc.d/*; do
        if [ -f "$rc" ]; then
            . "$rc"
        fi
    done
fi
unset rc

# If not running interactively, don't do anything.
[[ $- != *i* ]] && return

# History settings. Ignore duplicates and verify history completions.
export HISTCONTROL=ignoreboth:erasedups
export HISTFILE="$XDG_DATA_HOME/bash/history"
shopt -s histverify

# Enable extended globbing.
shopt -s globstar

# Set the prompt.
parse_git_branch() {
    if git branch --show-current 2>/dev/null | grep -q .; then
        local branch=$(git branch --show-current)
        echo ":${branch}"
    fi
}

# Updated PS1
PS1='
\[\e[34m\]\u\[\e[32m\]@\[\e[35m\]\h\[\e[32m\]$(parse_git_branch)\[\e[32m\]:\[\e[33m\]\w\[\e[32m\]
\$ \[\e[37m\]'
