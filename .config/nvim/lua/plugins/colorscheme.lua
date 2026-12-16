return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    opts = {
      flavour = "mocha", -- latte, frappe, macchiato, or mocha
      transparent_background = true, -- the terminal's own background shows through
      float = { transparent = true },
      styles = {
        comments = { "italic" },
        keywords = { "italic" },
      },
    },
  },

  {
    "LazyVim/LazyVim",
    -- "catppuccin-mocha", not "catppuccin": Neovim 0.13 bundles its own plain "catppuccin"
    -- scheme, which would win at startup and ignore the options above.
    opts = { colorscheme = "catppuccin-mocha" },
  },

  -- Colours the line number of the cursor line by the current mode
  {
    "mawkler/modicator.nvim",
    dependencies = "catppuccin",
    event = "VeryLazy",
    init = function()
      vim.o.cursorline = true
      vim.o.cursorlineopt = "number"
      vim.o.number = true
    end,
    opts = {},
  },
}
