-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
--
-- add to your keymaps (in plugins/terminal.lua or a mappings file)
vim.keymap.set("n", "<leader>ru", function()
  local file = vim.fn.expand("%:p")
  require("toggleterm").exec("uv run " .. file, 2)
end, { desc = "uv run current file" })
