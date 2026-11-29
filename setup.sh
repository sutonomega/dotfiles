#!/usr/bin/env bash
set -euo pipefail

root=$(cd -- "$(dirname -- "$(realpath -- "${BASH_SOURCE[0]}")")" && pwd -P)
config=${XDG_CONFIG_HOME:-$HOME/.config}
data=${XDG_DATA_HOME:-$HOME/.local/share}
dry_run=false
install_packages=false

die() { printf 'setup: %s\n' "$*" >&2; exit 1; }

for arg in "$@"; do
  case "$arg" in
    --dry-run) dry_run=true ;;
    --install-packages) install_packages=true ;;
    -h|--help)
      printf '使い方: %s [--dry-run] [--install-packages]\n' "$0"
      exit 0 ;;
    *) die "不明な引数: $arg" ;;
  esac
done

run() {
  printf '+'
  printf ' %q' "$@"
  printf '\n'
  "$dry_run" || "$@"
}

ensure_plugin() (
  local target=$1 url=$2 revision=$3 stage
  if [[ -e "$target" || -L "$target" ]]; then
    [[ -r "$target/$4" ]] || die "プラグインの配置先を確認してください: $target"
    printf '既存のプラグイン: %s\n' "$target"
    return
  fi
  if "$dry_run"; then
    printf 'プラグインを導入: %s (%s) → %s\n' "$url" "$revision" "$target"
    return
  fi
  mkdir -p -- "$(dirname -- "$target")"
  stage=$(mktemp -d -- "$target.stage.XXXXXXXX")
  trap 'rm -rf -- "$stage"' EXIT
  git clone --quiet -- "$url" "$stage" &&
    git -C "$stage" checkout --quiet --detach "$revision" &&
    mv -nT -- "$stage" "$target" || die "プラグインを導入できません: $target"
  [[ ! -d "$stage" ]] || die "配置先が実行中に作成されました: $target"
)

backup=
link_file() {
  local source=$1 target=$2 saved=
  [[ -e "$source" ]] || die "リンク元がありません: $source"
  if [[ -L "$target" && "$target" -ef "$source" ]]; then
    printf '配置済み: %s\n' "$target"
    return
  fi
  if [[ -e "$target" || -L "$target" ]]; then
    if [[ -z "$backup" ]]; then
      if "$dry_run"; then
        backup="$HOME/.dotfiles-backup.DRY-RUN"
      else
        backup=$(mktemp -d -- "$HOME/.dotfiles-backup.XXXXXXXX")
      fi
      printf 'バックアップ: %s\n' "$backup"
    fi
    saved="$backup/$3"
    run mv -nT -- "$target" "$saved"
    if ! "$dry_run" && [[ -e "$target" || -L "$target" ]]; then
      die "既存設定を退避できません: $target"
    fi
  fi
  if ! run ln -sT -- "$source" "$target"; then
    if [[ -n "$saved" ]]; then
      mv -nT -- "$saved" "$target" || true
      printf '退避先を確認してください: %s\n' "$saved" >&2
    fi
    die "リンクを作成できません: $target"
  fi
}

if "$install_packages"; then
  run sudo apt-get update
  run sudo apt-get install git zsh tmux ripgrep fd-find fzf unzip curl less
fi

for cmd in git zsh tmux rg fdfind fzf unzip curl less nvim; do
  if ! command -v "$cmd" >/dev/null; then
    printf '未検出: %s（docs/setup.md を参照）\n' "$cmd" >&2
  fi
done
ensure_plugin "$HOME/.zsh/zsh-vi-mode" https://github.com/jeffreytse/zsh-vi-mode.git \
  08bd1c04520418faee2b9d1afbc410ee1a59a8f1 zsh-vi-mode.plugin.zsh
lazy_revision=$(sed -nE 's/.*"lazy.nvim".*"commit": "([a-f0-9]{40})".*/\1/p' "$root/.config/nvim/lazy-lock.json")
[[ -n "$lazy_revision" ]] || die 'lazy.nvim のロック情報を読み取れません'
ensure_plugin "$data/nvim/lazy/lazy.nvim" https://github.com/folke/lazy.nvim.git \
  "$lazy_revision" lua/lazy/init.lua

run mkdir -p -- "$config" "$HOME/.local/bin"
link_file "$root/.zshrc" "$HOME/.zshrc" zshrc
link_file "$root/.tmux.conf" "$HOME/.tmux.conf" tmux.conf
link_file "$root/.config/nvim" "$config/nvim" nvim
link_file "$root/bin/cheat" "$HOME/.local/bin/cheat" cheat
printf '完了。Neovim のプラグイン復元と確認は docs/setup.md を参照してください。\n'
