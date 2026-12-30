vim.pack.add({
  "https://github.com/esmuellert/codediff.nvim",
  "https://github.com/MunifTanjim/nui.nvim",
  "https://github.com/georgeguimaraes/review.nvim",
})

require("review").setup({
  keymaps = {
    next_file = "<C-n>",
    prev_file = "<C-p>",
  },
  export = {
    header = "Address these comments following `~/.claude/references/review.md`. Lines prefixed with ~ refer to the old side of the diff.",
  },
})

vim.keymap.set("n", "<leader>rr", "<cmd>Review<cr>", { desc = "Review working tree" })
vim.keymap.set("n", "<leader>rc", "<cmd>Review commits<cr>", { desc = "Review commits" })
vim.keymap.set("n", "<leader>rb", "<cmd>Review branch<cr>", { desc = "Review branch" })
vim.keymap.set({ "n", "x" }, "<leader>rn", ":Review note<cr>", { desc = "Review note here" })
vim.keymap.set("n", "<leader>re", "<cmd>Review edit<cr>", { desc = "Review edit comment" })
vim.keymap.set("n", "<leader>rd", "<cmd>Review delete<cr>", { desc = "Review delete comment" })
