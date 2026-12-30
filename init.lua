local function safe_require(mod)
  local ok, err = pcall(require, mod)
  if not ok then
    vim.notify(('Failed to load %s: \n%s'):format(mod, err), vim.log.levels.ERROR)
  end
end

-- local configs
safe_require('config.options')
safe_require('config.keymaps')

-- plugins
safe_require('plugins.theme')
safe_require('plugins.mini')
safe_require('plugins.snacks')
safe_require('plugins.lsp')
safe_require('plugins.iwe')
safe_require('plugins.markview')
safe_require('plugins.tree_sitter')
