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
    
    -- Добавляем подсказки для наших префиксов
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

-- require('mini.base16').setup({
--   palette = {
--     base00 = '#221f22', -- Основной фон (black)
--     base01 = '#19181a', -- Глубокий фон: статусная строка, окна, номера строк (dark)
--     base02 = '#403e41', -- Выделение текста и подсветка текущей строки (dimmed5)
--     base03 = '#727072', -- Комментарии (dimmed3)
--     base04 = '#939293', -- Второстепенный текст, иконки (dimmed2)
--     base05 = '#fcfcfa', -- Основной текст (white)
--     base06 = '#c1c0c0', -- Мягкий светлый текст (dimmed1)
--     base07 = '#fcfcfa', -- Самый светлый тон (white)
--     base08 = '#ff6188', -- Ошибки, переменные/теги, accent1 (red)
--     base09 = '#fc9867', -- Числа, константы, accent2 (blue в вашей таблице)
--     base0A = '#ffd866', -- Классы, типы, структуры, accent3 (yellow)
--     base0B = '#a9dc76', -- Строки, accent4 (green)
--     base0C = '#78dce8', -- Препроцессор, escape-символы, accent5 (cyan)
--     base0D = '#a9dc76', -- Функции, методы (green)
--     base0E = '#ab9df2', -- Ключевые слова, accent6 (magenta)
--     base0F = '#727072',
--   },
--   use_cterm = true,
-- })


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
