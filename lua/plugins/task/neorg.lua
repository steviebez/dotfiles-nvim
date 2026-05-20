-- plugins/neorg.lua
return {
  "nvim-neorg/neorg",
  build = ":Neorg sync-parsers",
  ft = "norg",
  cmd = "Neorg",
  dependencies = { "nvim-lua/plenary.nvim" },
  keys = {
    { "<leader>nn", "<cmd>Neorg workspace notes<cr>", desc = "Open notes" },
    { "<leader>ni", "<cmd>Neorg index<cr>", desc = "Notes index" },
    { "<leader>nj", "<cmd>Neorg journal today<cr>", desc = "Today's journal" },
  },
  opts = {
    load = {
      ["core.defaults"] = {},
      ["core.concealer"] = {},
      ["core.dirman"] = {
        config = {
          workspaces = {
            notes = "~/notes", -- general notes
            projects = "~/notes/projects", -- per-project notes
          },
          default_workspace = "notes",
        },
      },
      ["core.journal"] = {
        config = { workspace = "notes" },
      },
    },
  },
}
