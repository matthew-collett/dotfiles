vim.opt.termguicolors = true
vim.opt.nu = true
vim.opt.relativenumber = true

-- indentation
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.wrap = false

-- backup and undo
vim.opt.swapfile = false
vim.opt.undofile = true

-- search
vim.opt.inccommand = "split"
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.grepprg = "rg --vimgrep"

-- ui
vim.opt.scrolloff = 8
vim.opt.signcolumn = "yes"
vim.opt.laststatus = 3

-- window splits
vim.opt.splitright = true
vim.opt.splitbelow = true

-- misc
vim.opt.guicursor = ""
vim.opt.updatetime = 50
vim.opt.clipboard:append("unnamedplus")
vim.opt.cmdheight = 0

-- highlight yanked and pasted text
vim.api.nvim_create_autocmd({ "TextYankPost", "TextPutPost" }, {
  desc = "Highlight yanked and pasted text",
  callback = function()
    vim.hl.hl_op()
  end,
})
