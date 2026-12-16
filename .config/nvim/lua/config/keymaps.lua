-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua

local map = vim.keymap.set
local opts = { noremap = true, silent = true }

-- Borderless floating terminal
map("n", "<C-/>", function()
  Snacks.terminal(nil, { win = { border = "none" } })
end, { desc = "Terminal (borderless)" })

-- Borderless lazygit
map("n", "<leader>gg", function()
  Snacks.lazygit({ cwd = LazyVim.root.git(), win = { border = "none" } })
end, { desc = "Lazygit (root dir)" })

-- Split windows
map("n", "ss", ":vsplit<Return>", opts)
map("n", "sv", ":split<Return>", opts)

-- Tabs
map("n", "te", ":tabedit<Return>", opts)
map("n", "<tab>", ":tabnext<Return>", opts)
map("n", "<s-tab>", ":tabprev<Return>", opts)

-- Free up the LazyVim defaults that clash with mini.move and the resize keys below
for _, lhs in ipairs({ "<A-j>", "<A-k>" }) do
  pcall(vim.keymap.del, { "n", "i", "v" }, lhs)
end
for _, lhs in ipairs({ "<C-Left>", "<C-Down>", "<C-Up>", "<C-Right>" }) do
  pcall(vim.keymap.del, "n", lhs)
end

-- Move between nvim splits and tmux panes with the same keys (tmux.nvim)
map("n", "<C-h>", function() require("tmux").move_left() end, { silent = true, desc = "Go to left window/pane" })
map("n", "<C-j>", function() require("tmux").move_bottom() end, { silent = true, desc = "Go to lower window/pane" })
map("n", "<C-k>", function() require("tmux").move_top() end, { silent = true, desc = "Go to upper window/pane" })
map("n", "<C-l>", function() require("tmux").move_right() end, { silent = true, desc = "Go to right window/pane" })

map("n", "<M-h>", function() require("tmux").resize_left() end, { silent = true, desc = "Resize left" })
map("n", "<M-j>", function() require("tmux").resize_bottom() end, { silent = true, desc = "Resize down" })
map("n", "<M-k>", function() require("tmux").resize_top() end, { silent = true, desc = "Resize up" })
map("n", "<M-l>", function() require("tmux").resize_right() end, { silent = true, desc = "Resize right" })

map("v", "<leader>y", '"+y', opts)
