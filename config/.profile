# ~/.profile: executed by the command interpreter for login shells.
# This file is not read by bash(1), if ~/.bash_profile or ~/.bash_login
# exists.
# see /usr/share/doc/bash/examples/startup-files for examples.
# the files are located in the bash-doc package.

# the default umask is set in /etc/profile; for setting the umask
# for ssh logins, install and configure the libpam-umask package.
#umask 022

#Use en_GB because date/time is better
export LANG=en_GB.UTF-8
export LANGUAGE=en

export EDITOR=nvim

# if command -v wsl.exe >/dev/null 2>&1; then
#   export WSL_VERSION=$(wsl.exe -l -v | grep -a '[*]' | sed 's/[^0-9]*//g')
#   export WSL_HOST=$(tail -1 /etc/resolv.conf | cut -d' ' -f2)
# fi

if command -v wsl.exe >/dev/null 2>&1; then
  WSL_VERSION=$(uname -r | grep -qi microsoft && echo 2 || echo 1)
  WSL_HOST=$(awk '/^nameserver / {ip=$2} END {print ip}' /etc/resolv.conf)
  export WSL_VERSION
  export WSL_HOST
fi

# if running bash
if [ -n "$BASH_VERSION" ] ; then
  if [ -f "$HOME/.bashrc" ] ; then
    . "$HOME/.bashrc"
  fi
fi

# set PATH so it includes user's private bin if it exists
if [ -d "$HOME/bin" ] ; then
  PATH="$HOME/bin:$PATH"
fi

# set PATH so it includes user's bin/local if it exists
if [ -d "$HOME/bin/local" ] ; then
  PATH="$HOME/bin/local:$PATH"
fi

# set PATH so it includes user's private bin if it exists
if [ -d "$HOME/.local/bin" ] ; then
  PATH="$HOME/.local/bin:$PATH"
fi

if [ -d "/usr/local/go" ] ; then
  PATH="$PATH:/usr/local/go/bin"
fi

if [ -d "$HOME/.local/eclipse" ] ; then
  PATH="$PATH:$HOME/.local/eclipse"
fi

# set PATH so it includes user's private go if it exists
if [ -d "$HOME/go" ] ; then
  export GOPATH="$HOME/go"
  export GOBIN="$HOME/go/bin"
  PATH="$PATH:$GOBIN"
fi

# bun completions
if [ -d "$HOME/.bun" ] ; then
  # bun
  export BUN_INSTALL="$HOME/.bun"
  export PATH="$BUN_INSTALL/bin:$PATH"
fi

if [ -d "$HOME/.local/share/JetBrains/Toolbox/scripts" ] ; then
  PATH="$PATH:$HOME/.local/share/JetBrains/Toolbox/scripts"
fi

[ -s "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"
[ -s "$HOME/.local/bin/env" ] && . "$HOME/.local/bin/env"
# Put the default venv on PATH without sourcing activate (not POSIX sh safe)
if [ -d "$HOME/.venv/bin" ] ; then
  export VIRTUAL_ENV="$HOME/.venv"
  PATH="$VIRTUAL_ENV/bin:$PATH"
fi



. "$HOME/.atuin/bin/env"
