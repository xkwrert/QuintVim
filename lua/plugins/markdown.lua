-- ~/.config/nvim/lua/plugins/markdown.lua

vim.pack.add({ 'https://github.com/MeanderingProgrammer/render-markdown.nvim.git' })

-- 1. lsp configs for markdown
vim.lsp.config('marksman', {
  cmd = { 'marksman', 'server' },
  filetypes = { 'markdown', 'markdown.mdx' },
  root_markers = { '.marksman.toml', '.git' },
})
vim.lsp.enable('marksman')

-- 2. render markdown
require('render-markdown').setup({
  enabled = true,
  render_modes = { 'n', 'c', 't' },
  anti_conceal = { enabled = true, ignore = { code_background = true, sign = true } },
  completions = { lsp = { enabled = true } },
  heading = { enabled = true, sign = false, icons = { '󰲡 ', '󰲣 ', '󰲥 ', '󰲧 ', '󰲩 ', '󰲫 ' }, width = 'full', left_pad = 0, right_pad = 1 },
  code = { enabled = true, sign = false, style = 'full', width = 'block', left_pad = 1, right_pad = 1, border = 'thin' },
  bullet = { enabled = true, icons = { '●', '○', '◆', '◇' }, right_pad = 1 },
  checkbox = { enabled = true, unchecked = { icon = '󰄱 ' }, checked = { icon = '󰱒 ' }, custom = { todo = { raw = '[-]', rendered = '󰥔 ', highlight = 'RenderMarkdownTodo' } } },
  pipe_table = { enabled = true, preset = 'heavy', style = 'full', cell = 'padded' },
})

-- 3. customs colors for gruvbox-material
local function set_md_highlights()
  local hl = vim.api.nvim_set_hl
  local colors = {
    red = '#ea6962', orange = '#e78a4e', yellow = '#d8a657',
    green = '#a9b665', aqua = '#89b482', purple = '#d3869b',
    gray = '#928374', fg = '#ddc7a1', fg_dim = '#a89984',
  }
  
  local headings = { colors.red, colors.orange, colors.yellow, colors.green, colors.aqua, colors.purple }
  for i, color in ipairs(headings) do
    hl(0, 'RenderMarkdownH' .. i, { fg = color, bold = true })
  end

  hl(0, 'RenderMarkdownBullet', { fg = colors.orange })
  hl(0, 'RenderMarkdownChecked', { fg = colors.green })
  hl(0, 'RenderMarkdownUnchecked', { fg = colors.gray })
  hl(0, 'RenderMarkdownTodo', { fg = colors.yellow, bold = true })
  hl(0, 'RenderMarkdownTableHead', { fg = colors.yellow, bold = true })
  hl(0, 'RenderMarkdownTableRow', { fg = colors.fg })
  hl(0, 'RenderMarkdownQuote', { fg = colors.fg_dim, italic = true })
end

set_md_highlights()
vim.api.nvim_create_autocmd('ColorScheme', { callback = set_md_highlights })

-- 4. Маппинги для Markdown
vim.api.nvim_create_autocmd('FileType', {
  pattern = { 'markdown', 'markdown.mdx' },
  callback = function(event)
    vim.b[event.buf].miniindentscope_disable = true
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true

    local map = function(lhs, rhs, desc)
      vim.keymap.set('n', lhs, rhs, { buffer = event.buf, desc = desc })
    end

    map('<leader>mr', '<cmd>RenderMarkdown toggle<cr>', 'Toggle Render Markdown')
    map('<leader>mp', '<cmd>RenderMarkdown preview<cr>', 'Markdown Split Preview')
    map('<leader>me', '<cmd>RenderMarkdown expand<cr>', 'Expand Anti-Conceal')
    map('<leader>mc', '<cmd>RenderMarkdown contract<cr>', 'Contract Anti-Conceal')

    map('<leader>mx', function()
      local line = vim.api.nvim_get_current_line()
      if line:match('%[ %]') then
        line = line:gsub('%[ %]', '[x]', 1)
      elseif line:match('%[[xX%-]%]') then
        line = line:gsub('%[[xX%-]%]', '[ ]', 1)
      end
      vim.api.nvim_set_current_line(line)
    end, 'Toggle Markdown Checkbox')

    map('<leader>mn', function()
      vim.ui.input({ prompt = 'Note name: ' }, function(name)
        if not name or name == '' then return end
        local dir = vim.fn.expand('%:p:h')
        local path = dir .. '/' .. name:gsub('%s+', '-'):lower() .. '.md'
        vim.cmd('edit ' .. vim.fn.fnameescape(path))
        if vim.fn.line('$') == 1 and vim.fn.getline(1) == '' then
          vim.api.nvim_buf_set_lines(0, 0, -1, false, { '# ' .. name, '' })
          vim.cmd('normal! G')
        end
      end)
    end, 'New Markdown Note')
  end,
})
