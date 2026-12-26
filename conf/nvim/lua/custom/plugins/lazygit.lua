-- -- nvim v0.8.0
-- return {
--     "kdheepak/lazygit.nvim",
--     lazy = true,
--     cmd = {
--         "LazyGit",
--         "LazyGitConfig",
--         "LazyGitCurrentFile",
--         "LazyGitFilter",
--         "LazyGitFilterCurrentFile",
--     },
--     -- optional for floating window border decoration
--     dependencies = {
--         "nvim-lua/plenary.nvim",
--     },
--     -- setting the keybinding for LazyGit with 'keys' is recommended in
--     -- order to load the plugin when the command is run for the first time
--     keys = {
--         { "<leader>lg", "<cmd>LazyGit<cr>", desc = "LazyGit" }
--     }
-- }
-- nvim v0.12+
vim.pack.add({
  { src = 'https://github.com/kdheepak/lazygit.nvim' },
  -- you will most likely also need plenary dependency if you are manually managing packages:
  { src = 'https://github.com/nvim-lua/plenary.nvim'},
})


vim.keymap.set('n', '<Leader>lg', '<cmd>LazyGit<CR>', { desc = 'Open LazyGit' } )
