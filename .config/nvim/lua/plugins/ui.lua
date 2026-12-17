return {
  -- Guide line at column 80
  {
    "lukas-reineke/virt-column.nvim",
    event = "VeryLazy",
    opts = {
      char = { "┆" },
      virtcolumn = "80",
      highlight = { "NonText" },
    },
  },

  -- Plain command line and messages instead of noice's popups
  { "folke/noice.nvim", enabled = false },

  -- Language server progress in the corner (noice used to show this)
  {
    "j-hui/fidget.nvim",
    event = "LspAttach",
    opts = {
      notification = {
        window = { winblend = 0, border = "rounded" },
      },
    },
  },

  -- Floating file name in the top right of each window
  {
    "b0o/incline.nvim",
    event = "BufReadPre",
    opts = {
      window = { margin = { vertical = 0, horizontal = 1 } },
      hide = { cursorline = true },
      render = function(props)
        local filename = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(props.buf), ":t")
        if filename == "" then
          filename = "[No Name]"
        end
        local icon, hl = require("mini.icons").get("file", filename)
        if vim.bo[props.buf].modified then
          filename = "[*]" .. filename
        end
        return { { icon, group = hl }, { " " }, { filename } }
      end,
    },
  },

  -- The top bar shows tabs, not every open buffer
  {
    "akinsho/bufferline.nvim",
    opts = {
      options = {
        mode = "tabs",
        show_buffer_close_icons = false,
        show_close_icon = false,
      },
    },
  },

  -- File explorer on the right, with dotfiles visible
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        sources = {
          -- Show dotfiles and gitignored files (like .env), but skip build and dependency folders
          files = {
            hidden = true,
            ignored = true,
            exclude = { ".git", "node_modules", "dist", "build", ".next", ".turbo", "coverage", ".venv", "__pycache__", ".DS_Store" },
          },
          grep = { hidden = true },
          explorer = {
            hidden = true,
            layout = { layout = { position = "right" } },
          },
        },
      },
    },
  },
}
