--- run nvim commands in the floating box
vim.pack.add({
  { src = 'https://github.com/folke/noice.nvim' },
  { src = 'https://github.com/MunifTanjim/nui.nvim' },
})

require('noice').setup({
  cmdline = {
    view = 'cmdline_popup',
  },
  presets = {
    command_palette = true,
  },
})

