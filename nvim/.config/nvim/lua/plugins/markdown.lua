vim.pack.add({
  "https://github.com/MeanderingProgrammer/render-markdown.nvim",
})

local render_markdown = require("render-markdown")
render_markdown.setup({})

vim.keymap.set("n", "<leader>e", function()
  render_markdown.toggle()
end, { desc = "Toggle markdown rendering" })
