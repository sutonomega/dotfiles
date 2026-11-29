KEYTIMEOUT=1
bindkey -v

autoload -Uz compinit
compinit

# 履歴から選んだ内容を編集バッファに入れる。
_dotfiles_history_search() {
  local selected
  selected=$(fc -lnr 1 | fzf --no-multi --no-sort --query "$LBUFFER") || return 0
  BUFFER=$selected
  CURSOR=${#BUFFER}
  zle reset-prompt
}

_dotfiles_bind_keys() {
  local map
  for map in viins vicmd; do
    bindkey -M "$map" '^[[200~' bracketed-paste
    if (( $+commands[fzf] )); then
      bindkey -M "$map" '^[r' dotfiles-history-search
    fi
  done
}
zle -N dotfiles-history-search _dotfiles_history_search
_dotfiles_bind_keys

ZVM_SYSTEM_CLIPBOARD_ENABLED=false
zvm_after_init() {
  _dotfiles_bind_keys
}
if [[ -r "$HOME/.zsh/zsh-vi-mode/zsh-vi-mode.plugin.zsh" ]]; then
  source "$HOME/.zsh/zsh-vi-mode/zsh-vi-mode.plugin.zsh"
fi
