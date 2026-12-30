vim.pack.add({
  "https://github.com/mfussenegger/nvim-lint",
})

local lint = require("lint")

lint.linters_by_ft = {
  go = { "golangcilint" },
  python = { "ruff" },
}

-- lint on open, save, and leaving insert mode
vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
  callback = function()
    lint.try_lint(nil, { cwd = vim.fs.root(0, { "go.work", "go.mod" }) })
  end,
})
