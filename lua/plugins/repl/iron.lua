return {
  "Vigemus/iron.nvim",
  ft = { "python" },
  config = function()
    require("iron.core").setup({
      config = {
        repl_definition = {
          python = {
            command = function()
              -- use venv ipython if available, fallback to system
              local uv_ipython = vim.fn.getcwd() .. "/.venv/bin/ipython"
              if vim.fn.executable(uv_ipython) == 1 then
                return { uv_ipython }
              end
              return { "ipython" }
            end,
          },
        },
        repl_open_cmd = require("iron.view").split.vertical.botright(0.4),
      },
      keymaps = {
        send_motion = "<leader>rc",
        visual_send = "<leader>rc",
        send_file = "<leader>rf",
        send_line = "<leader>rl",
        send_mark = "<leader>rm",
        cr = "<leader>r<cr>",
        interrupt = "<leader>r<space>",
        exit = "<leader>rq",
        clear = "<leader>rx",
      },
    })
  end,
}
