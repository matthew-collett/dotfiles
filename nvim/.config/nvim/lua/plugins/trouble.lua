vim.pack.add({
  "https://github.com/folke/trouble.nvim",
})

local trouble = require("trouble")
trouble.setup({
  focus = true,
  auto_preview = false,
})

vim.keymap.set("n", "<leader>xp", "<cmd>Trouble diagnostics toggle<cr>", { desc = "Trouble project diagnostics" })
vim.keymap.set(
  "n",
  "<leader>xf",
  "<cmd>Trouble diagnostics toggle filter.buf=0<cr>",
  { desc = "Trouble file diagnostics" }
)
vim.keymap.set("n", "<leader>xq", "<cmd>Trouble quickfix toggle<cr>", { desc = "Trouble quickfix list" })
