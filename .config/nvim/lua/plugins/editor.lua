return {
  -- One set of keys for nvim splits and tmux panes (keys are in lua/config/keymaps.lua)
  {
    "aserowy/tmux.nvim",
    lazy = true,
    opts = {
      copy_sync = { enable = false }, -- the system clipboard already does this job
      navigation = { enable_default_keybindings = false },
      resize = { enable_default_keybindings = false },
    },
  },

  -- Move the visual selection around with H/J/K/L
  {
    "nvim-mini/mini.move",
    event = "VeryLazy",
    opts = {
      mappings = {
        left = "H",
        right = "L",
        down = "J",
        up = "K",

        line_left = "",
        line_right = "",
        line_down = "",
        line_up = "",
      },
    },
  },

  -- Multiple cursors (Ctrl-n on a word to start)
  { "mg979/vim-visual-multi", event = "VeryLazy" },

  -- Shows and updates dependency versions inside package.json
  {
    "vuki656/package-info.nvim",
    dependencies = { "MunifTanjim/nui.nvim" },
    ft = "json",
    opts = {
      autostart = false,
      package_manager = "npm",
      hide_up_to_date = true,
    },
    -- stylua: ignore
    keys = {
      { "<leader>cpt", function() require("package-info").toggle() end, desc = "Toggle package versions" },
      { "<leader>cpd", function() require("package-info").delete() end, desc = "Delete package" },
      { "<leader>cpu", function() require("package-info").update() end, desc = "Update package" },
      { "<leader>cpi", function() require("package-info").install() end, desc = "Install package" },
      { "<leader>cpc", function() require("package-info").change_version() end, desc = "Change package version" },
    },
  },

  -- Dims everything except the code block you are in (:Twilight)
  {
    "folke/twilight.nvim",
    cmd = { "Twilight", "TwilightEnable", "TwilightDisable" },
    opts = {
      context = 0,
      expand = {
        "function",
        "method",
        "table",
        "if_statement",
        "function_declaration",
        "method_declaration",
        "pair",
      },
    },
  },

  -- Vim motion practice game (:VimBeGood)
  { "ThePrimeagen/vim-be-good", cmd = "VimBeGood" },
}
