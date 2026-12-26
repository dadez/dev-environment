vim.pack.add({
    'https://github.com/folke/snacks.nvim',
    'https://github.com/nvim-tree/nvim-web-devicons',
})

--- function for display plugin status
local function pack_status()
  local plugins = vim.pack.get()
  local total, active = #plugins, 0

  for _, plugin in ipairs(plugins) do
    if plugin.active then
      active = active + 1
    end
  end

  return {
    align = "center",
    padding = 1,
    text = {
      { ("vim.pack: %d active / %d managed"):format(active, total) },
    },
  }
end

-- function for dispaly (notify) about available plugins updates
vim.g.pack_updates_available = nil

vim.api.nvim_create_user_command("PackCheckUpdates", function()
  local plugins = vim.pack.get(nil, { offline = false })
  local count = 0

  for _, plugin in ipairs(plugins) do
    if plugin.rev and plugin.rev_to and plugin.rev ~= plugin.rev_to then
      count = count + 1
    end
  end

  vim.g.pack_updates_available = count
  vim.notify(("vim.pack: %d update(s) available"):format(count))
end, {})

local function pack_updates_section()
  local count = vim.g.pack_updates_available

  return {
    align = "center",
    padding = 1,
    text = {
      { count == nil and "vim.pack: run :PackCheckUpdates" or
        ("vim.pack: %d update(s) available"):format(count) },
    },
  }
end

--- end of own functions

local Snacks = require('snacks')

Snacks.setup({
    dashboard = {
      enabled = true,
      preset = {
      header = [[
                                                                   
       ████ ██████           █████      ██                     
      ███████████             █████                             
      █████████ ███████████████████ ███   ███████████   
     █████████  ███    █████████████ █████ ██████████████   
    █████████ ██████████ █████████ █████ █████ ████ █████   
  ███████████ ███    ███ █████████ █████ █████ ████ █████  
 ██████  █████████████████████ ████ █████ █████ ████ ██████ 
      ]],
      },
      sections = {
        { section = 'header' },
        { section = "keys", title = "KeyMaps", indent = 3, gap = 0, padding = 1, icon = "󰹯 " },
        -- { section = 'recent_files', icon = ' ', title = 'Recent Files', cwd = true, indent = 3, padding = 2 },
        -- { icon = " ", title = "Projects", section = "projects", indent = 3, padding = 2 },
        -- { section = "startup" },
      --
        { section = 'recent_files', icon = ' ', title = 'Recent Files', cwd = true, indent = 3, padding = 2 },
        { section = "projects", icon = " ", title = "Projects", indent = 3, padding = 1 },
        { title = "Plugins", icon = ' ' },
        {
          action = ":lua vim.pack.update()",
          key = "U",
          desc = "Update Plugins",
          indent = 3,
        },
        {
          action = ":PackCheckUpdates",
          key = "C",
          desc = "Check Plugins",
          indent = 3,
          padding = 1,
        },
        {
          pack_status,
        },
      },
    },
    indent = { enabled = true },
    input = { enabled = true },
    notifier = { enabled = true },
    terminal = { enabled = true },
    -- win = {
    --   enabled = true,
    --   -- file = vim.api.nvim_get_runtime_file("README.md", false)[1],
    -- },
    zen = { enabled = true },
})

vim.keymap.set("n", "<leader>T", function()
  Snacks.terminal()
end, { desc = "Open terminal" })

vim.keymap.set("n", "<leader>z", function()
  Snacks.zen()
end, { desc = "Zoom" })

