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

source "${HOME}/.zgenom/zgenom.zsh"

# if the init script doesn't exist
if ! zgenom saved; then
  echo "Creating a zgenom save"
  zgenom ohmyzsh

  # plugins
  # zgenom load jeffreytse/zsh-vi-mode
  zgenom ohmyzsh plugins/vi-mode
  zgenom ohmyzsh plugins/aliases
  zgenom load chrissicool/zsh-256color
  zgenom load zsh-users/zsh-autosuggestions # theme zgenom ohmyzsh themes/arrow
  zgenom load zsh-users/zsh-syntax-highlighting # keep last, wraps other widgets

  # save all to init script
  zgenom save
fi

if [[ -d $HOME/.local/share/pnpm ]] ; then
  export PNPM_HOME="$HOME/.local/share/pnpm"
  export PATH="$PNPM_HOME:$PATH"
fi

if [[ -d $HOME/.wasmtime ]] ; then
  export WASMTIME_HOME="$HOME/.wasmtime"
  export PATH="$WASMTIME_HOME/bin:$PATH"
fi

if [[ -f "$HOME/.atuin/bin/env" ]]; then
    source "$HOME/.atuin/bin/env"
fi

if command -v atuin >/dev/null 2>&1; then
    eval "$(atuin init zsh)"
fi

(( $+commands[starship] )) && eval "$(starship init zsh)"
(( $+commands[zoxide] )) && eval "$(zoxide init zsh)"
[[ -f "$HOME/.fzf.zsh" ]] && source "$HOME/.fzf.zsh"

[[ -d /opt/avr-gcc ]] && export PATH=/opt/avr-gcc/bin:$PATH

# bun completions
[[ -s "$HOME/.bun/_bun" ]] && source "$HOME/.bun/_bun"
[[ -x ~/.local/bin/mise ]] && eval "$(~/.local/bin/mise activate zsh)"


