vim.pack.add({
  "https://github.com/folke/snacks.nvim",
})

local snacks = require("snacks")

snacks.setup({
  notifier = { enabled = false },
  input = { enabled = true },
  quickfile = { enabled = true },
  picker = {
    enabled = true,
    matchers = {
      frecency = true,
      sort_empty = true,
    },
    exclude = {
      ".git",
      "node_modules",
      "dist",
      "build",
    },
    formatters = {
      file = {
        filename_first = true,
      },
    },
    sources = {
      files = { hidden = true },
      grep = { hidden = true },
    },
  },
  dashboard = {
    enabled = true,
    sections = {
      { section = "header" },
      { section = "keys", gap = 1, padding = 1 },
    },
  },
})

-- pickers
vim.keymap.set("n", "<leader>pf", function()
  snacks.picker.smart()
end, { desc = "Find files (open, recent, and project)" })
vim.keymap.set("n", "<leader>pw", function()
  snacks.picker.grep_word()
end, { desc = "Grep word under cursor" })
vim.keymap.set("n", "<leader>pg", function()
  snacks.picker.grep()
end, { desc = "Live grep" })
vim.keymap.set("n", "<leader>ph", function()
  snacks.picker.help()
end, { desc = "Search help tags" })
vim.keymap.set("n", "<leader>pk", function()
  snacks.picker.keymaps()
end, { desc = "Search keymaps" })

-- git
vim.keymap.set("n", "<leader>gc", function()
  snacks.picker.git_branches()
end, { desc = "Pick git branch" })
vim.keymap.set("n", "<leader>gbl", function()
  snacks.git.blame_line()
end, { desc = "Git blame current line" })

-- misc
vim.keymap.set("n", "<leader>cr", function()
  snacks.rename.rename_file()
end, { desc = "Rename current file" })
vim.keymap.set("n", "<leader>bd", function()
  snacks.bufdelete()
end, { desc = "Delete buffer" })
vim.keymap.set("n", "<leader>D", function()
  snacks.dashboard.open()
end, { desc = "Open dashboard" })
