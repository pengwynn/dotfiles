-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Starlark (.star, e.g. Tidbyt/pixlet apps) is a Python dialect; reuse Python highlighting
vim.filetype.add({ extension = { star = "python" } })
