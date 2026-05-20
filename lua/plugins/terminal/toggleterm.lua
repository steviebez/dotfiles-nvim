-- plugins/toggleterm.lua
return {
  "akinsho/toggleterm.nvim",
  version = "*",
  keys = {
    { "<C-\\>", desc = "Toggle terminal" },
  },
  opts = {
    open_mapping = [[<C-\>]],
    direction = "horizontal",
    size = 15,
    shade_terminals = true,
    float_opts = { border = "curved" },
  },
  config = function(_, opts)
    require("toggleterm").setup(opts)

    local Terminal = require("toggleterm.terminal").Terminal

    -- Python REPL using venv python
    local python = Terminal:new({
      cmd = "python",
      direction = "horizontal",
      display_name = "Python",
      on_open = function(term)
        local venv = vim.fn.getcwd() .. "/.venv/bin/activate"
        if vim.fn.filereadable(venv) == 1 then
          term:send("source " .. venv, false)
        end
      end,
    })

    -- uv run terminal
    local uv_term = Terminal:new({
      cmd = "bash",
      direction = "horizontal",
      display_name = "uv",
      on_open = function(term)
        local venv = vim.fn.getcwd() .. "/.venv/bin/activate"
        if vim.fn.filereadable(venv) == 1 then
          term:send("source " .. venv, false)
        end
      end,
    })

    -- IPython (richer REPL)
    local ipython = Terminal:new({
      cmd = "ipython",
      direction = "horizontal",
      display_name = "IPython",
    })

    vim.keymap.set("n", "<leader>tp", function() python:toggle() end, { desc = "Python REPL" })
    vim.keymap.set("n", "<leader>tu", function() uv_term:toggle() end, { desc = "uv terminal" })
    vim.keymap.set("n", "<leader>ti", function() ipython:toggle() end, { desc = "IPython" })
    vim.keymap.set("n", "<leader>tf", "<cmd>ToggleTerm direction=float<cr>", { desc = "Float terminal" })
    vim.keymap.set("n", "<leader>tt", "<cmd>ToggleTerm<cr>", { desc = "Terminal" })

    -- Send current line to terminal
    vim.keymap.set("n", "<leader>tl", function()
      local line = vim.api.nvim_get_current_line()
      require("toggleterm").exec(line, 1)
    end, { desc = "Send line to terminal" })

    -- Send visual selection to terminal
    vim.keymap.set("v", "<leader>ts", function()
      vim.cmd('normal! "vy')
      local sel = vim.fn.getreg("v")
      require("toggleterm").exec(sel, 1)
    end, { desc = "Send selection to terminal" })
  end,
}
