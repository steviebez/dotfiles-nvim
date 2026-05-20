-- plugins/auto-session.lua
return {
  "rmagatti/auto-session",
  lazy = false, -- must load immediately, not lazily
  dependencies = { "nvim-telescope/telescope.nvim" },
  keys = {
    { "<leader>qs", "<cmd>SessionSearch<cr>", desc = "Search sessions" },
    { "<leader>qd", "<cmd>Autosession delete<cr>", desc = "Delete session" },
  },
  opts = {
    auto_save = true,
    auto_restore = true,
    suppressed_dirs = { "~/", "~/Downloads" }, -- don't save sessions here
    session_lens = {
      load_on_setup = true,
    },
  },
}
