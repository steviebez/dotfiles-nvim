return {
  "yetone/avante.nvim",
  event = "VeryLazy",
  build = "make",
  opts = {
    providers = {
      ollama = {
        endpoint = "http://127.0.0.1:11434",
        timeout = 30000, -- Timeout in milliseconds
        options = {
          temperature = 0.75,
          num_ctx = 20480,
          keep_alive = "2m",
        },
      },
    },
  },
}
