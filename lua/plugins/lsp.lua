-- ~/.config/nvim/lua/plugins/lsp.lua

vim.pack.add({
  'https://github.com/neovim/nvim-lspconfig',
  'https://github.com/romus204/tree-sitter-manager.nvim',
})

require('tree-sitter-manager').setup()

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
    local map = vim.keymap.set

    map('n', 'gd', function() Snacks.picker.lsp_definitions() end, vim.tbl_deep_extend('force', opts, { desc = 'Goto Definition' }))
    map('n', 'gr', function() Snacks.picker.lsp_references() end, vim.tbl_deep_extend('force', opts, { desc = 'References' }))
    map('n', 'gI', function() Snacks.picker.lsp_implementations() end, vim.tbl_deep_extend('force', opts, { desc = 'Goto Implementation' }))
    map('n', '<Leader>cs', function() Snacks.picker.lsp_symbols() end, vim.tbl_deep_extend('force', opts, { desc = 'Document Symbols' }))
    map('n', '<Leader>cd', vim.diagnostic.open_float, vim.tbl_deep_extend('force', opts, { desc = 'Line Diagnostics' }))
    map('n', '<Leader>ca', vim.lsp.buf.code_action, vim.tbl_deep_extend('force', opts, { desc = 'Code Action' }))
    map('n', '<Leader>rn', vim.lsp.buf.rename, vim.tbl_deep_extend('force', opts, { desc = 'Rename Symbol' }))
  end,
})

-- Нативный запуск LSP (Neovim 0.11+)
vim.lsp.enable('clangd')
