-- ~/.config/nvim/lua/plugins/snacks.lua

vim.pack.add({ 'https://github.com/folke/snacks.nvim' })

require('snacks').setup({
  bigfile = { enabled = true },
  dashboard = {
    enabled = true,
    sections = {
      { section = 'header' }, { section = 'keys', gap = 1, padding = 1 },
      { section = 'recent_files', limit = 8, padding = 1 }, { section = 'projects', limit = 5, padding = 1 },
    },
  },
  explorer = { enabled = true },
  input = { enabled = true },
  notifier = { enabled = true },
  picker = { enabled = true },
  quickfile = { enabled = true },
  statuscolumn = { enabled = true },
  scroll = { enabled = true },
})

local map = vim.keymap.set

-- Search (Picker)
map('n', '<Leader><Space>', function() Snacks.picker.smart() end, { desc = 'Smart Find Files' })
map('n', '<Leader>fb', function() Snacks.picker.buffers() end, { desc = 'Find Buffers' })
map('n', '<Leader>fd', function() Snacks.picker.diagnostics() end, { desc = 'Diagnostics' })
map('n', '<Leader>fg', function() Snacks.picker.grep() end, { desc = 'Grep' })
map('n', '<Leader>ff', function() Snacks.picker.files() end, { desc = 'Find Files' })
map('n', '<Leader>fr', function() Snacks.picker.recent() end, { desc = 'Recent Files' })
map('n', '<Leader>:', function() Snacks.picker.command_history() end, { desc = 'Command History' })

-- Buffers
map('n', '<Leader>bb', function() Snacks.picker.buffers() end, { desc = 'Buffer List' })
map('n', '<Leader>bd', function() Snacks.bufdelete() end, { desc = 'Delete Buffer (keep window)' })

-- File Manager (Explorer)
map('n', '<Leader>e', function() Snacks.explorer({ layout = { layout = { width = 25 } } }) end, { desc = 'File Explorer' })

-- Git & Terminal
map('n', '<Leader>gg', function() Snacks.lazygit() end, { desc = 'Open Lazygit' })
map('n', '<Leader>gb', function() Snacks.git.blame_line() end, { desc = 'Git Blame Line' })
map({ 'n', 't' }, '<C-/>', function() Snacks.terminal() end, { desc = 'Toggle Terminal' })

-- Misc
map('n', '<Leader>nh', function() Snacks.notifier.show_history() end, { desc = 'Notification History' })
map('n', '<Leader>z', function() Snacks.zen() end, { desc = 'Zen Mode' })
