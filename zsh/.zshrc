alias p="pi"

alias python=python3
alias c++="c++ -std=c++23"

fastfetch 

PROMPT='%F{#e69875}%n%f @ mac %1~ %% '

autoload -Uz compinit && compinit

HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt APPEND_HISTORY

source "${HOMEBREW_PREFIX:-/opt/homebrew}/share/zsh-autosuggestions/zsh-autosuggestions.zsh"

_autosuggest-or-complete() {
  if [[ -n $POSTDISPLAY ]] && (( CURSOR == ${#BUFFER} )); then
    zle autosuggest-accept
  else
    zle expand-or-complete
  fi
}
zle -N _autosuggest-or-complete
bindkey '^I' _autosuggest-or-complete

export PATH="/Applications/Rex Beta.app/Contents/Helpers/Rex Server.rex/Contents/MacOS:$PATH"

alias nvim-old='NVIM_APPNAME=nvim-old nvim'
export CPATH="$HOME/include/" 
