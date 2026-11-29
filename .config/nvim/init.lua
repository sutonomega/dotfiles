-- lazy.nvim を読み込む
local lazy_path = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazy_path .. "/lua/lazy/init.lua") then
  vim.notify("lazy.nvim が見つかりません。dotfiles の setup.sh を実行してください。", vim.log.levels.ERROR)
  return
end
vim.opt.rtp:prepend(lazy_path)

require("config.options")
require("config.keymaps")

require("lazy").setup("plugins")

require("config.lsp")
