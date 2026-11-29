[[ -o interactive ]] || return

DOTFILES_ROOT=${${(%):-%N}:A:h}
source "$DOTFILES_ROOT/zsh/shell.zsh"
source "$DOTFILES_ROOT/zsh/fpga.zsh"
source "$DOTFILES_ROOT/zsh/interactive.zsh"

# 対話端末で、設定の読み込み後に接続する。
if [[ -t 0 && -t 1 && -z ${TMUX:-} && -z ${ZSH_EXECUTION_STRING:-} &&
      ${TERM:-dumb} != dumb && ${DOTFILES_NO_TMUX:-0} != 1 ]] &&
   (( $+commands[tmux] )); then
  tmux new-session -A -s main
fi
