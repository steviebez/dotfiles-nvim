-- in ~/.config/nvim/lua/plugins/python.lua  (create this file)
return {
  -- DAP (debugger) -- venv-selector needs this to exist
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      "mfussenegger/nvim-dap-python",
      "rcarriga/nvim-dap-ui",
      "nvim-neotest/nvim-nio",
    },
    config = function()
      local dap = require("dap")
      local dapui = require("dapui")
      dapui.setup()
      -- use whichever python is active in the venv
      require("dap-python").setup("python")
      dap.listeners.after.event_initialized["dapui_config"] = function()
        dapui.open()
      end
    end,
  },

  -- venv selector -- fixed config
  {
    "linux-cultist/venv-selector.nvim",
    branch = "regexp", -- important: use regexp branch not main
    dependencies = { "neovim/nvim-lspconfig", "nvim-telescope/telescope.nvim" },
    opts = {
      settings = {
        options = {
          notify_user_on_venv_activation = true,
        },
      },
    },
    keys = {
      { "<leader>vs", "<cmd>VenvSelect<cr>", desc = "Select venv" },
      { "<leader>vc", "<cmd>VenvSelectCached<cr>", desc = "Cached venv" },
    },
  },
}
