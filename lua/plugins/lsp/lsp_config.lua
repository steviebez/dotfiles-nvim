return {
  "neovim/nvim-lspconfig",
  dependencies = {
    "jose-elias-alvarez/typescript.nvim",
  },
  ---@type LazyVim.LspOptions
  opts = {
    servers = {
      -- ── Python ─────────────────────────────────────────────────────────
      basedpyright = {
        before_init = function(_, config)
          local uv_venv = vim.fn.getcwd() .. "/.venv"
          if vim.fn.isdirectory(uv_venv) == 1 then
            config.settings.python.pythonPath = uv_venv .. "/bin/python"
            config.settings.python.venvPath = vim.fn.getcwd()
            config.settings.python.venv = ".venv"
          end
        end,
        settings = {
          basedpyright = {
            analysis = {
              autoSearchPaths = true,
              useLibraryCodeForTypes = true,
              diagnosticMode = "workspace",
              typeCheckingMode = "basic", -- bump to "strict" when ready
            },
          },
        },
      },

      -- ── TypeScript (ready for when you need it) ────────────────────────
      tsserver = {},
    },

    setup = {
      tsserver = function(_, opts)
        require("typescript").setup({ server = opts })
        return true -- skip default lspconfig setup
      end,
    },
  },

  keys = {
    -- typescript
    {
      "<leader>co",
      "<cmd>TypescriptOrganizeImports<CR>",
      desc = "Organize Imports",
      ft = { "typescript", "typescriptreact" },
    },
    {
      "<leader>cR",
      "<cmd>TypescriptRenameFile<CR>",
      desc = "Rename File",
      ft = { "typescript", "typescriptreact" },
    },

    -- general lsp (works across all languages)
    { "gd", "<cmd>lua vim.lsp.buf.definition()<cr>", desc = "Go to definition" },
    { "gr", "<cmd>lua vim.lsp.buf.references()<cr>", desc = "References" },
    { "K", "<cmd>lua vim.lsp.buf.hover()<cr>", desc = "Hover docs" },
    { "<leader>ca", "<cmd>lua vim.lsp.buf.code_action()<cr>", desc = "Code action" },
    { "<leader>cr", "<cmd>lua vim.lsp.buf.rename()<cr>", desc = "Rename symbol" },
    { "<leader>cd", "<cmd>lua vim.diagnostic.open_float()<cr>", desc = "Line diagnostics" },
    { "[d", "<cmd>lua vim.diagnostic.goto_prev()<cr>", desc = "Prev diagnostic" },
    { "]d", "<cmd>lua vim.diagnostic.goto_next()<cr>", desc = "Next diagnostic" },
  },
}
