return {
  "MeanderingProgrammer/render-markdown.nvim",
  dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
  ft = { "markdown", "quarto" },
  opts = {
    heading = { enabled = true },
    code = { enabled = true, style = "full" },
    bullet = { enabled = true },
    checkbox = { enabled = true },
    table = { enabled = true },
    -- works great alongside molten for .ipynb markdown cells
  },
  keys = {
    { "<leader>tm", "<cmd>RenderMarkdown toggle<cr>", desc = "Toggle markdown render" },
  },
}
