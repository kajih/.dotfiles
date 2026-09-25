#!/bin/bash

if [[ $EUID -ne 0 ]]; then
   echo "This script must be run as root"
   exit 1
fi

if command -v pacman &>/dev/null; then
    pacman -Syu --noconfirm
    pacman -S --noconfirm git base-devel curl stow unzip zsh fish tmux openssh ctags entr
elif command -v apt &>/dev/null; then
    apt update
    apt purge node
    apt autoremove
    apt install -y git build-essential curl stow unzip zsh fish \
        fonts-firacode tmux ssh exuberant-ctags entr locales
else
    echo "Unsupported package manager (expected pacman or apt)"
    exit 1
fi

# .profile uses en_GB.UTF-8 (European date/time formats), make sure it exists
if ! locale -a 2>/dev/null | grep -qi '^en_GB\.utf-\?8$'; then
    if grep -q '^# *en_GB.UTF-8 UTF-8' /etc/locale.gen 2>/dev/null; then
        sed -i 's/^# *en_GB.UTF-8 UTF-8/en_GB.UTF-8 UTF-8/' /etc/locale.gen
    elif ! grep -q '^en_GB.UTF-8 UTF-8' /etc/locale.gen 2>/dev/null; then
        echo 'en_GB.UTF-8 UTF-8' >> /etc/locale.gen
    fi
    # Ubuntu takes the locale as an argument, Arch/Debian read /etc/locale.gen
    locale-gen en_GB.UTF-8
fi
