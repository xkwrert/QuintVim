------------------
--- vim.option ---
------------------
vim.o.number = true
vim.o.relativenumber = true
vim.o.mouse = 'a'
vim.o.undofile = true
vim.o.smartcase = true
vim.o.cursorline = true
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.softtabstop = 2
vim.opt.expandtab = true
vim.opt.wrap = true
vim.opt.linebreak = true
vim.opt.breakindent = true
vim.opt.showbreak = '↳'
vim.opt.clipboard = 'unnamedplus'
vim.opt.scrolloff = 8

vim.opt.termguicolors = true

---------------
--- keybind ---
---------------
vim.g.mapleader = ' ' 

vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

vim.keymap.set('n', ';', ':')
vim.keymap.set('x', ';', ':', { desc = 'Enter command mode (visual)' })

vim.keymap.set('n', '<Leader>w', '<cmd>write<CR>', { desc = 'save file' })
vim.keymap.set('n', '<Leader>q', '<cmd>quit<CR>', { desc = 'quit' })
vim.keymap.set('n', '<Leader>x', '<cmd>x<CR>', { desc = 'Save and quit' })

-- split window
vim.keymap.set('n', '<Leader>wh', '<cmd>split<CR><C-w>w', { desc = 'split horizontal' })
vim.keymap.set('n', '<Leader>wv', '<cmd>vsplit<CR><C-w>w', { desc = 'split vertical' })
-- close window
vim.keymap.set('n', '<Leader>wc', '<cmd>close<CR>', { silent = true, desc = 'Close current window' })
-- resize window
vim.keymap.set('n', '<C-Up>', ':resize -2<CR>', { silent = true, desc = 'Resize window up' })
vim.keymap.set('n', '<C-Down>', ':resize +2<CR>', { silent = true, desc = 'Resize window down' })
vim.keymap.set('n', '<C-Left>', ':vertical resize -2<CR>', { silent = true, desc = 'Resize window left' })
vim.keymap.set('n', '<C-Right>', ':vertical resize +2<CR>', { silent = true, desc = 'Resize window right' })


-----------------
--- mini.nvim ---
-----------------
vim.pack.add({ "https://github.com/nvim-mini/mini.nvim" })

require('mini.basics').setup({
  options = {
    basic = true, 
    extra_ui = true,  
    win_borders = 'single', 
  },
  mappings = {
    basic = true, 
    windows = true, 
  },
  autocommands = {
    basic = true,  
    relnum_in_visual_mode = false, 
  },
})

require('mini.ai').setup({
  n_lines = 500, 
})

require('mini.surround').setup()
require('mini.comment').setup()
require('mini.pairs').setup()
require('mini.align').setup()
require('mini.move').setup()

-- Conflicts with snacks.explorer (priority given to snacks.nvim)
-- require('mini.files').setup({
--   windows = {
--     preview = true, 
--     width_focus = 20,
--     width_preview = 50,
--   },
-- })
-- vim.keymap.set('n', '<Leader>e', '<cmd>lua MiniFiles.open()<CR>', { desc = 'Toggle MiniFiles' })

-- Conflicts with snacks.picker (priority given to snacks.nvim)
-- require('mini.pick').setup()
-- -- file search
-- vim.keymap.set('n', '<Leader>ff', '<cmd>lua MiniPick.builtin.files()<CR>', { desc = 'file search' })
-- -- text search
-- vim.keymap.set('n', '<Leader>fg', '<cmd>lua MiniPick.builtin.grep_live()<CR>', { desc = 'text search (grep)' })
-- -- buffer search
-- vim.keymap.set('n', '<leader>fb', '<cmd>lua MiniPick.builtin.buffers()<CR>', { desc = 'buffer search' })



require('mini.bracketed').setup()

--- ui
require('mini.statusline').setup()
require('mini.tabline').setup()

require('mini.clue').setup({
  triggers = {
    { mode = 'n', keys = '<Leader>' },
    { mode = 'x', keys = '<Leader>' },
  },
  clues = {
    require('mini.clue').gen_clues.builtin_completion(),
    require('mini.clue').gen_clues.g(),
    require('mini.clue').gen_clues.marks(),
    require('mini.clue').gen_clues.registers(),
    require('mini.clue').gen_clues.windows(),
    require('mini.clue').gen_clues.z(),
    
    { mode = 'n', keys = '<Leader>f', desc = 'Find/Search' },
    { mode = 'n', keys = '<Leader>g', desc = 'Git' },
  },
})

require('mini.diff').setup({
  view = {
    style = 'sign',
    signs = { add = '+', change = '~', delete = '-' },
  },
  mappings = {
    apply = 'gh',   
    reset = 'gH',   
    textobject = 'gh',
    goto_first = '[H',
    goto_prev = '[h',
    goto_next = ']h',
    goto_last = ']H',
  },
})

require('mini.git').setup()

require('mini.hipatterns').setup({
  highlighters = {
    fixme = { pattern = '%f[%w]()FIXME()%f[%W]', group = 'MiniHipatternsFixme' },
    hack  = { pattern = '%f[%w]()HACK()%f[%W]',  group = 'MiniHipatternsHack' },
    todo  = { pattern = '%f[%w]()TODO()%f[%W]',  group = 'MiniHipatternsTodo' },
    note  = { pattern = '%f[%w]()NOTE()%f[%W]',  group = 'MiniHipatternsNote' },
    hex_color = require('mini.hipatterns').gen_highlighter.hex_color(),
  },
})

-- Conflicts with Snacks.bufdelete() (priority given to snacks.nvim)
-- require('mini.bufremove').setup()
-- vim.keymap.set('n', '<leader>bd', function()
--   MiniBufremove.delete()
-- end, { desc = 'buffer delete' })

-- Conflicts with snacks.notifier (priority given to snacks.nvim)
-- require('mini.notify').setup()

require('mini.completion').setup({
  delay = {
    completion = 100, 
    info = 100,      
    signature = 50, 
  },

  window = {
    info = { height = 25, width = 60, border = "single" },
    signature = { height = 25, width = 60, border = "single" },
  },

  lsp_completion = {
    source_func = "completefunc", 
    auto_setup = true,           
  },
})

require('mini.indentscope').setup({
  symbol = '│',
  draw = {
    delay = 100,
    priority = 2,
    animation = require('mini.indentscope').gen_animation.none(),
  },
  mappings = {
    object_scope = ii,
    object_scope_with_border = ai,
    goto_top = gt,
    goto_bottom = gb
  },
  options = {
    n_lines = 10000,
    try_as_border = true,
  },
})
require('mini.cursorword').setup({})

-------------------
--- snacks.nvim ---
-------------------

vim.pack.add{
  { src = 'https://github.com/folke/snacks.nvim.git' }
}

require("snacks").setup({
  bigfile = { enabled = true },      -- Optimize performance when opening huge files
  dashboard = {                      -- Start screen
    enabled = true,
    sections = {
      { section = "header" },
      { section = "keys", gap = 1, padding = 1 },
      { section = "recent_files", limit = 8, padding = 1 },
      { section = "projects", limit = 5, padding = 1 },
    },
  },
  explorer = { ebabled = true },
  input = { enabled = true },        -- Enhanced UI for vim.ui.input
  notifier = { enabled = true },     -- Pretty notifications
  picker = { enabled = true },       -- Fast fuzzy finder for files, text, etc. (replaces Telescope)
  quickfile = { enabled = true },    -- Instant file rendering when launching nvim file.txt
  statuscolumn = { enabled = true }, -- Enhanced line number and sign column (git, diagnostics)
  scroll = { enabled = true }
})

local map = vim.keymap.set

-- Search (Picker)
map("n", "<leader><space>", function() Snacks.picker.smart() end, { desc = "Smart Find Files" })
map("n", "<leader>fb", function() Snacks.picker.buffers() end, { desc = "Buffers" })
map("n", "<leader>fg", function() Snacks.picker.grep() end, { desc = "Grep" })
map("n", "<leader>:", function() Snacks.picker.command_history() end, { desc = "Command History" })
map("n", "<leader>ff", function() Snacks.picker.files() end, { desc = "Find Files" })
map("n", "<leader>fr", function() Snacks.picker.recent() end, { desc = "Recent Files" })

-- File Manager (Explorer)
map("n", "<leader>e", function()
  Snacks.explorer({
    layout = {
      layout = { width = 25 },
    },
  })
end, { desc = "File Explorer" })

-- Git & Terminal
map("n", "<leader>gg", function() Snacks.lazygit() end, { desc = "Open Lazygit" })
map("n", "<leader>gb", function() Snacks.git.blame_line() end, { desc = "Git Blame Line" })
map({ "n", "t" }, "<C-/>", function() Snacks.terminal() end, { desc = "Toggle Terminal" })

-- Miscellaneous
map("n", "<leader>bd", function() Snacks.bufdelete() end, { desc = "Delete Buffer (keep window)" })
map("n", "<leader>nh", function() Snacks.notifier.show_history() end, { desc = "Notification History" })
map("n", "<leader>z", function() Snacks.zen() end, { desc = "Zen Mode" })

----------------------
--- nvim-lspconfig ---
----------------------

vim.pack.add{
  { src = 'https://github.com/neovim/nvim-lspconfig' },
}

vim.lsp.enable('clangd')

------------------
--- treesitter ---
------------------

vim.pack.add {
  { src = "https://github.com/romus204/tree-sitter-manager.nvim" }
}

require("tree-sitter-manager").setup()

-------------------
--- colorscheme ---
-------------------

vim.pack.add({ 'https://github.com/vague-theme/vague.nvim' })

vim.pack.add({ 'https://github.com/AndresYague/dracula.nvim' })
require("dracula").setup({})

vim.pack.add({ 'https://github.com/Shatur/neovim-ayu' })
require("ayu").setup({})

vim.pack.add({
  "https://github.com/morhetz/gruvbox"
})

vim.pack.add({ 'https://github.com/rebelot/kanagawa.nvim' })

vim.pack.add({
  { src = 'https://github.com/srcery-colors/srcery-vim' },
})

-- choose colorscheme
vim.cmd.colorscheme('srcery')
