-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- keep yanks/deletes out of the system clipboard (use Y for that)
vim.opt.clipboard = ""

vim.opt.spellfile = vim.fn.stdpath("config") .. "/spell/en.utf-8.add"
