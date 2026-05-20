-- in ~/.config/nvim/lua/plugins/terminal.lua
return {
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    opts = {
      size = 15,
      open_mapping = [[<C-\>]], -- Ctrl+\ toggles terminal
      direction = "horizontal",
      shade_terminals = true,
    },
    config = function(_, opts)
      require("toggleterm").setup(opts)

      -- Dedicated terminals you can flip between
      local Terminal = require("toggleterm.terminal").Terminal

      -- Python REPL using venv python
      local python = Terminal:new({
        cmd = "python",
        direction = "horizontal",
        display_name = "Python",
      })

      -- uv run terminal
      local uv_term = Terminal:new({
        cmd = "bash",
        direction = "horizontal",
        display_name = "uv",
      })

      -- IPython (richer REPL)
      local ipython = Terminal:new({
        cmd = "ipython",
        direction = "horizontal",
        display_name = "IPython",
      })

      vim.keymap.set("n", "<leader>tp", function()
        python:toggle()
      end, { desc = "Python REPL" })
      vim.keymap.set("n", "<leader>tu", function()
        uv_term:toggle()
      end, { desc = "uv terminal" })
      vim.keymap.set("n", "<leader>ti", function()
        ipython:toggle()
      end, { desc = "IPython" })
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
  },
}
