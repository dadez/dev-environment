--- undo history
vim.pack.add({
  { src = 'https://github.com/XXiaoA/atone.nvim' },
})

require('atone').setup({
  layout = {
    scope = "window",
    width = 0.50,
  },
  diff_float = {
      --- width of the diff float as a fraction of the editor width (0–1)
      width = 0.8,
      --- height of the diff float as a fraction of the editor height (0–1)
      height = 0.8,
      --- close the centred diff float when it loses focus.
      autoclose = true,
  },
  ui = {
    border = "single",
    compact = true,
    branch_symbols = "auto",
  },
})

vim.keymap.set('n', "<leader>H", '<cmd>Atone toggle<cr>', {
  desc = "Toggle undo tree (atone)",
})
