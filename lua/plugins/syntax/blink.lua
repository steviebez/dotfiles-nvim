-- plugins/blink.lua
return {
  "saghen/blink.cmp",
  build = "cargo build --release", -- compiles the native fuzzy matcher
  event = "InsertEnter",
  opts = {
    completion = {
      menu = {
        direction_priority = { "s", "n" },
        border = "rounded",
      },
      documentation = {
        auto_show = true,
        auto_show_delay_ms = 200,
        window = { border = "rounded" },
      },
      ghost_text = { enabled = true },
    },
    keymap = { preset = "default" },
    sources = {
      default = { "lsp", "path", "snippets", "buffer" },
    },
  },
}
