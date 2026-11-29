# セットアップと復元

Ubuntu Server を対象にしています。リポジトリはホームの任意の場所に置けます。

1. `bash setup.sh --dry-run` で配置先と予定の退避を確認します。apt の予定も確認するには `--install-packages` を追加します。
2. 依存パッケージも導入する場合は `bash setup.sh --install-packages` を実行します。apt の更新とインストールで sudo を使用します。依存が揃っていれば `bash setup.sh` で配置できます。
3. Neovim は調査時に起動を確認した v0.12.4 を基準とします。既存の `nvim` を使うか、同版の公式配布物をユーザー領域に展開し、`~/.local/bin/nvim` から実行できるようにします。AppImage が FUSE を使えない場合は Linux 用の展開形式を利用できます。
4. `nvim --headless "+Lazy! restore" +qa` でロックに沿ってプラグインを復元します。初回はネットワーク接続が必要です。必要な言語サーバーは `:Mason` で確認します。
5. `DOTFILES_NO_TMUX=1 zsh` で起動を確認し、`cheat help` と `cheat tmux` を試します。実際に設定を適用した端末で tmux のキーを確認します。

`setup.sh` はシェル設定、Neovim のディレクトリ、`cheat` へのリンクを作ります。同じリンクは再利用し、競合する設定やコマンドは表示した `~/.dotfiles-backup.*` に移します。既に同名コマンドを使っている場合は事前に `command -v cheat` とドライランで配置先を確認してください。

復元するには退避ディレクトリを開き、現在の各リンクが本リポジトリを指すことを `readlink` で確認します。該当リンクを `unlink` で取り除き、退避した設定を戻します。対応は `zshrc` → `~/.zshrc`、`tmux.conf` → `~/.tmux.conf`、`nvim` → `${XDG_CONFIG_HOME:-$HOME/.config}/nvim`、`cheat` → `~/.local/bin/cheat` です。戻す際は `mv -nT` を使い、移動後のファイルまたはリンクを確認してください。
