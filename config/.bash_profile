#
# ~/.bash_profile
#
# Bash login shells read this instead of ~/.profile, so hand off to it.
# ~/.profile sources ~/.bashrc for bash.

[ -f "$HOME/.profile" ] && . "$HOME/.profile"
