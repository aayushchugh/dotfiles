-- Most parsers arrive with the LazyVim lang extras. These are the extra ones.
vim.filetype.add({ extension = { mdx = "mdx" } })
vim.treesitter.language.register("markdown", "mdx")

return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "css",
        "gitignore",
        "http",
        "prisma",
      },
    },
  },
}
