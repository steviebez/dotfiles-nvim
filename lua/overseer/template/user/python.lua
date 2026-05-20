-- overseer/template/user/python.lua
return {
  name = "uv run",
  builder = function()
    local file = vim.fn.expand("%:p")
    local venv_python = vim.fn.getcwd() .. "/.venv/bin/python"
    local python = vim.fn.executable(venv_python) == 1 and venv_python or "python"
    return {
      cmd = { python },
      args = { file },
      name = "Run " .. vim.fn.expand("%:t"),
      components = { "default" },
    }
  end,
  condition = { filetype = { "python" } },
}
