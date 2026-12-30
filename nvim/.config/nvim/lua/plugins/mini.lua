vim.pack.add({
  "https://github.com/nvim-mini/mini.nvim",
  "https://github.com/rafamadriz/friendly-snippets",
})

-- notifications
local MiniNotify = require("mini.notify")
MiniNotify.setup({
  content = {
    format = function(notif)
      return notif.msg
    end,
  },
})

--  surroundings
local MiniSurround = require("mini.surround")
MiniSurround.setup()

-- autopairs
local MiniPairs = require("mini.pairs")
MiniPairs.setup()

-- trailing whitespace
local MiniTrailspace = require("mini.trailspace")
vim.api.nvim_create_autocmd("BufWritePre", {
  callback = function()
    if vim.bo.filetype ~= "markdown" then
      MiniTrailspace.trim()
    end
    MiniTrailspace.trim_last_lines()
  end,
})

-- split/join arguments
local MiniSplitjoin = require("mini.splitjoin")
MiniSplitjoin.setup({
  mappings = { toggle = "" },
})
vim.keymap.set({ "n", "x" }, "sj", function()
  MiniSplitjoin.join()
end, { desc = "Join arguments" })
vim.keymap.set({ "n", "x" }, "sk", function()
  MiniSplitjoin.split()
end, { desc = "Split arguments" })

-- diff (hunks)
local MiniDiff = require("mini.diff")
MiniDiff.setup({
  source = MiniDiff.gen_source.git(),
})
vim.api.nvim_set_hl(0, "MiniDiffSignAdd", { link = "GitSignsAdd" })
vim.api.nvim_set_hl(0, "MiniDiffSignChange", { link = "GitSignsChange" })
vim.api.nvim_set_hl(0, "MiniDiffSignDelete", { link = "GitSignsDelete" })

-- icons
local MiniIcons = require("mini.icons")
MiniIcons.setup()
MiniIcons.mock_nvim_web_devicons()

-- snippets
local MiniSnippets = require("mini.snippets")
MiniSnippets.setup({
  snippets = {
    MiniSnippets.gen_loader.from_lang(),
  },
})

-- key hints
local MiniClue = require("mini.clue")
MiniClue.setup({
  window = {
    config = { width = "auto" },
  },
  triggers = {
    { mode = { "n", "x" }, keys = "<Leader>" },
    { mode = { "n", "x" }, keys = "g" },
    { mode = { "n", "x" }, keys = "z" },
    { mode = "n", keys = "<C-w>" },
    { mode = { "n", "x" }, keys = "s" },
    { mode = "n", keys = "[" },
    { mode = "n", keys = "]" },
  },
  clues = {
    MiniClue.gen_clues.square_brackets(),
    MiniClue.gen_clues.g(),
    MiniClue.gen_clues.z(),
    MiniClue.gen_clues.windows(),
  },
})
