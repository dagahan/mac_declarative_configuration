return {
  {
    "neovim/nvim-lspconfig",
    opts = { servers = { tinymist = { mason = false } } },
  },
  {
    "chomosuke/typst-preview.nvim",
    opts = { dependencies_bin = { websocat = "websocat" } },
  },
}
