# Drop duplicate PATH entries (nested shells, tmux)
typeset -U path PATH

source ~/.aliases
[[ -f ~/.aliases.local ]] && source ~/.aliases.local
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local

HISTFILE=~/.histfile
HISTSIZE=500000
SAVEHIST=500000
KEYTIMEOUT=10 # ZSH VI Mode, 100ms

setopt autocd extendedglob notify
bindkey -v
bindkey -M viins '^[^?' backward-kill-word

source "${HOME}/.zgen/zgen.zsh"

# if the init scipt doesn't exist
if ! zgen saved; then
  echo "Creating a zgen save"
  zgen oh-my-zsh

  # plugins
  # zgen load jeffreytse/zsh-vi-mode
  zgen oh-my-zsh plugins/vi-mode
  zgen oh-my-zsh plugins/aliases
  zgen load chrissicool/zsh-256color
  zgen load zsh-users/zsh-autosuggestions # theme zgen oh-my-zsh themes/arrow
  zgen load zsh-users/zsh-syntax-highlighting # keep last, wraps other widgets

  # save all to init script
  zgen save
fi

if [[ -d $HOME/.local/share/pnpm ]] ; then
  export PNPM_HOME="$HOME/.local/share/pnpm"
  export PATH="$PNPM_HOME:$PATH"
fi

if [[ -d $HOME/.wasmtime ]] ; then
  export WASMTIME_HOME="$HOME/.wasmtime"
  export PATH="$WASMTIME_HOME/bin:$PATH"
fi

if [[ -s $HOME/.atuin/bin/env ]]; then
  source $HOME/.atuin/bin/env
  eval "$(atuin init zsh)"
fi

(( $+commands[starship] )) && eval "$(starship init zsh)"
(( $+commands[zoxide] )) && eval "$(zoxide init zsh)"
[[ -f "$HOME/.fzf.zsh" ]] && source "$HOME/.fzf.zsh"

[[ -d /opt/avr-gcc ]] && export PATH=/opt/avr-gcc/bin:$PATH

# bun completions
[[ -s "$HOME/.bun/_bun" ]] && source "$HOME/.bun/_bun"
[[ -x ~/.local/bin/mise ]] && eval "$(~/.local/bin/mise activate zsh)"


