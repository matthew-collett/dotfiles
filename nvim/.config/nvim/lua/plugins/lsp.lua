vim.pack.add({
  "https://github.com/neovim/nvim-lspconfig",
  "https://github.com/mason-org/mason.nvim",
  "https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim",
})

local mason = require("mason")
mason.setup()

local tool_installer = require("mason-tool-installer")
tool_installer.setup({
  ensure_installed = {
    "vtsls",
    "eslint-lsp",
    "tombi",
    "bash-language-server",
    "json-lsp",
    "yaml-language-server",
    "eslint_d",
    "prettier",
  },
  auto_update = true,
  run_on_start = true,
  debounce_hours = 24,
})

vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })

vim.diagnostic.config({
  virtual_text = false,
  virtual_lines = { current_line = true },
  float = { border = "rounded", source = true },
})

vim.lsp.enable({
  "lua_ls",
  "gopls",
  "vtsls",
  "eslint",
  "tombi",
  "bashls",
  "jsonls",
  "yamlls",
  "sourcekit",
})
