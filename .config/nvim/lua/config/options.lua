-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Only the things that differ from LazyVim's defaults live here.

local opt = vim.opt

opt.conceallevel = 1
opt.cmdheight = 0
opt.scrolloff = 8
opt.relativenumber = false
opt.winborder = "rounded" -- rounded borders on hover docs and other floating windows

-- Treat the directory nvim was opened in as the project root
vim.g.root_spec = { "cwd" }

vim.g.lazyvim_python_lsp = "pyright"
vim.g.lazyvim_python_ruff = "ruff"
vim.g.omni_sql_no_default_maps = 1
