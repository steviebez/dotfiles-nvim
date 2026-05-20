return {
  "3rd/image.nvim",
  build = false, -- luarocks handles the build
  event = "VeryLazy",
  opts = {
    backend = "kitty", -- you have Kitty ✓
    integrations = {
      markdown = {
        enabled = true,
        download_remote_images = true,
      },
      neorg = { enabled = false },
    },
    max_width = 100,
    max_height = 40,
    max_height_window_percentage = 0.5,
    max_width_window_percentage = 0.5,
    kitty_method = "normal",
  },
}
