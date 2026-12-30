vim.api.nvim_create_autocmd("FileType", {
  pattern = { "c", "cpp", "lua", "bash", "sh", "markdown" },
  callback = function(args)
    pcall(vim.treesitter.start, args.buf)
  end,
})
