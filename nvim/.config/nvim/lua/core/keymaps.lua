vim.g.mapleader = " "

vim.keymap.set({ "n", "v" }, "<leader>d", [["_d]], { desc = "Delete without yanking" })

vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move lines down in visual selection" })
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move lines up in visual selection" })

vim.keymap.set("v", "<", "<gv", { desc = "Unindent and keep selection" })
vim.keymap.set("v", ">", ">gv", { desc = "Indent and keep selection" })

vim.keymap.set("n", "J", "mzJ`z", { desc = "Join lines without moving cursor" })

vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "Move down in buffer with cursor centered" })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "Move up in buffer with cursor centered" })

vim.keymap.set("n", "<Esc>", function()
  vim.cmd.nohlsearch()
  vim.api.nvim_buf_clear_namespace(0, vim.api.nvim_create_namespace("nvim.multicursor"), 0, -1)
end, { desc = "Clear search highlighting and multicursors" })

vim.keymap.set("n", "n", "nzzzv", { desc = "Next search result cursor centered" })
vim.keymap.set("n", "N", "Nzzzv", { desc = "Previous search result cursor centered" })

vim.keymap.set(
  "n",
  "<leader>s",
  [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]],
  { desc = "Replace word cursor is on globally" }
)

vim.keymap.set("n", "<leader>cp", function()
  local filePath = vim.fn.expand("%:~")
  vim.fn.setreg("+", filePath)
  print("File path copied to clipboard: " .. filePath)
end, { desc = "Copy file path to clipboard" })

vim.keymap.set("n", "<leader>u", function()
  vim.cmd.packadd("nvim.undotree")
  vim.cmd.Undotree()
end, { desc = "Toggle builtin undotree" })

vim.keymap.set("n", "<leader>R", "<cmd>restart<cr>", { desc = "Restart config (:restart)" })

-- splits
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Focus split left" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Focus split below" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Focus split above" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Focus split right" })
vim.keymap.set("n", "<leader>w|", "<C-w>v", { desc = "Split side by side" })
vim.keymap.set("n", "<leader>w-", "<C-w>s", { desc = "Split stacked" })
vim.keymap.set("n", "<leader>w=", "<C-w>=", { desc = "Make splits equal size" })
vim.keymap.set("n", "<leader>wx", "<C-w>q", { desc = "Close split" })
vim.keymap.set("n", "<leader>wz", function()
  require("snacks").zen.zoom()
end, { desc = "Zoom split" })
