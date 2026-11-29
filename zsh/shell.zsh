typeset -U path PATH
[[ ! -d "$HOME/.cargo/bin" ]] || path=("$HOME/.cargo/bin" "${path[@]}")
[[ ! -d "$HOME/.local/bin" ]] || path=("$HOME/.local/bin" "${path[@]}")
export PATH

export EDITOR=nvim VISUAL=nvim
alias v=nvim vi=nvim vim=nvim
PROMPT='%n@%m:%~ %# '

HISTFILE=${HISTFILE:-$HOME/.zsh_history}
HISTSIZE=60000
SAVEHIST=50000
setopt SHARE_HISTORY HIST_EXPIRE_DUPS_FIRST HIST_IGNORE_ALL_DUPS HIST_SAVE_NO_DUPS HIST_IGNORE_SPACE
