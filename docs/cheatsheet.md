# 操作チートシート

`cheat` がこの表を読み込み、カテゴリ・操作・コマンド・説明を検索します。設定を変えたら、対応する行と補足ガイドを同じ変更で更新してください。各行は4列にし、セル内のパイプ文字は避けます。

| カテゴリ | やりたいこと | コマンド・キー | 説明 |
| --- | --- | --- | --- |
| zsh | Neovimで開く | `v ファイル` | vi と vim も同じエディタを開く |
| zsh | 候補を補完する | `Tab` | Zsh 標準補完 |
| zsh | Viコマンドモードへ移る | `Esc` | i で入力モードへ戻る |
| zsh | 履歴を検索する | `Alt+R` | fzf があるときに使える。選択結果は編集欄に入る |
| zsh | 自動接続を一回省く | `DOTFILES_NO_TMUX=1 zsh` | tmux に入らず対話シェルを起動する |
| tmux | 画面を左右に分割 | `Ctrl+A → v` | 現在の作業ディレクトリを引き継ぐ |
| tmux | 画面を上下に分割 | `Ctrl+A → s` | 現在の作業ディレクトリを引き継ぐ |
| tmux | ペインを移動する | `Ctrl+H / Ctrl+J / Ctrl+K / Ctrl+L` | 左・下・上・右。Neovim との共通操作 |
| tmux | セッションから離れる | `Ctrl+A → d` | セッションを維持してデタッチする |
| tmux | mainに接続する | `tmux new-session -A -s main` | 存在しなければ作成する |
| tmux | コピーモードへ入る | `Ctrl+A → [` | h j k l で移動する |
| tmux | 半ページ移動する | `Ctrl+U / Ctrl+D` | コピーモードで上・下へ移動 |
| tmux | 履歴の端へ移動する | `g / G` | コピーモードで先頭・末尾へ移動 |
| tmux | スクロール履歴を検索する | `/` | コピーモードで文字列を検索 |
| tmux | コピーする範囲を選ぶ | `v / Ctrl+V` | 選択開始・矩形切り替え |
| tmux | 選択範囲をコピーする | `y` | tmux バッファにコピーしてモード終了 |
| tmux | コピーした文字列を貼る | `Ctrl+A → ]` | tmux バッファを貼り付ける |
| tmux | コピーモードを終了する | `q` | 選択を中断する |
| nvim | ファイルを探す | `Space → f f` | Telescope でファイル名を検索する |
| nvim | ファイルの中身を探す | `Space → f g` | Telescope と ripgrep で文字列を検索する |
| nvim | バッファを探す | `Space → f b` | Telescope で開いているバッファを表示する |
| nvim | ヘルプを探す | `Space → f h` | Telescope でヘルプタグを検索する |
| nvim | ファイルツリーを開く | `Space → e` | Neo-tree の表示を切り替える |
| nvim | 選択した行を移動する | `J / K` | Visual モードで下・上へ動かす |
| nvim | 選択した行をインデントする | `< / >` | Visual モードの選択を維持する |
| nvim | 補完候補を開く | `Ctrl+Space` | Ctrl+N・Ctrl+P で移動し Enter で確定する |
| nvim | クリップボードにコピーする | `y` | unnamedplus と OSC52 を使用する。端末側の対応が必要 |
| linux | ディスク容量を確認する | `df -h` | ファイルシステムの空き容量 |
| linux | ディレクトリの容量を見る | `du -sh -- ディレクトリ` | 指定先の合計サイズ |
| linux | サービスの状態を見る | `systemctl status ssh` | 稼働状況と直近ログ |
| linux | サービスのログを見る | `journalctl -u ssh -n 50` | 直近50行。閲覧権限が必要な場合がある |
| git | Gitの変更確認 | `git status --short -b` | 現在のブランチと作業ツリーを確認 |
| git | 未ステージの差分を見る | `git diff` | 作業ツリーとインデックスの差分 |
| git | ステージ済みの差分を見る | `git diff --cached` | コミット予定の内容 |
| git | コミットの履歴を見る | `git log --oneline --graph --all` | 各ブランチの履歴を表示 |
| fpga | Vivadoをバッチ実行する | `vivado_batch -source script.tcl` | Vivado の導入と Tcl スクリプトが必要 |
| fpga | Tang Nano 9KのUARTを設定する | `uart_setup` | ドライバーの読み込みに sudo を使う。115200 bps |
| fpga | UARTのログを見る | `uart_log` | 終了は Ctrl+C |
| codex | Codex CLIを起動する | `codex` | 対象リポジトリ内で起動する |
| codex | 導入済みバージョンを確認する | `codex --version` | CLI のバージョンを表示 |
| codex | Codex CLIを導入・更新する | `npm install -g @openai/codex@latest` | ユーザー用 npm prefix を使用する |
| setup | 導入内容を確認する | `bash setup.sh --dry-run` | パッケージ処理も見る場合は --install-packages を併用 |
| setup | Ubuntuの依存を導入する | `bash setup.sh --install-packages` | apt に sudo を使用してから設定を配置 |
| setup | 設定とプラグインマネージャーを配置する | `bash setup.sh` | 既存設定を退避し、同じリンクは再利用 |
| setup | Neovimのプラグインを復元する | `nvim --headless "+Lazy! restore" +qa` | 通信が必要。初回起動とエラーも確認する |
