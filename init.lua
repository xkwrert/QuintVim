------------------
--- vim.option ---
------------------
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

vim.o.number = true
vim.o.relativenumber = true
vim.o.mouse = 'a'
vim.o.undofile = true
vim.o.smartcase = true
vim.o.cursorline = false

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
vim.opt.showtabline = 2
vim.opt.timeoutlen = 400

---------------
--- plugins ---
---------------
vim.pack.add({
  'https://github.com/nvim-mini/mini.nvim',
  'https://github.com/folke/snacks.nvim',
  'https://github.com/neovim/nvim-lspconfig',
  'https://github.com/romus204/tree-sitter-manager.nvim',
  'https://github.com/MeanderingProgrammer/render-markdown.nvim.git',
  -- themes
  'https://github.com/sainnhe/gruvbox-material.git',
  'https://github.com/srcery-colors/srcery-vim',
  'https://github.com/folke/tokyonight.nvim.git'
})

---------------
--- keybind ---
---------------
local map = vim.keymap.set

map('n', '<Esc>', '<cmd>nohlsearch<CR>', { desc = 'Clear search highlight' })
map('n', ';', ':', { desc = 'Enter command mode' })
map('x', ';', ':', { desc = 'Enter command mode (visual)' })

-- File & quit
map({ 'n', 'i', 'v' }, '<C-s>', '<cmd>write<CR>', { desc = 'Save file' })
map('n', '<C-q>', '<cmd>quit<CR>', { desc = 'Quit' })
map('n', '<C-x>', '<cmd>x<CR>', { desc = 'Save and quit' })

-- Window split & close
map('n', '<Leader>wh', '<cmd>split<CR><C-w>w', { desc = 'Split horizontal' })
map('n', '<Leader>wv', '<cmd>vsplit<CR><C-w>w', { desc = 'Split vertical' })
map('n', '<Leader>wc', '<cmd>close<CR>', { silent = true, desc = 'Close current window' })

-- Resize window
map('n', '<C-Up>', '<cmd>resize -2<CR>', { silent = true, desc = 'Resize window up' })
map('n', '<C-Down>', '<cmd>resize +2<CR>', { silent = true, desc = 'Resize window down' })
map('n', '<C-Left>', '<cmd>vertical resize -2<CR>', { silent = true, desc = 'Resize window left' })
map('n', '<C-Right>', '<cmd>vertical resize +2<CR>', { silent = true, desc = 'Resize window right' })

-----------------
--- mini.nvim ---
-----------------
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

require('mini.icons').setup()
require('mini.ai').setup({ n_lines = 500 })
require('mini.surround').setup()
require('mini.comment').setup()
require('mini.pairs').setup()
require('mini.align').setup()
require('mini.move').setup()
require('mini.bracketed').setup()
require('mini.git').setup()
require('mini.cursorword').setup({})

--- UI
require('mini.statusline').setup()
require('mini.tabline').setup()

local miniclue = require('mini.clue')
miniclue.setup({
  triggers = {
    { mode = 'n', keys = '<Leader>' },
    { mode = 'x', keys = '<Leader>' },
    { mode = 'n', keys = 'g' },
    { mode = 'x', keys = 'g' },
    { mode = 'n', keys = ']' },
    { mode = 'n', keys = '[' },
    { mode = 'n', keys = 'z' },
    { mode = 'x', keys = 'z' },
    { mode = 'n', keys = '"' },
    { mode = 'n', keys = "'" },
  },
  clues = {
    miniclue.gen_clues.builtin_completion(),
    miniclue.gen_clues.g(),
    miniclue.gen_clues.marks(),
    miniclue.gen_clues.registers(),
    miniclue.gen_clues.windows(),
    miniclue.gen_clues.z(),
    { mode = 'n', keys = '<Leader>b', desc = '+Buffer' },
    { mode = 'n', keys = '<Leader>c', desc = '+Code / LSP' },
    { mode = 'n', keys = '<Leader>f', desc = '+Find / Search' },
    { mode = 'n', keys = '<Leader>g', desc = '+Git' },
    { mode = 'n', keys = '<Leader>w', desc = '+Window' },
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

require('mini.hipatterns').setup({
  highlighters = {
    fixme = { pattern = '%f[%w]()FIXME()%f[%W]', group = 'MiniHipatternsFixme' },
    hack = { pattern = '%f[%w]()HACK()%f[%W]', group = 'MiniHipatternsHack' },
    todo = { pattern = '%f[%w]()TODO()%f[%W]', group = 'MiniHipatternsTodo' },
    note = { pattern = '%f[%w]()NOTE()%f[%W]', group = 'MiniHipatternsNote' },
    hex_color = require('mini.hipatterns').gen_highlighter.hex_color(),
  },
})

require('mini.completion').setup({
  delay = {
    completion = 100,
    info = 100,
    signature = 50,
  },
  window = {
    info = { height = 25, width = 60, border = 'single' },
    signature = { height = 25, width = 60, border = 'single' },
  },
  lsp_completion = {
    source_func = 'completefunc',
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
    object_scope = 'ii',
    object_scope_with_border = 'ai',
    goto_top = 'gt',
    goto_bottom = 'gb',
  },
  options = {
    n_lines = 10000,
    try_as_border = true,
  },
})

-------------------
--- snacks.nvim ---
-------------------
require('snacks').setup({
  bigfile = { enabled = true },
  dashboard = {
    enabled = true,
    sections = {
      { section = 'header' },
      { section = 'keys', gap = 1, padding = 1 },
      { section = 'recent_files', limit = 8, padding = 1 },
      { section = 'projects', limit = 5, padding = 1 },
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
map('n', '<Leader>e', function()
  Snacks.explorer({
    layout = {
      layout = { width = 25 },
    },
  })
end, { desc = 'File Explorer' })

-- Git & Terminal
map('n', '<Leader>gg', function() Snacks.lazygit() end, { desc = 'Open Lazygit' })
map('n', '<Leader>gb', function() Snacks.git.blame_line() end, { desc = 'Git Blame Line' })
map({ 'n', 't' }, '<C-/>', function() Snacks.terminal() end, { desc = 'Toggle Terminal' })

-- Misc
map('n', '<Leader>nh', function() Snacks.notifier.show_history() end, { desc = 'Notification History' })
map('n', '<Leader>z', function() Snacks.zen() end, { desc = 'Zen Mode' })

------------------------
--- LSP & Treesitter ---
------------------------
vim.diagnostic.config({
  virtual_text = true,
  severity_sort = true,
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = 'E',
      [vim.diagnostic.severity.WARN] = 'W',
      [vim.diagnostic.severity.INFO] = 'I',
      [vim.diagnostic.severity.HINT] = 'H',
    },
  },
})

vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(ev)
    local opts = { buffer = ev.buf }
    map('n', 'gd', function() Snacks.picker.lsp_definitions() end, vim.tbl_extend('force', opts, { desc = 'Goto Definition' }))
    map('n', 'gr', function() Snacks.picker.lsp_references() end, vim.tbl_extend('force', opts, { desc = 'References' }))
    map('n', 'gI', function() Snacks.picker.lsp_implementations() end, vim.tbl_extend('force', opts, { desc = 'Goto Implementation' }))
    map('n', '<Leader>cs', function() Snacks.picker.lsp_symbols() end, vim.tbl_extend('force', opts, { desc = 'Document Symbols' }))
    map('n', '<Leader>cd', vim.diagnostic.open_float, vim.tbl_extend('force', opts, { desc = 'Line Diagnostics' }))
    map('n', '<Leader>ca', vim.lsp.buf.code_action, vim.tbl_extend('force', opts, { desc = 'Code Action' }))
    map('n', '<Leader>rn', vim.lsp.buf.rename, vim.tbl_extend('force', opts, { desc = 'Rename Symbol' }))
  end,
})

vim.lsp.enable('clangd')
vim.lsp.enable('marksman')

require('tree-sitter-manager').setup()

----------------
--- markdown ---
----------------
vim.lsp.config("marksman", {
  cmd = { "marksman", "server" },
  filetypes = { "markdown", "markdown.mdx" },
  root_markers = { ".marksman.toml", ".git" },
})
vim.lsp.enable("marksman")


require("render-markdown").setup({
  enabled = true,
  render_modes = { "n", "c", "t" },
  anti_conceal = {
    enabled = true,
    ignore = {
      code_background = true,
      sign = true,
    },
  },
  completions = {
    lsp = { enabled = true },
  },
  heading = {
    enabled = true,
    sign = false, 
    icons = { "󰲡 ", "󰲣 ", "󰲥 ", "󰲧 ", "󰲩 ", "󰲫 " },
    width = "full", 
    left_pad = 0,
    right_pad = 1,
  },
  code = {
    enabled = true,
    sign = false,
    style = "full",
    width = "block",
    left_pad = 1,
    right_pad = 1,
    border = "thin",
  },
  bullet = {
    enabled = true,
    icons = { "●", "○", "◆", "◇" },
    right_pad = 1,
  },
  checkbox = {
    enabled = true,
    unchecked = { icon = "󰄱 " },
    checked = { icon = "󰱒 " },
    custom = {
      todo = { raw = "[-]", rendered = "󰥔 ", highlight = "RenderMarkdownTodo" },
    },
  },
  pipe_table = {
    enabled = true,
    preset = "heavy",
    style = "full",
    cell = "padded",
  },
})


-- markdown keybinds
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "markdown", "markdown.mdx" },
  callback = function(event)
    vim.b[event.buf].miniindentscope_disable = true
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true 
    local map = function(lhs, rhs, desc)
      vim.keymap.set("n", lhs, rhs, { buffer = event.buf, desc = desc })
    end

    -- markdown managment
    map("<leader>mr", "<cmd>RenderMarkdown toggle<cr>", "Toggle Render Markdown")
    map("<leader>mp", "<cmd>RenderMarkdown preview<cr>", "Markdown Split Preview")
    map("<leader>me", "<cmd>RenderMarkdown expand<cr>", "Expand Anti-Conceal")
    map("<leader>mc", "<cmd>RenderMarkdown contract<cr>", "Contract Anti-Conceal")

    -- toggle checkbox
    map("<leader>mx", function()
      local line = vim.api.nvim_get_current_line()
      if line:match("%[ %]") then
        line = line:gsub("%[ %]", "[x]", 1)
      elseif line:match("%[x%]") then
        line = line:gsub("%[x%]", "[ ]", 1)
      end
      vim.api.nvim_set_current_line(line)
    end, "Toggle Markdown Checkbox")

    -- create new .md file
    map("<leader>mn", function()
      vim.ui.input({ prompt = "Note name: " }, function(name)
        if not name or name == "" then return end
        local dir = vim.fn.expand("%:p:h")
        local path = dir .. "/" .. name:gsub("%s+", "-"):lower() .. ".md"
        vim.cmd("edit " .. vim.fn.fnameescape(path))
        if vim.fn.line("$") == 1 and vim.fn.getline(1) == "" then
          vim.api.nvim_buf_set_lines(0, 0, -1, false, { "# " .. name, "" })
          vim.cmd("normal! G")
        end
      end)
    end, "New Markdown Note")
  end,
})

-------------------
--- colorscheme ---
-------------------
vim.cmd.colorscheme('gruvbox-material')

-- adapting gruvbox-material for render-markdown
local function set_render_markdown_gruvbox_material()
  local hl = vim.api.nvim_set_hl

  -- code block and code inline
  hl(0, "RenderMarkdownCode", { bg = "#32302f" })
  hl(0, "RenderMarkdownCodeInline", { fg = "#d8a657", bg = "#32302f" }) 

  -- heading background
  hl(0, "RenderMarkdownH1Bg", { bg = "#3b2827", bold = true })
  hl(0, "RenderMarkdownH2Bg", { bg = "#3a2d24", bold = true })
  hl(0, "RenderMarkdownH3Bg", { bg = "#373125", bold = true })
  hl(0, "RenderMarkdownH4Bg", { bg = "#2e3326" })
  hl(0, "RenderMarkdownH5Bg", { bg = "#29322c" })
  hl(0, "RenderMarkdownH6Bg", { bg = "#342a30" })

  -- text and heading icons
  hl(0, "RenderMarkdownH1", { fg = "#ea6962", bold = true }) 
  hl(0, "RenderMarkdownH2", { fg = "#e78a4e", bold = true })
  hl(0, "RenderMarkdownH3", { fg = "#d8a657", bold = true })
  hl(0, "RenderMarkdownH4", { fg = "#a9b665", bold = true })
  hl(0, "RenderMarkdownH5", { fg = "#89b482", bold = true })
  hl(0, "RenderMarkdownH6", { fg = "#d3869b", bold = true })

  -- lists, checkboxs, tables and custom TODO
  hl(0, "RenderMarkdownBullet", { fg = "#e78a4e" })
  hl(0, "RenderMarkdownChecked", { fg = "#a9b665" })
  hl(0, "RenderMarkdownUnchecked", { fg = "#928374" })
  hl(0, "RenderMarkdownTodo", { fg = "#d8a657", bold = true })
  hl(0, "RenderMarkdownTableHead", { fg = "#d8a657", bold = true })
  hl(0, "RenderMarkdownTableRow", { fg = "#ddc7a1" })
  hl(0, "RenderMarkdownQuote", { fg = "#a89984", italic = true })
end

set_render_markdown_gruvbox_material()
