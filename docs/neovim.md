# Neovim

設定は `.config/nvim` にあります。起点の `init.lua` がオプション・キーマップ・lazy.nvim・LSP 設定を読み込みます。`lua/plugins` はプラグイン単位の設定、`lazy-lock.json` はリビジョンの記録です。導入は [セットアップ](setup.md) を参照してください。

| 用途 | プラグイン |
| --- | --- |
| 管理と LSP | lazy.nvim、Mason、mason-lspconfig、nvim-lspconfig |
| 補完と入力 | nvim-cmp と各ソース、LuaSnip、friendly-snippets、nvim-autopairs |
| 検索とファイル操作 | Telescope、Neo-tree |
| 表示 | TokyoNight、lualine、nvim-treesitter、indent-blankline、nvim-web-devicons |
| 操作支援 | which-key、Comment.nvim、vim-tmux-navigator |
| Git | Gitsigns |

LSP は `lua_ls`、`ts_ls`、`pyright` を有効にします。必要な実行ファイルは `:Mason` で確認し、対象ファイルを開いて `:checkhealth vim.lsp` で確認します。LSP の動作には言語サーバーと対象プロジェクトが必要です。

独自キーは `lua/config/keymaps.lua` とプラグイン側の設定で定義しています。検索・補完・ツリーなどのキーは `cheat nvim` で確認できます。Ctrl+H/J/K/L は vim-tmux-navigator と tmux の設定を組み合わせてウィンドウ・ペイン間を移動します。

Neovim の `unnamedplus` は OSC52 のコピー・貼り付けを使用します。リモート端末ではコピーの受信と貼り付けの応答をそれぞれ確認してください。
