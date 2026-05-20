-- plugins/toggleterm.lua
return {
  "akinsho/toggleterm.nvim",
  version = "*",
  keys = {
    { "<C-\\>", desc = "Toggle terminal" },
    { "<leader>tf", "<cmd>ToggleTerm direction=float<cr>", desc = "Float terminal" },
    { "<leader>th", "<cmd>ToggleTerm direction=horizontal<cr>", desc = "Horizontal terminal" },
    { "<leader>tv", "<cmd>ToggleTerm direction=vertical<cr>", desc = "Vertical terminal" },
    { "<leader>tu", "<cmd>ToggleTerm direction=float<cr>", desc = "UV terminal" },
  },
  opts = {
    open_mapping = [[<C-\>]],
    direction = "float",
    float_opts = { border = "curved" },
    -- auto-activate uv venv when terminal opens in a project
    on_open = function(term)
      local venv = vim.fn.getcwd() .. "/.venv/bin/activate"
      if vim.fn.filereadable(venv) == 1 then
        term:send("source " .. venv, false)
      end
    end,
  },
}
