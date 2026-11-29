vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Space → e でファイルツリーを表示
vim.keymap.set("n", "<leader>e", ":Neotree toggle<CR>", {
  silent = true,
  desc = "Toggle Neo-tree",
})
-- Visualモードでインデント後も選択を維持
vim.keymap.set("v", "<", "<gv", { desc = "インデントを減らす" })
vim.keymap.set("v", ">", ">gv", { desc = "インデントを増やす" })

-- 行の移動
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")
