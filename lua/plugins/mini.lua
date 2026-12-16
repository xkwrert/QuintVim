-- ~/.config/nvim/lua/plugins/mini.lua

vim.pack.add({ 'https://github.com/nvim-mini/mini.nvim' })

require('mini.basics').setup({
  options = { basic = true, extra_ui = true, win_borders = 'single' },
  mappings = { basic = true, windows = true },
  autocommands = { basic = true, relnum_in_visual_mode = false },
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
require('mini.cursorword').setup()

require('mini.files').setup({
  windows = {
    preview = true,
    width_focus = 30,
    width_preview = 45,
    width_nofocus = 15,
  },
})
vim.keymap.set('n', '<leader>e', function()
  require('mini.files').open(vim.api.nvim_buf_get_name(0), true)
end, { desc = "mini.files" })

-- UI
require('mini.statusline').setup()
require('mini.tabline').setup()

local miniclue = require('mini.clue')
miniclue.setup({
  triggers = {
    { mode = 'n', keys = '<Leader>' }, { mode = 'x', keys = '<Leader>' },
    { mode = 'n', keys = 'g' }, { mode = 'x', keys = 'g' },
    { mode = 'n', keys = ']' }, { mode = 'n', keys = '[' },
    { mode = 'n', keys = 'z' }, { mode = 'x', keys = 'z' },
    { mode = 'n', keys = '"' }, { mode = 'n', keys = "'" },
  },
  clues = {
    miniclue.gen_clues.builtin_completion(), miniclue.gen_clues.g(),
    miniclue.gen_clues.marks(), miniclue.gen_clues.registers(),
    miniclue.gen_clues.windows(), miniclue.gen_clues.z(),
    { mode = 'n', keys = '<Leader>b', desc = '+Buffer' },
    { mode = 'n', keys = '<Leader>c', desc = '+Code / LSP' },
    { mode = 'n', keys = '<Leader>f', desc = '+Find / Search' },
    { mode = 'n', keys = '<Leader>g', desc = '+Git' },
    { mode = 'n', keys = '<Leader>w', desc = '+Window' },
  },
})

require('mini.diff').setup({
  view = { style = 'sign', signs = { add = '+', change = '~', delete = '-' } },
  mappings = { apply = 'gh', reset = 'gH', textobject = 'gh', goto_first = '[H', goto_prev = '[h', goto_next = ']h', goto_last = ']H' },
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
  delay = { completion = 100, info = 100, signature = 50 },
  window = { info = { height = 25, width = 60, border = 'single' }, signature = { height = 25, width = 60, border = 'single' } },
  lsp_completion = { source_func = 'completefunc', auto_setup = true },
})

-- require('mini.indentscope').setup({
--   symbol = '│',
--   draw = { delay = 100, priority = 2, animation = require('mini.indentscope').gen_animation.none() },
--   mappings = { object_scope = 'ii', object_scope_with_border = 'ai', goto_top = 'gt', goto_bottom = 'gb' },
--   options = { n_lines = 10000, try_as_border = true },
-- })
