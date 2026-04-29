# .bash_profile

# Read the .profile for this user
[ -r "$HOME/.profile" ] && . "$HOME/.profile"
[ -r "$HOME/.profile.local" ] && . "$HOME/.profile.local"

# Get the aliases and functions
[ -r "$HOME/.bashrc" ] && . "$HOME/.bashrc"

# Set the default pager and disable history for it.
PAGER='less'
MANPAGER="$PAGER"
LESSHISTFILE=-
export PAGER MANPAGER

# Set the default editor for terminal applications.
EDITOR='vim'
VISUAL="$EDITOR"
export EDITOR VISUAL
