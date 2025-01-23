return {
  {
    "nyoom-engineering/oxocarbon.nvim",
    name = "oxocarbon",
    priority = 1000,
    config = function()
      vim.opt.background = "dark"
      vim.cmd("colorscheme oxocarbon")

      -- Basic background transparency
      vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
      vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
      vim.api.nvim_set_hl(0, "NormalNC", { bg = "none" })

      -- Telescope transparency
      vim.api.nvim_set_hl(0, "TelescopeNormal", { bg = "none" })
      vim.api.nvim_set_hl(0, "TelescopeBorder", { bg = "none" })
      vim.api.nvim_set_hl(0, "TelescopePromptNormal", { bg = "none" })
      vim.api.nvim_set_hl(0, "TelescopePromptBorder", { bg = "none" })
      vim.api.nvim_set_hl(0, "TelescopeResultsNormal", { bg = "none" })
      vim.api.nvim_set_hl(0, "TelescopeResultsBorder", { bg = "none" })
      vim.api.nvim_set_hl(0, "TelescopePreviewNormal", { bg = "none" })
      vim.api.nvim_set_hl(0, "TelescopePreviewBorder", { bg = "none" })

      -- Lazygit transparency (expanded)
      vim.api.nvim_set_hl(0, "LazygitNormal", { bg = "none" })
      vim.api.nvim_set_hl(0, "LazygitBorder", { bg = "none" })
      vim.api.nvim_set_hl(0, "LazygitFloatBorder", { bg = "none" })
      vim.api.nvim_set_hl(0, "LazygitPopupNormal", { bg = "none" })
      vim.api.nvim_set_hl(0, "LazygitPopupBorder", { bg = "none" })
      vim.api.nvim_set_hl(0, "LazygitPopupTitle", { bg = "none" })
      vim.api.nvim_set_hl(0, "LazygitCommitViewNormal", { bg = "none" })
      vim.api.nvim_set_hl(0, "LazygitCommitViewBorder", { bg = "none" })
      vim.api.nvim_set_hl(0, "FloatBorder", { bg = "none" }) -- Additional floating window borders
    end,
  },
  {
    "mawkler/modicator.nvim",
    dependencies = { "nyoom-engineering/oxocarbon.nvim" },
    init = function()
      vim.o.cursorline = false
      vim.o.number = true
      vim.o.termguicolors = true
    end,
    opts = {},
  },
}
