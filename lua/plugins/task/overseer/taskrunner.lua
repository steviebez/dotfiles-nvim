-- plugins/overseer.lua
return {
  "stevearc/overseer.nvim",
  cmd = { "OverseerRun", "OverseerToggle", "OverseerBuild" },
  keys = {
    { "<leader>or", "<cmd>OverseerRun<cr>", desc = "Run task" },
    { "<leader>ot", "<cmd>OverseerToggle<cr>", desc = "Task list" },
    { "<leader>ob", "<cmd>OverseerBuild<cr>", desc = "Build" },
  },
  opts = {
    templates = { "builtin", "user.python" },
    task_list = {
      direction = "bottom",
      min_height = 10,
    },
  },
}
