# トラブルシューティング

## npm がタイムアウトする

このホストの調査では HTTPS は IPv4 で成功し、IPv6 でタイムアウトしました。Node.js の名前解決で IPv4 を優先して疎通を確認します。

```bash
NODE_OPTIONS="--dns-result-order=ipv4first" npm ping
NODE_OPTIONS="--dns-result-order=ipv4first" npm install -g @openai/codex@latest
codex --version
```

IPv6 の通信経路は未解決です。この回避手順は npm の実行時に適用します。

## npm が EACCES を返す

`/usr/local/lib/node_modules` への書き込み権限が原因の場合は、`mkdir -p "$HOME/.local"` と `npm config set prefix "$HOME/.local"` を実行します。導入と起動は [Codex CLI](codex.md) を参照してください。

## tmux に自動接続できない

`DOTFILES_NO_TMUX=1 zsh` でシェルを開き、`tmux -V` と `tmux list-sessions` を確認します。tmux 内や標準入出力が端末に接続されていないシェルでは自動接続を省きます。

## コピーが Windows 側に届かない

`tmux show-buffer` で tmux 内にコピーできたことを確認します。次に端末の OSC52 対応、クリップボード許可、tmux の `set-clipboard` を確認します。Neovim のレジスタ経由の貼り付けには、端末側からの OSC52 読み取り応答も必要です。tmux 内で読み取りの待機メッセージが出たら Ctrl+C で中断し、挿入モードにして端末アプリの貼り付け操作を使います。

## Neovim が起動しない

AppImage 起動時に FUSE エラーが出る場合は、公式の Linux 向け展開形式の利用を検討します。lazy.nvim のエラーでは `setup.sh` の結果と XDG データディレクトリを確認します。
