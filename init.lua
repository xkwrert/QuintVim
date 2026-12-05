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
vim.keymap.set('n', '<Leader>sh', '<cmd>split<CR><C-w>w', { desc = 'split horizontal' })
vim.keymap.set('n', '<Leader>sv', '<cmd>vsplit<CR><C-w>w', { desc = 'split vertical' })
-- resize window
vim.keymap.set('n', '<C-Up>', ':resize -2<CR>', opts)
vim.keymap.set('n', '<C-Down>', ':resize +2<CR>', opts)
vim.keymap.set('n', '<C-Lefti>', ':vertical resize -2<CR>', opts)
vim.keymap.set('n', '<C-Right>', ':vertical resize +2<CR>', opts)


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

require('mini.files').setup({
  windows = {
    preview = true, 
    width_focus = 20,
    width_preview = 50,
  },
})
vim.keymap.set('n', '<Leader>e', '<cmd>lua MiniFiles.open()<CR>', { desc = 'Toggle MiniFiles' })

require('mini.pick').setup()
-- file search
vim.keymap.set('n', '<Leader>ff', '<cmd>lua MiniPick.builtin.files()<CR>', { desc = 'file search' })
-- text search
vim.keymap.set('n', '<Leader>fg', '<cmd>lua MiniPick.builtin.grep_live()<CR>', { desc = 'text search (grep)' })
-- buffer search
vim.keymap.set('n', '<leader>fb', '<cmd>lua MiniPick.builtin.buffers()<CR>', { desc = 'buffer search' })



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

require('mini.bufremove').setup()
vim.keymap.set('n', '<leader>bd', function()
  MiniBufremove.delete()
end, { desc = 'buffer delete' })
require('mini.notify').setup()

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

vim.pack.add({
  { src = 'https://github.com/srcery-colors/srcery-vim' },
})

-- choose colorscheme
vim.cmd.colorscheme('srcery')
