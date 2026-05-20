return {
  "benlubas/molten-nvim",
  dependencies = { "3rd/image.nvim" },
  build = ":UpdateRemotePlugins",
  ft = { "python" },
  init = function()
    -- outputs render via image.nvim in Kitty
    vim.g.molten_image_provider = "image.nvim"
    vim.g.molten_output_win_max_height = 20
    vim.g.molten_auto_open_output = true
    vim.g.molten_virt_text_output = true
    vim.g.molten_virt_lines_off_by_1 = true
  end,
  keys = {
    { "<leader>mi", "<cmd>MoltenInit<cr>", desc = "Molten init kernel" },
    { "<leader>me", "<cmd>MoltenEvaluateOperator<cr>", desc = "Evaluate operator" },
    { "<leader>ml", "<cmd>MoltenEvaluateLine<cr>", desc = "Evaluate line" },
    { "<leader>mv", "<cmd>MoltenEvaluateVisual<cr>", desc = "Evaluate visual", mode = "v" },
    { "<leader>md", "<cmd>MoltenDelete<cr>", desc = "Delete cell output" },
    { "<leader>mh", "<cmd>MoltenHideOutput<cr>", desc = "Hide output" },
    { "<leader>ms", "<cmd>MoltenShowOutput<cr>", desc = "Show output" },
  },
}
