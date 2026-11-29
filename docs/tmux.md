# tmux

[操作チートシート](cheatsheet.md) または `cheat tmux` でキーを確認できます。リポジトリの `.tmux.conf` はプレフィックス、分割、Neovim を認識する移動キー、OSC52 と Vi コピーモードを設定します。マウスは無効、履歴上限は5万行です。

プレフィックスは独自設定の Ctrl+A です。続く `[` と `]` は既定のコピー開始・バッファ貼り付け操作です。コピーモードの `v`、`y`、Ctrl+V は独自割り当てです。コピーした内容は `tmux show-buffer` で確認できます。

OSC52 は tmux の `set-clipboard on` と `allow-passthrough on` を使います。Windows 側でコピーが受信できるか、また Neovim の貼り付けに必要な端末の読み取り応答があるかは、接続元の端末で確認してください。

変更を稼働中の tmux に適用するときは、利用中のセッションへの影響を確認してから `tmux source-file ~/.tmux.conf` を実行してください。履歴上限の変更は新しく作成するペインで確認します。
