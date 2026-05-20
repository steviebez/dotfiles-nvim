local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  spec = {
    { "LazyVim/LazyVim", import = "lazyvim.plugins" },
    { import = "lazyvim.plugins.extras.ui.mini-starter" },
    { import = "lazyvim.plugins.extras.lang.json" },
    { import = "lazyvim.plugins.extras.lang.typescript.vtsls" }, -- ← replaced
    { import = "plugins" }, -- ← picks up all subdirs
    { import = "plugins.ai" }, -- ← picks up all subdirs
    { import = "plugins.git" }, -- ← picks up all subdirs
    { import = "plugins.grep" }, -- ← picks up all subdirs
    { import = "plugins.lsp" }, -- ← picks up all subdirs
    { import = "plugins.python" }, -- ← picks up all subdirs
    { import = "plugins.render" }, -- ← picks up all subdirs
    { import = "plugins.repl" }, -- ← picks up all subdirs
    { import = "plugins.syntax" }, -- ← picks up all subdirs
    { import = "plugins.task" }, -- ← picks up all subdirs
    { import = "plugins.terminal" }, -- ← picks up all subdirs
  },
  defaults = {
    lazy = true,
    version = false,
  },
  install = { colorscheme = { "tokyonight", "habamax" } },
  checker = {
    enabled = true,
    notify = false,
  },
  performance = {
    rtp = {
      disabled_plugins = {
        "gzip",
        "tarPlugin",
        "tohtml",
        "tutor",
        "zipPlugin",
      },
    },
  },
})
