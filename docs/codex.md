# Codex CLI

ユーザー領域にインストールする場合は次を実行します。

```bash
mkdir -p "$HOME/.local"
npm config set prefix "$HOME/.local"
npm install -g @openai/codex@latest
codex --version
```

更新にも同じ npm インストールコマンドを使います。Zsh は存在する `~/.local/bin` を PATH に追加します。クローンしたリポジトリに移動し、`codex` で起動します。

調査時の導入済みバージョンは `codex-cli 0.172.0` でした。npm の接続エラーや権限エラーは [トラブルシューティング](troubleshooting.md) を参照してください。Node.js 18 はサポート終了済みです。更新はホスト上の既存サービスとの互換性を確認して計画してください。
