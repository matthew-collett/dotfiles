vim.pack.add({
  "https://github.com/aktersnurra/no-clown-fiesta.nvim",
})

require("no-clown-fiesta").setup({
  transparent = true,
})
vim.cmd.colorscheme("no-clown-fiesta")

-- theme still uses pre-0.10 capture names
local renamed = {
  ["@constant.builtin"] = "@const.builtin",
  ["@constant.macro"] = "@const.macro",
  ["@markup.heading"] = "@markup.title",
  ["@markup.raw"] = "@markup.literal",
  ["@string.special.url"] = "@text.uri",
}
for group, target in pairs(renamed) do
  vim.api.nvim_set_hl(0, group, { link = target })
end
